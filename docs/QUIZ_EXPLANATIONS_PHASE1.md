# El-Teori — Quiz-forklaringer Phase 1 (Sprint C)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** C — Explanation System  
**Kilde:** [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) (100 spørsmål, ingen nye)  
**Status:** Klar for import til quiz-UI / CMS

---

## Om dette dokumentet

For **hvert eksisterende Phase 1-spørsmål** (100 stk) finnes en forklaring med:

1. Hvorfor riktig svar er riktig
2. Hvilken teori spørsmålet tester
3–6. Hvorfor alternativ A, B, C og D er feil
7. Huskeregel

**Merk:** Alternativer kan stokkes i appen — bruk **alternativtekst**, ikke bare bokstav.

**Teorikilder:**
- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) (Sprint A)
- [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) (Sprint B)
- Leksjonstekst i `supabase/seed/phase1_lessons_content.sql`

---
### Spørsmål 1

**Spørsmål:** Hva er enheten for elektrisk spenning?

**Alternativer:**
- **A)** Volt (V)
- **B)** Ampere (A)
- **C)** Ohm (Ω)
- **D)** Watt (W)

**Riktig svar:** A — Volt (V)

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser`

#### 1. Hvorfor riktig svar er riktig

Spenning (U) er potensialforskjellen som driver strøm. SI-enheten er **volt (V)**. På teoriprøven blandes ofte enheter — volt er spenning, ikke strøm, motstand eller effekt.

#### 2. Hvilken teori spørsmålet tester

Grunnleggende størrelser (U, I, R, P) — se leksjon og `THEORY_EXPANDED_PHASE1_BATCH2.md` § elektriske-storrelser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Ampere (A)** — måler strøm (I) — hvor mye ladning som flyter per sekund. Eksempel: B16-sikring = 16 A, ikke volt.

#### 5. Hvorfor alternativ C er feil

**C) Ohm (Ω)** — måler motstand (R). Motstand begrenser strøm ved gitt spenning (Ohms lov).

#### 6. Hvorfor alternativ D er feil

**D) Watt (W)** — måler effekt (P) — energi per sekund (P = U × I).

#### 7. Huskeregel

**V**olt = spenning. Rekkefølge: U (V) → I (A) → P (W), via R (Ω).

---

### Spørsmål 2

**Spørsmål:** Hvilken spenning er normal fase–nøytral i norske boliganlegg?

**Alternativer:**
- **A)** 230 V
- **B)** 400 V
- **C)** 110 V
- **D)** 24 V

**Riktig svar:** A — 230 V

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser`

#### 1. Hvorfor riktig svar er riktig

Norge har **230 V AC** fase–nøytral (L–N) i boliger. 400 V er fase–fase (L–L) til f.eks. komfyr — ikke standard stikkontakt.

#### 2. Hvilken teori spørsmålet tester

Grunnleggende størrelser (U, I, R, P) — se leksjon og `THEORY_EXPANDED_PHASE1_BATCH2.md` § elektriske-storrelser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 400 V** — er spenning mellom to faser (L1–L2), ikke fase–nøytral. Vanlig stikk har 230 V.

#### 5. Hvorfor alternativ C er feil

**C) 110 V** — brukes i USA/Japan — ikke norsk standard.

#### 6. Hvorfor alternativ D er feil

**D) 24 V** — er typisk styrespenning eller SELV — ikke hovedspenning fra nettet.

#### 7. Huskeregel

Norsk bolig: **230 V** L–N, **400 V** L–L. Spør «mellom hvilke ledere?»

---

### Spørsmål 3

**Spørsmål:** Hva måles i ampere (A)?

**Alternativer:**
- **A)** Strøm
- **B)** Spenning
- **C)** Motstand
- **D)** Effekt

**Riktig svar:** A — Strøm

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser`

#### 1. Hvorfor riktig svar er riktig

Strøm (I) er ladningstransport per tid og måles i **ampere (A)**. Sikringer og strømtang angis i ampere.

#### 2. Hvilken teori spørsmålet tester

Grunnleggende størrelser (U, I, R, P) — se leksjon og `THEORY_EXPANDED_PHASE1_BATCH2.md` § elektriske-storrelser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Spenning** — måles i volt — potensialforskjell, ikke ladning per sekund.

#### 5. Hvorfor alternativ C er feil

**C) Motstand** — måles i ohm — hvor vanskelig strøm flyter.

#### 6. Hvorfor alternativ D er feil

**D) Effekt** — (watt) er U × I — avledet størrelse, ikke grunnenheten for strøm.

#### 7. Huskeregel

**A**mpere = strøm. «Hvor mye som flyter» → ampere.

---

### Spørsmål 4

**Spørsmål:** Hvilken type strøm leverer det norske fordelingsnettet?

**Alternativer:**
- **A)** Vekselstrøm (AC)
- **B)** Likestrøm (DC)
- **C)** Pulsstrøm
- **D)** Ingen av delene

**Riktig svar:** A — Vekselstrøm (AC)

**Leksjon:** `grunnleggende-elektrisitet/elektriske-storrelser`

#### 1. Hvorfor riktig svar er riktig

Norsk fordelingsnett leverer **vekselstrøm (AC)** 50 Hz. Transformatorer og distribusjon forutsetter AC.

#### 2. Hvilken teori spørsmålet tester

Grunnleggende størrelser (U, I, R, P) — se leksjon og `THEORY_EXPANDED_PHASE1_BATCH2.md` § elektriske-storrelser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Likestrøm (DC)** — finnes i batterier og etter likeretting — ikke i hovednettet til bolig.

#### 5. Hvorfor alternativ C er feil

**C) Pulsstrøm** — er ikke standard nettform.

#### 6. Hvorfor alternativ D er feil

**D) Ingen av delene** — Nettet leverer definitivt strøm — alternativet er feil.

#### 7. Huskeregel

Norsk nett = **AC 50 Hz**. DC = batteri/lader.

---

### Spørsmål 5

**Spørsmål:** Ohms lov er:

**Alternativer:**
- **A)** U = I × R
- **B)** P = U × I
- **C)** R = P × I
- **D)** I = P × R

**Riktig svar:** A — U = I × R

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov`

#### 1. Hvorfor riktig svar er riktig

Ohms lov: **U = I × R**. Grunnlaget for alle strømberegninger — finn U, I eller R når to andre er kjent.

#### 2. Hvilken teori spørsmålet tester

Ohms lov U = I × R — se `THEORY_EXPANDED_PHASE1.md` § ohms-lov

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) P = U × I** — er effektformelen, ikke Ohms lov.

#### 5. Hvorfor alternativ C er feil

**C) R = P × I** — er dimensjonsfeil.

#### 6. Hvorfor alternativ D er feil

**D) I = P × R** — er feil — riktig: I = U/R eller I = P/U.

#### 7. Huskeregel

Ohm: **U = I × R**. Avled: I = U/R, R = U/I.

---

### Spørsmål 6

**Spørsmål:** En last har R = 23 Ω og U = 230 V. Hva er strømmen?

**Alternativer:**
- **A)** 10 A
- **B)** 5 A
- **C)** 23 A
- **D)** 230 A

**Riktig svar:** A — 10 A

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov`

#### 1. Hvorfor riktig svar er riktig

I = U/R = 230/23 = **10 A**. Typisk eksamensregning med varmelast og nettspenning.

#### 2. Hvilken teori spørsmålet tester

Ohms lov U = I × R — se `THEORY_EXPANDED_PHASE1.md` § ohms-lov

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 5 A** — 5 A = regnefeil (feil divisor eller enhet).

#### 5. Hvorfor alternativ C er feil

**C) 23 A** — 23 A = vanlig feil: tar R-verdien som strøm uten å regne.

#### 6. Hvorfor alternativ D er feil

**D) 230 A** — 230 A krever R ≈ 1 Ω — nesten kortslutning.

#### 7. Huskeregel

Strøm = **U ÷ R**. V/Ω = A.

---

### Spørsmål 7

**Spørsmål:** Hva skjer med strømmen hvis motstanden reduseres og spenningen er uendret?

**Alternativer:**
- **A)** Strømmen øker
- **B)** Strømmen reduseres
- **C)** Strømmen er uendret
- **D)** Strømmen blir null

**Riktig svar:** A — Strømmen øker

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov`

#### 1. Hvorfor riktig svar er riktig

Fra I = U/R: lavere R og samme U gir **høyere strøm**. Forklarer inrush og kortslutningsstrøm.

#### 2. Hvilken teori spørsmålet tester

Ohms lov U = I × R — se `THEORY_EXPANDED_PHASE1.md` § ohms-lov

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Strømmen reduseres** — Strømmen reduseres bare hvis R **øker** (eller U synker).

#### 5. Hvorfor alternativ C er feil

**C) Strømmen er uendret** — Strømmen endres når R endres.

#### 6. Hvorfor alternativ D er feil

**D) Strømmen blir null** — Null strøm bare ved åpen krets (R → ∞).

#### 7. Huskeregel

Lavere R + samme U = **høyere I**.

---

### Spørsmål 8

**Spørsmål:** Kortslutning innebærer typisk:

**Alternativer:**
- **A)** Svært lav motstand og høy strøm
- **B)** Høy motstand og lav strøm
- **C)** Ingen strøm
- **D)** Konstant effekt

**Riktig svar:** A — Svært lav motstand og høy strøm

**Leksjon:** `grunnleggende-elektrisitet/ohms-lov`

#### 1. Hvorfor riktig svar er riktig

Kortslutning = **svært lav impedans** (nær 0 Ω) → I = U/R blir ekstremt høy. Vern må bryte raskt (magnetisk utløsning).

#### 2. Hvilken teori spørsmålet tester

Ohms lov U = I × R — se `THEORY_EXPANDED_PHASE1.md` § ohms-lov

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Høy motstand og lav strøm** — Høy R og lav I = normal last — motsatt av kortslutning.

#### 5. Hvorfor alternativ C er feil

**C) Ingen strøm** — Kortslutning gir maksimal strøm, ikke null.

#### 6. Hvorfor alternativ D er feil

**D) Konstant effekt** — «Konstant effekt» er ikke definisjonen av kortslutning.

#### 7. Huskeregel

Kortslutning = **nær 0 Ω → farlig høy strøm**.

---

### Spørsmål 9

**Spørsmål:** Hva er grunnformelen for effekt ved resistiv belastning?

**Alternativer:**
- **A)** P = U × I
- **B)** P = U / I
- **C)** P = R × I
- **D)** P = U² × R

**Riktig svar:** A — P = U × I

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi`

#### 1. Hvorfor riktig svar er riktig

Resistiv belastning: **P = U × I**. Gjelder varmeovn, glødepære (cos φ ≈ 1).

#### 2. Hvilken teori spørsmålet tester

Effekt P = U × I og energi E = P × t — se `THEORY_EXPANDED_PHASE1.md` § effekt-energi

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) P = U / I** — P = U/I er dimensjonsfeil.

#### 5. Hvorfor alternativ C er feil

**C) P = R × I** — P = R × I er feil — bruk P = I²R eller P = U²/R.

#### 6. Hvorfor alternativ D er feil

**D) P = U² × R** — P = U² × R er feil — riktig: **P = U²/R** (R i nevner).

#### 7. Huskeregel

Effekt: **P = U × I**. Også P = I²R og P = U²/R.

---

### Spørsmål 10

**Spørsmål:** 2000 W i 2 timer gir energiforbruk på:

**Alternativer:**
- **A)** 4 kWh
- **B)** 2 kWh
- **C)** 4000 kWh
- **D)** 1 kWh

**Riktig svar:** A — 4 kWh

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi`

#### 1. Hvorfor riktig svar er riktig

E = P × t. 2000 W = 2 kW. **2 kW × 2 h = 4 kWh** — det strømregningen bruker.

#### 2. Hvilken teori spørsmålet tester

Effekt P = U × I og energi E = P × t — se `THEORY_EXPANDED_PHASE1.md` § effekt-energi

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 2 kWh** — 2 kWh = 2 kW × 1 time — feil tid.

#### 5. Hvorfor alternativ C er feil

**C) 4000 kWh** — 4000 kWh = regnefeil.

#### 6. Hvorfor alternativ D er feil

**D) 1 kWh** — 1 kWh = halvparten av effekt eller tid.

#### 7. Huskeregel

**kWh = kW × timer**.

---

### Spørsmål 11

**Spørsmål:** Effekt måles i:

**Alternativer:**
- **A)** Watt (W)
- **B)** Wattime (Wh)
- **C)** Joule per time
- **D)** Voltampere time

**Riktig svar:** A — Watt (W)

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi`

#### 1. Hvorfor riktig svar er riktig

**Effekt** (øyeblikks omsetning) = **watt (W)**. **Energi** (over tid) = Wh/kWh.

#### 2. Hvilken teori spørsmålet tester

Effekt P = U × I og energi E = P × t — se `THEORY_EXPANDED_PHASE1.md` § effekt-energi

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Wattime (Wh)** — er energi, ikke effekt.

#### 5. Hvorfor alternativ C er feil

**C) Joule per time** — Joule/s = watt; «joule per time» er ikke standard effektenhet.

#### 6. Hvorfor alternativ D er feil

**D) Voltampere time** — VAh brukes med reaktiv komponent — grunnenheten for effekt er watt.

#### 7. Huskeregel

**W** = effekt nå. **Wh/kWh** = energi over tid.

---

### Spørsmål 12

**Spørsmål:** 230 V og 10 A gir effekt:

**Alternativer:**
- **A)** 2300 W
- **B)** 23 W
- **C)** 230 W
- **D)** 0,043 W

**Riktig svar:** A — 2300 W

**Leksjon:** `grunnleggende-elektrisitet/effekt-energi`

#### 1. Hvorfor riktig svar er riktig

P = U × I = 230 × 10 = **2300 W** — typisk 10 A-kurslast.

#### 2. Hvilken teori spørsmålet tester

Effekt P = U × I og energi E = P × t — se `THEORY_EXPANDED_PHASE1.md` § effekt-energi

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 23 W** — 23 W = desimalfeil (100× for lite).

#### 5. Hvorfor alternativ C er feil

**C) 230 W** — 230 W ≈ 1 A, ikke 10 A.

#### 6. Hvorfor alternativ D er feil

**D) 0,043 W** — 0,043 W er absurd.

#### 7. Huskeregel

**230 × 10 = 2300 W**.

---

### Spørsmål 13

**Spørsmål:** I seriekobling er strømmen:

**Alternativer:**
- **A)** Lik gjennom alle elementer
- **B)** Delt likt
- **C)** Alltid null
- **D)** Avhengig av spenning alene

**Riktig svar:** A — Lik gjennom alle elementer

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell`

#### 1. Hvorfor riktig svar er riktig

I **seriekobling** er det bare én strømvei — **samme strøm** gjennom alle elementer (Kirchhoffs 1. lov).

#### 2. Hvilken teori spørsmålet tester

Serie- og parallellkobling — leksjon serie-parallell (Kirchhoff, R_total)

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Delt likt** — «Delt likt» gjelder spenning i serie (uten like R) eller strøm i **parallell** — ikke strøm i serie.

#### 5. Hvorfor alternativ C er feil

**C) Alltid null** — Strøm er null bare ved åpen krets.

#### 6. Hvorfor alternativ D er feil

**D) Avhengig av spenning alene** — Strøm avhenger av både U og R, ikke «spenning alene».

#### 7. Huskeregel

Serie: **samme I** overalt. Parallell: **samme U** over grener.

---

### Spørsmål 14

**Spørsmål:** I parallellkobling er spenningen over hver gren:

**Alternativer:**
- **A)** Den samme
- **B)** Delt likt
- **C)** Alltid 0 V
- **D)** Summen av alle spenninger

**Riktig svar:** A — Den samme

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell`

#### 1. Hvorfor riktig svar er riktig

I **parallellkobling** er alle grener koblet over samme to punkter — **lik spenning** over hver gren.

#### 2. Hvilken teori spørsmålet tester

Serie- og parallellkobling — leksjon serie-parallell (Kirchhoff, R_total)

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Delt likt** — Spenning deles i **serie**, ikke parallell.

#### 5. Hvorfor alternativ C er feil

**C) Alltid 0 V** — 0 V bare hvis kretsen er avbrutt.

#### 6. Hvorfor alternativ D er feil

**D) Summen av alle spenninger** — Spenninger **summeres** i serie, ikke parallell.

#### 7. Huskeregel

Parallell = **samme U**. Serie = **samme I**.

---

### Spørsmål 15

**Spørsmål:** Boligkurser er normalt koblet:

**Alternativer:**
- **A)** Parallelt
- **B)** Serielt
- **C)** Blandet serie kun
- **D)** Utelukkende i serie

**Riktig svar:** A — Parallelt

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell`

#### 1. Hvorfor riktig svar er riktig

Boligkurser er **parallelle** — hver får 230 V L–N uavhengig. Én kurs kan slås ut uten at alle mister spenning.

#### 2. Hvilken teori spørsmålet tester

Serie- og parallellkobling — leksjon serie-parallell (Kirchhoff, R_total)

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Serielt** — Seriekobling av kurser ville gi spenningsdeling og felles strømgrense — uaktuelt.

#### 5. Hvorfor alternativ C er feil

**C) Blandet serie kun** — «Blandet serie kun» finnes ikke som standard boligpraksis.

#### 6. Hvorfor alternativ D er feil

**D) Utelukkende i serie** — Serie alene ville slå ut hele kjeden ved én feil.

#### 7. Huskeregel

Bolig = **kurser i parallell** fra tavle.

---

### Spørsmål 16

**Spørsmål:** Totalmotstand i serie:

**Alternativer:**
- **A)** Øker (sum av motstander)
- **B)** Synker
- **C)** Er alltid 0
- **D)** Er uavhengig av antall

**Riktig svar:** A — Øker (sum av motstander)

**Leksjon:** `grunnleggende-elektrisitet/serie-parallell`

#### 1. Hvorfor riktig svar er riktig

Serie: **R_total = R1 + R2 + …** — motstandene summeres.

#### 2. Hvilken teori spørsmålet tester

Serie- og parallellkobling — leksjon serie-parallell (Kirchhoff, R_total)

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Synker** — Motstand **synker** i parallell, ikke serie.

#### 5. Hvorfor alternativ C er feil

**C) Er alltid 0** — R = 0 bare ved ideell kortslutning uten last.

#### 6. Hvorfor alternativ D er feil

**D) Er uavhengig av antall** — R_total avhenger av antall og verdi.

#### 7. Huskeregel

Serie: **R adderes**. Parallell: **1/R_total = 1/R1 + 1/R2**.

---

### Spørsmål 17

**Spørsmål:** Enlinjeskjema viser:

**Alternativer:**
- **A)** Oversikt over kretser og komponenter
- **B)** Kun fysisk plassering
- **C)** Kun jordingsmotstand
- **D)** Kun priser

**Riktig svar:** A — Oversikt over kretser og komponenter

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag`

#### 1. Hvorfor riktig svar er riktig

**Enlinjeskjema** viser oversikt over kretser, vern og komponenter — elektrisk sammenheng, ikke fysisk plassering.

#### 2. Hvilken teori spørsmålet tester

Kretsskjema og enlinjeskjema — leksjon kretsskjema-grunnlag

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun fysisk plassering** — Fysisk plassering = **installasjonstegning** / plantegning.

#### 5. Hvorfor alternativ C er feil

**C) Kun jordingsmotstand** — Jordingsmotstand dokumenteres i målerapport, ikke enlinjeskjema alene.

#### 6. Hvorfor alternativ D er feil

**D) Kun priser** — Priser hører til anbud, ikke kretsskjema.

#### 7. Huskeregel

Enlinje = **hva er koblet til hva** (elektrisk).

---

### Spørsmål 18

**Spørsmål:** Hovedstrømvei i en enkel krets går fra:

**Alternativer:**
- **A)** Fase (L) via last til nøytral (N)
- **B)** N til PE uten last
- **C)** PE til L direkte
- **D)** Jord til jord

**Riktig svar:** A — Fase (L) via last til nøytral (N)

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag`

#### 1. Hvorfor riktig svar er riktig

Normal strømvei: **fase (L) → last → nøytral (N)**. PE er beskyttelse, ikke arbeidsstrøm.

#### 2. Hvilken teori spørsmålet tester

Kretsskjema og enlinjeskjema — leksjon kretsskjema-grunnlag

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) N til PE uten last** — N til PE uten last er feil kobling — PE skal ikke bære arbeidsstrøm.

#### 5. Hvorfor alternativ C er feil

**C) PE til L direkte** — PE til L direkte = kortslutning/jordfeil.

#### 6. Hvorfor alternativ D er feil

**D) Jord til jord** — «Jord til jord» er ikke definert strømvei.

#### 7. Huskeregel

Arbeidsstrøm: **L → last → N**. PE = beskyttelse.

---

### Spørsmål 19

**Spørsmål:** Bryter skal normalt plasseres i:

**Alternativer:**
- **A)** Faseleder (L)
- **B)** Nøytralleder (N) alene
- **C)** PE
- **D)** PEN etter splitt

**Riktig svar:** A — Faseleder (L)

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag`

#### 1. Hvorfor riktig svar er riktig

Bryter skal bryte **fase (L)** slik at lasten er spenningsløs ved av. Bryter i N alene er livsfarlig (L kan fortsatt være spenningssatt).

#### 2. Hvilken teori spørsmålet tester

Kretsskjema og enlinjeskjema — leksjon kretsskjema-grunnlag

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Nøytralleder (N) alene** — Bryter kun i **nøytral** etterlater fase spenningssatt — forbudt som eneste bryter.

#### 5. Hvorfor alternativ C er feil

**C) PE** — PE skal aldri brytes for normal av/på.

#### 6. Hvorfor alternativ D er feil

**D) PEN etter splitt** — PEN splittes til N og PE — bryter plasseres i L, ikke i PEN etter splitt som eneste sikring.

#### 7. Huskeregel

Bryter alltid i **L** — aldri kun i N.

---

### Spørsmål 20

**Spørsmål:** Kretsskjema viser:

**Alternativer:**
- **A)** Elektrisk sammenheng, ikke nødvendigvis fysisk plassering
- **B)** Kun romplassering
- **C)** Kun kabelpris
- **D)** Kun arbeidstid

**Riktig svar:** A — Elektrisk sammenheng, ikke nødvendigvis fysisk plassering

**Leksjon:** `grunnleggende-elektrisitet/kretsskjema-grunnlag`

#### 1. Hvorfor riktig svar er riktig

Kretsskjema viser **elektrisk sammenheng** — symboler og forbindelser, ikke nødvendigvis fysisk rekkefølge i rommet.

#### 2. Hvilken teori spørsmålet tester

Kretsskjema og enlinjeskjema — leksjon kretsskjema-grunnlag

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun romplassering** — Romplassering = plantegning.

#### 5. Hvorfor alternativ C er feil

**C) Kun kabelpris** — Kabelpris = anbudsunderlag.

#### 6. Hvorfor alternativ D er feil

**D) Kun arbeidstid** — Arbeidstid = produksjonsplanlegging.

#### 7. Huskeregel

Skjema ≠ **fysisk layout**.

---

### Spørsmål 21

**Spørsmål:** Formålet med risikovurdering er å:

**Alternativer:**
- **A)** Identifisere farer og velge tiltak før arbeid
- **B)** Unngå all dokumentasjon
- **C)** Alltid arbeide ved spenning
- **D)** Erstatte vern i tavle

**Riktig svar:** A — Identifisere farer og velge tiltak før arbeid

**Leksjon:** `sikkerhet/risikovurdering`

#### 1. Hvorfor riktig svar er riktig

Risikovurdering **identifiserer farer og velger tiltak før arbeid** — grunnlag for trygg utførelse (K01).

#### 2. Hvilken teori spørsmålet tester

Risikovurdering (sannsynlighet × konsekvens) — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § risikovurdering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Unngå all dokumentasjon** — Dokumentasjon **etter** ulykker er reaktivt — internkontroll krever forebygging.

#### 5. Hvorfor alternativ C er feil

**C) Alltid arbeide ved spenning** — Arbeid ved spenning er unntak, ikke hovedregel.

#### 6. Hvorfor alternativ D er feil

**D) Erstatte vern i tavle** — Vern i tavle erstatter ikke risikovurdering av arbeidsmetode.

#### 7. Huskeregel

Risiko **før** arbeid — identifiser, vurder, tiltak.

---

### Spørsmål 22

**Spørsmål:** Risiko vurderes som kombinasjon av:

**Alternativer:**
- **A)** Sannsynlighet og konsekvens
- **B)** Spenning og strøm
- **C)** Kabel og vern
- **D)** Pris og tid

**Riktig svar:** A — Sannsynlighet og konsekvens

**Leksjon:** `sikkerhet/risikovurdering`

#### 1. Hvorfor riktig svar er riktig

Risiko = **sannsynlighet × konsekvens**. Lav sannsynlighet + høy konsekvens kan fortsatt kreve tiltak.

#### 2. Hvilken teori spørsmålet tester

Risikovurdering (sannsynlighet × konsekvens) — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § risikovurdering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Spenning og strøm** — Spenning og strøm er **fysiske størrelser**, ikke risikomodell.

#### 5. Hvorfor alternativ C er feil

**C) Kabel og vern** — Kabel og vern er tiltak — ikke risikodefinisjon.

#### 6. Hvorfor alternativ D er feil

**D) Pris og tid** — Pris og tid er økonomi, ikke risikovurdering.

#### 7. Huskeregel

Risiko = **sannsynlighet × konsekvens**.

---

### Spørsmål 23

**Spørsmål:** Typisk fare i elektroarbeid inkluderer:

**Alternativer:**
- **A)** Elektrisk sjokk og brann
- **B)** Kun ergonomiske belastninger uten elektrisk risiko
- **C)** Kun administrative forsinkelser
- **D)** Kun kosmetiske skader på utstyr

**Riktig svar:** A — Elektrisk sjokk og brann

**Leksjon:** `sikkerhet/risikovurdering`

#### 1. Hvorfor riktig svar er riktig

Elektrofarer: **elektrisk sjokk, brann, lysbue**. Disse adresseres i risikovurdering og FSE.

#### 2. Hvilken teori spørsmålet tester

Risikovurdering (sannsynlighet × konsekvens) — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § risikovurdering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun ergonomiske belastninger uten elektrisk risiko** — Ergonomi kan være HMS, men spørsmålet om **typisk elektrofare** — sjokk og brann er sentrale.

#### 5. Hvorfor alternativ C er feil

**C) Kun administrative forsinkelser** — Administrative forsinkelser er ikke sikkerhetsfare.

#### 6. Hvorfor alternativ D er feil

**D) Kun kosmetiske skader på utstyr** — Kosmetiske skader er ikke typisk hovedfare.

#### 7. Huskeregel

Elektro: tenk **sjokk, brann, lysbue**.

---

### Spørsmål 24

**Spørsmål:** Risikovurdering skal:

**Alternativer:**
- **A)** Dokumenteres
- **B)** Kun gjøres muntlig uten etterprøvbarhet
- **C)** Erstattes av vern i fordelingstavle
- **D)** Utelates ved rutineoppgaver

**Riktig svar:** A — Dokumenteres

**Leksjon:** `sikkerhet/risikovurdering`

#### 1. Hvorfor riktig svar er riktig

Risikovurdering skal **dokumenteres** — sporbarhet i internkontroll (K01). Muntlig uten logg holder ikke ved tilsyn.

#### 2. Hvilken teori spørsmålet tester

Risikovurdering (sannsynlighet × konsekvens) — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § risikovurdering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun gjøres muntlig uten etterprøvbarhet** — Kun muntlig = ikke etterprøvbart — brudd på internkontroll.

#### 5. Hvorfor alternativ C er feil

**C) Erstattes av vern i fordelingstavle** — Vern erstatter ikke risikovurdering av arbeidsoppgaven.

#### 6. Hvorfor alternativ D er feil

**D) Utelates ved rutineoppgaver** — Rutine krever også vurdering — «vi gjør det alltid sånn» må dokumenteres.

#### 7. Huskeregel

Risikovurdering = **skriftlig og etterprøvbar**.

---

### Spørsmål 25

**Spørsmål:** Hovedregelen for arbeid i elektriske anlegg er:

**Alternativer:**
- **A)** Spenningsløst arbeid
- **B)** Alltid arbeid ved spenning
- **C)** Arbeid uten verktøy
- **D)** Arbeid uten HMS

**Riktig svar:** A — Spenningsløst arbeid

**Leksjon:** `sikkerhet/arbeid-ved-spenning`

#### 1. Hvorfor riktig svar er riktig

**Spenningsløst arbeid** er hovedregelen i FSE/FEL. Arbeid ved spenning krever særskilt tillatelse og rutiner.

#### 2. Hvilken teori spørsmålet tester

Spenningsløst arbeid og fem-stegs-regelen — FSE/FEL + leksjon arbeid-ved-spenning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Alltid arbeid ved spenning** — Arbeid ved spenning er **unntak**, ikke standard.

#### 5. Hvorfor alternativ C er feil

**C) Arbeid uten verktøy** — Verktøy alene erstatter ikke spenningsløs metode.

#### 6. Hvorfor alternativ D er feil

**D) Arbeid uten HMS** — HMS kreves alltid — ikke «uten HMS».

#### 7. Huskeregel

Hovedregel: **spenningsløst**. Unntak = særskilt.

---

### Spørsmål 26

**Spørsmål:** Før berøring av ledere skal du:

**Alternativer:**
- **A)** Avspenne, sikre og verifisere spenningsløst
- **B)** Kun slå av lysbryter
- **C)** Anta at kursen er død
- **D)** Måle isolasjon først uten avspenning

**Riktig svar:** A — Avspenne, sikre og verifisere spenningsløst

**Leksjon:** `sikkerhet/arbeid-ved-spenning`

#### 1. Hvorfor riktig svar er riktig

Fem-stegs-regelen: **avspenn → sikre → verifiser spenningsløst** (spenningsprøver) før berøring. Lysbryter alene er ikke nok.

#### 2. Hvilken teori spørsmålet tester

Spenningsløst arbeid og fem-stegs-regelen — FSE/FEL + leksjon arbeid-ved-spenning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun slå av lysbryter** — Kun lysbryter = ingen sikring mot feilkobling eller annen fase.

#### 5. Hvorfor alternativ C er feil

**C) Anta at kursen er død** — «Anta død kurs» har drept montører — alltid verifiser.

#### 6. Hvorfor alternativ D er feil

**D) Måle isolasjon først uten avspenning** — Isolasjonsmåling på live anlegg er feil rekkefølge og farlig.

#### 7. Huskeregel

**Avspenn → sikre → mål med spenningsprøver** før berøring.

---

### Spørsmål 27

**Spørsmål:** Arbeid ved spenning er:

**Alternativer:**
- **A)** Unntak med særskilte rutiner
- **B)** Standard uten krav
- **C)** Tillatt for alle med isolerte verktøy
- **D)** Normal praksis uten risikovurdering

**Riktig svar:** A — Unntak med særskilte rutiner

**Leksjon:** `sikkerhet/arbeid-ved-spenning`

#### 1. Hvorfor riktig svar er riktig

Arbeid ved spenning er **unntak** med skriftlige rutiner, risikovurdering og dokumentert kompetanse — ikke for alle.

#### 2. Hvilken teori spørsmålet tester

Spenningsløst arbeid og fem-stegs-regelen — FSE/FEL + leksjon arbeid-ved-spenning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Standard uten krav** — Ingen krav = brudd på FSE.

#### 5. Hvorfor alternativ C er feil

**C) Tillatt for alle med isolerte verktøy** — Isolerte verktøy alene gir ikke generell tillatelse.

#### 6. Hvorfor alternativ D er feil

**D) Normal praksis uten risikovurdering** — Normal praksis uten risikovurdering er forbudt.

#### 7. Huskeregel

Ved spenning = **unntak + rutine + kompetanse**.

---

### Spørsmål 28

**Spørsmål:** Bryter i stue garanterer ikke alltid:

**Alternativer:**
- **A)** At anlegget er spenningsløst
- **B)** At lyset er av
- **C)** At rommet er mørkt
- **D)** At bryteren ser pen ut

**Riktig svar:** A — At anlegget er spenningsløst

**Leksjon:** `sikkerhet/arbeid-ved-spenning`

#### 1. Hvorfor riktig svar er riktig

Stuebryter garanterer ikke **spenningsløst anlegg** — feil kobling, feil kurs eller flere kilder kan gi spenning likevel.

#### 2. Hvilken teori spørsmålet tester

Spenningsløst arbeid og fem-stegs-regelen — FSE/FEL + leksjon arbeid-ved-spenning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) At lyset er av** — Lyset av betyr ikke nødvendigvis at **alle** ledere er spenningsløse.

#### 5. Hvorfor alternativ C er feil

**C) At rommet er mørkt** — Mørkt rom ≠ sikker kurs.

#### 6. Hvorfor alternativ D er feil

**D) At bryteren ser pen ut** — Estetikk er irrelevant for sikkerhet.

#### 7. Huskeregel

**Bryter av ≠ verifisert spenningsløs** — mål alltid.

---

### Spørsmål 29

**Spørsmål:** Internkontroll innebærer at bedriften skal:

**Alternativer:**
- **A)** Systematisk kartlegge farer og ha rutiner
- **B)** Kun dokumentere etter ulykker
- **C)** Overlate all HMS til den enkelte montør
- **D)** Kun følge leverandørmanualer uten egne rutiner

**Riktig svar:** A — Systematisk kartlegge farer og ha rutiner

**Leksjon:** `sikkerhet/internkontroll-hms`

#### 1. Hvorfor riktig svar er riktig

Internkontroll = **systematisk kartlegge farer og ha rutiner** — proaktivt HMS-arbeid (K01).

#### 2. Hvilken teori spørsmålet tester

Internkontroll og HMS — se `THEORY_EXPANDED_PHASE1.md` § internkontroll-hms

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun dokumentere etter ulykker** — Kun etter ulykker = reaktivt, ikke internkontroll.

#### 5. Hvorfor alternativ C er feil

**C) Overlate all HMS til den enkelte montør** — HMS er **bedriftens ansvar**, ikke bare montørens.

#### 6. Hvorfor alternativ D er feil

**D) Kun følge leverandørmanualer uten egne rutiner** — Leverandørmanualer supplerer — erstatter ikke egne rutiner.

#### 7. Huskeregel

Internkontroll = **systematisk + rutiner + dokumentasjon**.

---

### Spørsmål 30

**Spørsmål:** FEL sier hva som skal oppfylles; internkontroll sier:

**Alternativer:**
- **A)** Hvordan bedriften gjør det i praksis
- **B)** Kun pris
- **C)** Kun farge på verktøy
- **D)** Ingenting

**Riktig svar:** A — Hvordan bedriften gjør det i praksis

**Leksjon:** `sikkerhet/internkontroll-hms`

#### 1. Hvorfor riktig svar er riktig

**FEL sier hva** som skal oppfylles; **internkontroll sier hvordan** bedriften gjør det i praksis.

#### 2. Hvilken teori spørsmålet tester

Internkontroll og HMS — se `THEORY_EXPANDED_PHASE1.md` § internkontroll-hms

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun pris** — Pris er ikke forskjellsrollen.

#### 5. Hvorfor alternativ C er feil

**C) Kun farge på verktøy** — Verktøyfarge er irrelevant.

#### 6. Hvorfor alternativ D er feil

**D) Ingenting** — Internkontroll sier definitivt noe — implementering av krav.

#### 7. Huskeregel

**FEL = krav**. **Internkontroll = hvordan**.

---

### Spørsmål 31

**Spørsmål:** HMS står for:

**Alternativer:**
- **A)** Helse, miljø og sikkerhet
- **B)** Høy spenning og motstand
- **C)** Hurtig montasje standard
- **D)** Hovedsikring og måler

**Riktig svar:** A — Helse, miljø og sikkerhet

**Leksjon:** `sikkerhet/internkontroll-hms`

#### 1. Hvorfor riktig svar er riktig

**HMS = Helse, Miljø og Sikkerhet** — overordnet begrep i arbeidslivet.

#### 2. Hvilken teori spørsmålet tester

Internkontroll og HMS — se `THEORY_EXPANDED_PHASE1.md` § internkontroll-hms

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Høy spenning og motstand** — «Høy spenning og motstand» er fabrikkert forkortelse.

#### 5. Hvorfor alternativ C er feil

**C) Hurtig montasje standard** — «Hurtig montasje standard» finnes ikke.

#### 6. Hvorfor alternativ D er feil

**D) Hovedsikring og måler** — «Hovedsikring og måler» er feil.

#### 7. Huskeregel

**H**else **M**iljø **S**ikkerhet.

---

### Spørsmål 32

**Spørsmål:** Dokumentasjon av arbeidsoppdrag er viktig fordi:

**Alternativer:**
- **A)** Det viser at rutiner er fulgt
- **B)** Det erstatter behov for opplæring
- **C)** Det gjør FEL-krav overflødige
- **D)** Det kun er et salgsargument

**Riktig svar:** A — Det viser at rutiner er fulgt

**Leksjon:** `sikkerhet/internkontroll-hms`

#### 1. Hvorfor riktig svar er riktig

Dokumentasjon **viser at rutiner er fulgt** — viktig ved tilsyn, reklamasjon og læring (K01/K20).

#### 2. Hvilken teori spørsmålet tester

Internkontroll og HMS — se `THEORY_EXPANDED_PHASE1.md` § internkontroll-hms

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Det erstatter behov for opplæring** — Dokumentasjon **supplerer** opplæring — erstatter den ikke.

#### 5. Hvorfor alternativ C er feil

**C) Det gjør FEL-krav overflødige** — FEL-krav forblir — dokumentasjon viser etterlevelse.

#### 6. Hvorfor alternativ D er feil

**D) Det kun er et salgsargument** — Mer enn salg — juridisk og kvalitetssikring.

#### 7. Huskeregel

Dokumenter = **bevis på etterlevelse**.

---

### Spørsmål 33

**Spørsmål:** PPE står for:

**Alternativer:**
- **A)** Personlig verneutstyr
- **B)** Potensiell parallell effekt
- **C)** Primær parallell enhet
- **D)** Permanent pen jording

**Riktig svar:** A — Personlig verneutstyr

**Leksjon:** `sikkerhet/verneutstyr`

#### 1. Hvorfor riktig svar er riktig

**PPE = Personlig verneutstyr** (hansker, hjelm, vernesko, briller).

#### 2. Hvilken teori spørsmålet tester

Personlig verneutstyr (PPE) — leksjon verneutstyr, K04

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Potensiell parallell effekt** — «Potensiell parallell effekt» er fabrikkert.

#### 5. Hvorfor alternativ C er feil

**C) Primær parallell enhet** — «Primær parallell enhet» finnes ikke.

#### 6. Hvorfor alternativ D er feil

**D) Permanent pen jording** — «Permanent pen jording» er feil.

#### 7. Huskeregel

**P**ersonlig **P**rotective **E**quipment = verneutstyr.

---

### Spørsmål 34

**Spørsmål:** Vanlige arbeidshansker beskytter:

**Alternativer:**
- **A)** Mot kutt — ikke primært mot elektrisk sjokk
- **B)** Mot all høyspenning
- **C)** Mot alt
- **D)** Ikke noe

**Riktig svar:** A — Mot kutt — ikke primært mot elektrisk sjokk

**Leksjon:** `sikkerhet/verneutstyr`

#### 1. Hvorfor riktig svar er riktig

Vanlige hansker beskytter mot **kutt og mekanisk skade** — **ikke** mot elektrisk sjokk ved spenning. PPE erstatter ikke spenningsløst arbeid.

#### 2. Hvilken teori spørsmålet tester

Personlig verneutstyr (PPE) — leksjon verneutstyr, K04

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Mot all høyspenning** — Ingen vanlige hansker beskytter mot **høyspenning** generelt.

#### 5. Hvorfor alternativ C er feil

**C) Mot alt** — PPE beskytter mot **noe** — ikke «alt».

#### 6. Hvorfor alternativ D er feil

**D) Ikke noe** — Hansker har klart vernformål — kutt.

#### 7. Huskeregel

Hansker ≠ **elektrisk isolasjon** ved spenning.

---

### Spørsmål 35

**Spørsmål:** Før bruk av verneutstyr skal du:

**Alternativer:**
- **A)** Inspisere tilstand og gyldighet
- **B)** Bruke det uten kontroll hvis det ser rent ut
- **C)** Dele med kollega uten merking
- **D)** Lagre det sammen med skarpe verktøy

**Riktig svar:** A — Inspisere tilstand og gyldighet

**Leksjon:** `sikkerhet/verneutstyr`

#### 1. Hvorfor riktig svar er riktig

Før bruk: **inspiser tilstand, merking, gyldighet** (sertifikat, hull, elde). Defekt PPE kan gi falsk trygghet.

#### 2. Hvilken teori spørsmålet tester

Personlig verneutstyr (PPE) — leksjon verneutstyr, K04

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Bruke det uten kontroll hvis det ser rent ut** — «Ser rent ut» = utilstrekkelig — sjekk isolasjon og dato.

#### 5. Hvorfor alternativ C er feil

**C) Dele med kollega uten merking** — Deling uten kontroll = ukjent slitasje.

#### 6. Hvorfor alternativ D er feil

**D) Lagre det sammen med skarpe verktøy** — Lagring med skarpe verktøy kan skade isolasjon.

#### 7. Huskeregel

**Inspiser PPE hver gang** før bruk.

---

### Spørsmål 36

**Spørsmål:** Vernesko på byggeplass er:

**Alternativer:**
- **A)** Grunnleggende PPE
- **B)** Valgfritt for korte oppdrag
- **C)** Kun nødvendig ved høyspenning
- **D)** Erstattet av vanlige joggesko utendørs

**Riktig svar:** A — Grunnleggende PPE

**Leksjon:** `sikkerhet/verneutstyr`

#### 1. Hvorfor riktig svar er riktig

**Vernesko er grunnleggende PPE** på byggeplass — beskyttelse mot fallende gjenstander og punktering (K04).

#### 2. Hvilken teori spørsmålet tester

Personlig verneutstyr (PPE) — leksjon verneutstyr, K04

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Valgfritt for korte oppdrag** — Korte oppdrag fritar ikke — HMS gjelder alltid på anlegg.

#### 5. Hvorfor alternativ C er feil

**C) Kun nødvendig ved høyspenning** — Vernesko gjelder **all** byggeplass, ikke bare høyspenning.

#### 6. Hvorfor alternativ D er feil

**D) Erstattet av vanlige joggesko utendørs** — Joggesko oppfyller ikke krav til vernesko (tåhette, såle).

#### 7. Huskeregel

Byggeplass = **vernesko minimum**.

---

### Spørsmål 37

**Spørsmål:** Første tiltak ved strømgjennomgang er:

**Alternativer:**
- **A)** Slå av strømmen / skille offeret fra spenning
- **B)** Gi vann for å «lade ut» kroppen
- **C)** Berøre offeret for å vurdere puls
- **D)** Flytte offeret umiddelbart uten å sikre strøm

**Riktig svar:** A — Slå av strømmen / skille offeret fra spenning

**Leksjon:** `sikkerhet/forstehjelp-strom`

#### 1. Hvorfor riktig svar er riktig

Første tiltak: **slå av strøm / skille offeret fra spenning** uten selv å bli offer (avstand, isolert gjenstand, hovedbryter).

#### 2. Hvilken teori spørsmålet tester

Førstehjelp ved strømgjennomgang — leksjon forstehjelp-strom, K03

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Gi vann for å «lade ut» kroppen** — Vann «lader ikke ut» — farlig og feil.

#### 5. Hvorfor alternativ C er feil

**C) Berøre offeret for å vurdere puls** — Berøre offer som kan være spenningssatt = du blir offer #2.

#### 6. Hvorfor alternativ D er feil

**D) Flytte offeret umiddelbart uten å sikre strøm** — Flytte uten å sikre strøm = fortsatt fare.

#### 7. Huskeregel

**Strøm av først** — beskytt deg selv.

---

### Spørsmål 38

**Spørsmål:** Ved strømgjennomgang skal du ringe:

**Alternativer:**
- **A)** 113
- **B)** 110
- **C)** 1881
- **D)** Ingen

**Riktig svar:** A — 113

**Leksjon:** `sikkerhet/forstehjelp-strom`

#### 1. Hvorfor riktig svar er riktig

Akutt medisinsk nød = **113** (Norge). 110 = politi, 1881 = katalog.

#### 2. Hvilken teori spørsmålet tester

Førstehjelp ved strømgjennomgang — leksjon forstehjelp-strom, K03

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 110** — = politi.

#### 5. Hvorfor alternativ C er feil

**C) 1881** — = opplysningen/katalog.

#### 6. Hvorfor alternativ D er feil

**D) Ingen** — Alltid ring nødnummer ved alvorlig strømgjennomgang.

#### 7. Huskeregel

Medisinsk nød = **113**.

---

### Spørsmål 39

**Spørsmål:** Person som har fått strømgjennomgang skal:

**Alternativer:**
- **A)** Alltid vurderes av helsepersonell
- **B)** Aldri til lege
- **C)** Kun sendes hjem uten kontroll
- **D)** Ignoreres hvis de kan gå

**Riktig svar:** A — Alltid vurderes av helsepersonell

**Leksjon:** `sikkerhet/forstehjelp-strom`

#### 1. Hvorfor riktig svar er riktig

Strømgjennomgang krever **alltid vurdering av helsepersonell** — indre skader (arytmi, forbrenning) kan komme timer senere.

#### 2. Hvilken teori spørsmålet tester

Førstehjelp ved strømgjennomgang — leksjon forstehjelp-strom, K03

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Aldri til lege** — Lege/vurdering kan være livsnødvendig.

#### 5. Hvorfor alternativ C er feil

**C) Kun sendes hjem uten kontroll** — «Kan gå» ≠ frisk — klassisk feil.

#### 6. Hvorfor alternativ D er feil

**D) Ignoreres hvis de kan gå** — Ignorere = livsfarlig.

#### 7. Huskeregel

Strømgjennomgang → **alltid lege/113**.

---

### Spørsmål 40

**Spørsmål:** HLR skal startes når:

**Alternativer:**
- **A)** Personen ikke puster normalt
- **B)** Personen har smerter i finger
- **C)** Personen er trøtt
- **D)** Personen ber om det uten nød

**Riktig svar:** A — Personen ikke puster normalt

**Leksjon:** `sikkerhet/forstehjelp-strom`

#### 1. Hvorfor riktig svar er riktig

**HLR** når personen **ikke puster normalt** — ikke ved smerte i finger eller tretthet alene.

#### 2. Hvilken teori spørsmålet tester

Førstehjelp ved strømgjennomgang — leksjon forstehjelp-strom, K03

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Personen har smerter i finger** — Finger smerte = førstehjelp, ikke nødvendigvis HLR.

#### 5. Hvorfor alternativ C er feil

**C) Personen er trøtt** — Trøtthet alene = ikke HLR-indikasjon.

#### 6. Hvorfor alternativ D er feil

**D) Personen ber om det uten nød** — HLR uten nød (normal pust) er feil.

#### 7. Huskeregel

HLR når: **ingen normal pust**.

---

### Spørsmål 41

**Spørsmål:** FEL gjelder for:

**Alternativer:**
- **A)** Elektriske lavspenningsanlegg
- **B)** Kun høyspenningsanlegg over 22 kV
- **C)** Kun tele- og datanett uten strøm
- **D)** Kun mobile batterianlegg

**Riktig svar:** A — Elektriske lavspenningsanlegg

**Leksjon:** `fel-forskrifter/fel-innledning`

#### 1. Hvorfor riktig svar er riktig

**FEL** (Forskrift om elektriske lavspenningsanlegg) gjelder **elektriske lavspenningsanlegg** — bolig, næring, installasjoner opp til definert grense (typisk 1000 V AC).

#### 2. Hvilken teori spørsmålet tester

FEL virkeområde, NEK 400, samsvar — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § fel-innledning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun høyspenningsanlegg over 22 kV** — Høyspenning over 22 kV har **egne** forskrifter — ikke FEL alene.

#### 5. Hvorfor alternativ C er feil

**C) Kun tele- og datanett uten strøm** — Tele/datanett uten strømforsyning er utenfor FELs kjerne.

#### 6. Hvorfor alternativ D er feil

**D) Kun mobile batterianlegg** — Mobile batterianlegg kan omfattes når de er del av lavspenningsanlegg — FEL er ikke «kun» dette unntaket.

#### 7. Huskeregel

FEL = **elektriske lavspenningsanlegg**.

---

### Spørsmål 42

**Spørsmål:** Faglig arbeid på elektriske anlegg skal utføres av:

**Alternativer:**
- **A)** Registrert elvirksomhet
- **B)** Enhver uten krav
- **C)** Kun bruker
- **D)** Kun nettselskap

**Riktig svar:** A — Registrert elvirksomhet

**Leksjon:** `fel-forskrifter/fel-innledning`

#### 1. Hvorfor riktig svar er riktig

Faglig arbeid skal utføres av **registrert elvirksomhet** med ansvarlig søker og riktig kompetanse (K01/K02).

#### 2. Hvilken teori spørsmålet tester

FEL virkeområde, NEK 400, samsvar — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § fel-innledning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Enhver uten krav** — «Enhver uten krav» = ukyndig arbeid — forbudt for de fleste installasjoner.

#### 5. Hvorfor alternativ C er feil

**C) Kun bruker** — Bruker kan gjøre **begrenset** egeninnsats — ikke alt faglig arbeid.

#### 6. Hvorfor alternativ D er feil

**D) Kun nettselskap** — Nettselskap eier nett, ikke all installasjon i bygget.

#### 7. Huskeregel

Faglig installasjon = **registrert elvirksomhet**.

---

### Spørsmål 43

**Spørsmål:** Samsvarserklæring dokumenterer at:

**Alternativer:**
- **A)** Anlegg oppfyller krav
- **B)** Anlegg er gratis
- **C)** Anlegg er gammelt
- **D)** Anlegg ikke trenger vedlikehold

**Riktig svar:** A — Anlegg oppfyller krav

**Leksjon:** `fel-forskrifter/fel-innledning`

#### 1. Hvorfor riktig svar er riktig

**Samsvarserklæring** dokumenterer at anlegget **oppfyller krav** ved ferdigstillelse/endring — juridisk og praktisk bevis.

#### 2. Hvilken teori spørsmålet tester

FEL virkeområde, NEK 400, samsvar — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § fel-innledning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Anlegg er gratis** — Gratis = irrelevant.

#### 5. Hvorfor alternativ C er feil

**C) Anlegg er gammelt** — Alder dokumenteres ikke som «samsvar» alene.

#### 6. Hvorfor alternativ D er feil

**D) Anlegg ikke trenger vedlikehold** — Vedlikehold kreves uansett — samsvar gjelder oppfyllelse ved utlevering.

#### 7. Huskeregel

Samsvarserklæring = **anlegget oppfyller krav**.

---

### Spørsmål 44

**Spørsmål:** NEK 400 er:

**Alternativer:**
- **A)** Norm som viser hvordan FEL oppfylles praktisk
- **B)** Erstatning for arbeidsmiljøloven
- **C)** Valgfri veiledning uten teknisk status
- **D)** Norm kun for industrielle motoranlegg

**Riktig svar:** A — Norm som viser hvordan FEL oppfylles praktisk

**Leksjon:** `fel-forskrifter/fel-innledning`

#### 1. Hvorfor riktig svar er riktig

**NEK 400** er normen som viser **hvordan FEL oppfylles praktisk** — dimensjonering, vern, jording. FEL = lovkrav, NEK 400 = metode.

#### 2. Hvilken teori spørsmålet tester

FEL virkeområde, NEK 400, samsvar — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § fel-innledning

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Erstatning for arbeidsmiljøloven** — NEK 400 erstatter **ikke** arbeidsmiljøloven.

#### 5. Hvorfor alternativ C er feil

**C) Valgfri veiledning uten teknisk status** — NEK 400 er **normativ** referanse — ikke «valgfri brochure».

#### 6. Hvorfor alternativ D er feil

**D) Norm kun for industrielle motoranlegg** — NEK 400 gjelder **lavspenning generelt**, ikke kun industri.

#### 7. Huskeregel

**FEL = krav**. **NEK 400 = hvordan**.

---

### Spørsmål 45

**Spørsmål:** Grunnleggende beskyttelse mot sjokk inkluderer:

**Alternativer:**
- **A)** Isolasjon og kapsling
- **B)** Kun maling
- **C)** Kun merking
- **D)** Ingen tiltak

**Riktig svar:** A — Isolasjon og kapsling

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk`

#### 1. Hvorfor riktig svar er riktig

**Grunnleggende beskyttelse** = isolasjon, kapsling, avstand — hindrer **direkte** berøring av spenningssatte deler.

#### 2. Hvilken teori spørsmålet tester

Grunnleggende/feilbeskyttelse, SELV/PELV — se `THEORY_EXPANDED_PHASE1.md` § beskyttelse-sjokk

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun maling** — Maling alene er ikke godkjent beskyttelse.

#### 5. Hvorfor alternativ C er feil

**C) Kun merking** — Merking er **informasjon**, ikke fysisk beskyttelse.

#### 6. Hvorfor alternativ D er feil

**D) Ingen tiltak** — Ingen tiltak = brudd på FEL.

#### 7. Huskeregel

Grunnleggende = **isolasjon + kapsling**. Feil = **utkobling** (RCD, automat).

---

### Spørsmål 46

**Spørsmål:** Feilbeskyttelse i TN-anlegg omfatter blant annet typisk:

**Alternativer:**
- **A)** Automatisk utkobling ved jordfeil
- **B)** Kun synlig advarselsmerking
- **C)** Kun bruk av 230 V i alle soner
- **D)** Kun ekstra tykk kabel uten vern

**Riktig svar:** A — Automatisk utkobling ved jordfeil

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk`

#### 1. Hvorfor riktig svar er riktig

I **TN-anlegg** er **automatisk utkobling ved jordfeil** (RCD/automat + PE) sentral **feilbeskyttelse** — rask nok til å begrense sjokk.

#### 2. Hvilken teori spørsmålet tester

Grunnleggende/feilbeskyttelse, SELV/PELV — se `THEORY_EXPANDED_PHASE1.md` § beskyttelse-sjokk

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun synlig advarselsmerking** — Advarselsmerking alene = grunnleggende/info — ikke feilbeskyttelse.

#### 5. Hvorfor alternativ C er feil

**C) Kun bruk av 230 V i alle soner** — 230 V i alle soner er **feil** (våtrom sone 0).

#### 6. Hvorfor alternativ D er feil

**D) Kun ekstra tykk kabel uten vern** — Tykk kabel uten vern løser ikke feilbeskyttelse.

#### 7. Huskeregel

TN feilbeskyttelse = **automatisk utkobling** + PE.

---

### Spørsmål 47

**Spørsmål:** SELV er:

**Alternativer:**
- **A)** Sikker ekstra lav spenning
- **B)** Alltid 230 V
- **C)** Samme som PEN
- **D)** Kun for motor

**Riktig svar:** A — Sikker ekstra lav spenning

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk`

#### 1. Hvorfor riktig svar er riktig

**SELV** = Safety Extra Low Voltage — **sikker ekstra lav spenning** (typisk ≤ 50 V AC generelt, strengere i våtrom).

#### 2. Hvilken teori spørsmålet tester

Grunnleggende/feilbeskyttelse, SELV/PELV — se `THEORY_EXPANDED_PHASE1.md` § beskyttelse-sjokk

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Alltid 230 V** — 230 V er **ikke** SELV.

#### 5. Hvorfor alternativ C er feil

**C) Samme som PEN** — PEN er jord/nøytral-kombinasjon — ikke SELV.

#### 6. Hvorfor alternativ D er feil

**D) Kun for motor** — SELV brukes også utenfor motor (våtrom, leker).

#### 7. Huskeregel

SELV = **ekstra lav spenning** med sikker isolasjon.

---

### Spørsmål 48

**Spørsmål:** Dobbelt eller forsterket isolasjon er:

**Alternativer:**
- **A)** Beskyttelsestiltak
- **B)** Kun dekor
- **C)** Kun for høyspenning uten regler
- **D)** Forbudt

**Riktig svar:** A — Beskyttelsestiltak

**Leksjon:** `fel-forskrifter/beskyttelse-sjokk`

#### 1. Hvorfor riktig svar er riktig

**Dobbelt/forsterket isolasjon** er godkjent **beskyttelsestiltak** (klasse II-utstyr) — to isolasjonslag uten PE.

#### 2. Hvilken teori spørsmålet tester

Grunnleggende/feilbeskyttelse, SELV/PELV — se `THEORY_EXPANDED_PHASE1.md` § beskyttelse-sjokk

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun dekor** — Dekor = irrelevant.

#### 5. Hvorfor alternativ C er feil

**C) Kun for høyspenning uten regler** — Regler finnes også for lavspenning (klasse II).

#### 6. Hvorfor alternativ D er feil

**D) Forbudt** — Ikke forbudt — utbredt i ladekabler og verktøy.

#### 7. Huskeregel

Klasse II = **dobbelt isolasjon**, ingen PE.

---

### Spørsmål 49

**Spørsmål:** Overstrømsvern skal beskytte mot:

**Alternativer:**
- **A)** Overlast og kortslutning
- **B)** Kun overspenning fra lyn
- **C)** Kun jordfeil uten overstrøm
- **D)** Kun spenningsfall i lange kurser

**Riktig svar:** A — Overlast og kortslutning

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse`

#### 1. Hvorfor riktig svar er riktig

**Overstrømsvern** beskytter mot **overlast** (for høy strøm over tid) og **kortslutning** (svært høy momentanstrøm).

#### 2. Hvilken teori spørsmålet tester

Overstrømsvern (In, kurve B/C) — se `THEORY_EXPANDED_PHASE1.md` § overstrom-beskyttelse

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun overspenning fra lyn** — Overspenning (lyn) = **overspenningsvern (OV)**, ikke overstrømsvern.

#### 5. Hvorfor alternativ C er feil

**C) Kun jordfeil uten overstrøm** — Jordfeil uten overstrøm = **RCD**, ikke automat alene.

#### 6. Hvorfor alternativ D er feil

**D) Kun spenningsfall i lange kurser** — Spenningsfall dimensjonerer kabel — vern utløser på **strøm**.

#### 7. Huskeregel

Overstrøm = **overlast + kortslutning**.

---

### Spørsmål 50

**Spørsmål:** B16 på automatsikring betyr typisk:

**Alternativer:**
- **A)** Kurve B, 16 A nominell strøm
- **B)** 16 kW
- **C)** 16 V
- **D)** 16 mm kabel alltid

**Riktig svar:** A — Kurve B, 16 A nominell strøm

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse`

#### 1. Hvorfor riktig svar er riktig

**B16** = kurve **B**, **16 A** nominell strøm (In). B-kurve for bolig/generell bruk.

#### 2. Hvilken teori spørsmålet tester

Overstrømsvern (In, kurve B/C) — se `THEORY_EXPANDED_PHASE1.md` § overstrom-beskyttelse

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 16 kW** — 16 kW er effekt, ikke merking.

#### 5. Hvorfor alternativ C er feil

**C) 16 V** — 16 V er spenning.

#### 6. Hvorfor alternativ D er feil

**D) 16 mm kabel alltid** — 16 mm² er kabel — ikke automatmerking.

#### 7. Huskeregel

**B16** = kurve B + **16 A In**.

---

### Spørsmål 51

**Spørsmål:** Kortslutning gir:

**Alternativer:**
- **A)** Svært høy strøm på kort tid
- **B)** Ingen strøm
- **C)** Kun lav strøm over lang tid
- **D)** Kun høy spenning uten strøm

**Riktig svar:** A — Svært høy strøm på kort tid

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse`

#### 1. Hvorfor riktig svar er riktig

Kortslutning gir **svært høy strøm** på kort tid — magnetisk utløsning i automat må slå til.

#### 2. Hvilken teori spørsmålet tester

Overstrømsvern (In, kurve B/C) — se `THEORY_EXPANDED_PHASE1.md` § overstrom-beskyttelse

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Ingen strøm** — Kortslutning = maks strøm, ikke null.

#### 5. Hvorfor alternativ C er feil

**C) Kun lav strøm over lang tid** — Overlast = lavere strøm over **lang** tid — annen utløsningsmekanisme.

#### 6. Hvorfor alternativ D er feil

**D) Kun høy spenning uten strøm** — Kortslutning har både spenning og høy strøm.

#### 7. Huskeregel

Kortslutning = **høy I, kort tid** → magnetisk utløsning.

---

### Spørsmål 52

**Spørsmål:** Vern skal dimensjoneres i forhold til:

**Alternativer:**
- **A)** Kabel og belastning
- **B)** Kun farge
- **C)** Kun merke på verktøy
- **D)** Kun romstørrelse

**Riktig svar:** A — Kabel og belastning

**Leksjon:** `fel-forskrifter/overstrom-beskyttelse`

#### 1. Hvorfor riktig svar er riktig

Vern dimensjoneres mot **kabel (Iz)** og **belastning (Ib)** — koordinert valg (K05).

#### 2. Hvilken teori spørsmålet tester

Overstrømsvern (In, kurve B/C) — se `THEORY_EXPANDED_PHASE1.md` § overstrom-beskyttelse

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun farge** — Farge = irrelevant.

#### 5. Hvorfor alternativ C er feil

**C) Kun merke på verktøy** — Verktøymerke = irrelevant.

#### 6. Hvorfor alternativ D er feil

**D) Kun romstørrelse** — Romstørrelse påvirker ikke In direkte.

#### 7. Huskeregel

**In, Ib, Iz** — koordiner vern, last og kabel.

---

### Spørsmål 53

**Spørsmål:** RCD/HI måler:

**Alternativer:**
- **A)** Differansestrøm (lekkasje)
- **B)** Kun total strøm uten differanse
- **C)** Kun temperatur
- **D)** Kun luftfuktighet

**Riktig svar:** A — Differansestrøm (lekkasje)

**Leksjon:** `fel-forskrifter/jordfeil-rcd`

#### 1. Hvorfor riktig svar er riktig

**RCD/HI** sammenligner inn- og utgående strøm — utløser ved **differansestrøm (lekkasje)** til jord.

#### 2. Hvilken teori spørsmålet tester

Jordfeil og RCD/HI — se `THEORY_EXPANDED_PHASE1.md` § jordfeil-rcd

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun total strøm uten differanse** — Total strøm uten differanse = vanlig strømtransformator, ikke jordfeilvern.

#### 5. Hvorfor alternativ C er feil

**C) Kun temperatur** — Temperatur = termisk overvåking, annet prinsipp.

#### 6. Hvorfor alternativ D er feil

**D) Kun luftfuktighet** — Luftfuktighet måles ikke av RCD.

#### 7. Huskeregel

RCD = **differansestrøm** (lekkasje).

---

### Spørsmål 54

**Spørsmål:** Typisk personvern i bolig er RCD med:

**Alternativer:**
- **A)** 30 mA
- **B)** 300 A
- **C)** 30 A
- **D)** 3000 mA

**Riktig svar:** A — 30 mA

**Leksjon:** `fel-forskrifter/jordfeil-rcd`

#### 1. Hvorfor riktig svar er riktig

**30 mA** RCD er standard **personbeskyttelse** i bolig — utløser før farlig sjokkvarighet.

#### 2. Hvilken teori spørsmålet tester

Jordfeil og RCD/HI — se `THEORY_EXPANDED_PHASE1.md` § jordfeil-rcd

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 300 A** — 300 A er strøm, ikke lekkasje.

#### 5. Hvorfor alternativ C er feil

**C) 30 A** — 30 A er overstrøm — ikke RCD-terskel.

#### 6. Hvorfor alternativ D er feil

**D) 3000 mA** — 3000 mA (3 A) er brannvern/aggregat — ikke person.

#### 7. Huskeregel

Personvern = **30 mA**. Brann/aggregat = **300 mA**.

---

### Spørsmål 55

**Spørsmål:** Jordfeil oppstår når strøm:

**Alternativer:**
- **A)** Lekker til jord via feil
- **B)** Kun går i nøytral planlagt
- **C)** Alltid er null
- **D)** Kun er DC

**Riktig svar:** A — Lekker til jord via feil

**Leksjon:** `fel-forskrifter/jordfeil-rcd`

#### 1. Hvorfor riktig svar er riktig

**Jordfeil** = strøm **lekkasjer til jord** via feil (isolasjonssvikt, kropp, vann).

#### 2. Hvilken teori spørsmålet tester

Jordfeil og RCD/HI — se `THEORY_EXPANDED_PHASE1.md` § jordfeil-rcd

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun går i nøytral planlagt** — Planlagt strøm i N er **normal drift**, ikke jordfeil.

#### 5. Hvorfor alternativ C er feil

**C) Alltid er null** — Jordfeil gir nettopp **unormal** strøm til jord.

#### 6. Hvorfor alternativ D er feil

**D) Kun er DC** — Jordfeil kan være AC eller DC avhengig av anlegg.

#### 7. Huskeregel

Jordfeil = **uønsket strøm til jord**.

---

### Spørsmål 56

**Spørsmål:** RCD testknapp skal brukes:

**Alternativer:**
- **A)** Regelmessig (typisk månedlig av bruker)
- **B)** Aldri
- **C)** Kun ved installasjon uten videre
- **D)** Kun når vernet er defekt

**Riktig svar:** A — Regelmessig (typisk månedlig av bruker)

**Leksjon:** `fel-forskrifter/jordfeil-rcd`

#### 1. Hvorfor riktig svar er riktig

RCD **testknapp** skal brukes **regelmessig** (typisk månedlig av bruker) — simulerer differansestrøm.

#### 2. Hvilken teori spørsmålet tester

Jordfeil og RCD/HI — se `THEORY_EXPANDED_PHASE1.md` § jordfeil-rcd

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Aldri** — Aldri teste = dårlig vedlikehold.

#### 5. Hvorfor alternativ C er feil

**C) Kun ved installasjon uten videre** — Kun ved installasjon = utilstrekkelig.

#### 6. Hvorfor alternativ D er feil

**D) Kun når vernet er defekt** — Test ved defekt er for sent — forebyggende test.

#### 7. Huskeregel

Test RCD **månedlig** med testknapp.

---

### Spørsmål 57

**Spørsmål:** IP-grad angir beskyttelse mot:

**Alternativer:**
- **A)** Faste partikler og vann
- **B)** Kun pris
- **C)** Kun spenning
- **D)** Kun strøm

**Riktig svar:** A — Faste partikler og vann

**Leksjon:** `fel-forskrifter/rom-soner-ip`

#### 1. Hvorfor riktig svar er riktig

**IP-grad** (Ingress Protection) angir beskyttelse mot **faste partikler** (1. siffer) og **vann** (2. siffer).

#### 2. Hvilken teori spørsmålet tester

Rom, soner og IP — se `THEORY_EXPANDED_PHASE1.md` § rom-soner-ip

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun pris** — Pris = irrelevant.

#### 5. Hvorfor alternativ C er feil

**C) Kun spenning** — Spenning = isolasjonsklasse, ikke IP.

#### 6. Hvorfor alternativ D er feil

**D) Kun strøm** — Strøm = ikke IP.

#### 7. Huskeregel

**IP** = støv/partikler + vann.

---

### Spørsmål 58

**Spørsmål:** I våtrom sone 0 gjelder:

**Alternativer:**
- **A)** 230 V er forbudt — kun SELV ≤ 12 V AC
- **B)** Alle stikk uten krav
- **C)** Ingen regler
- **D)** Kun høyspenning

**Riktig svar:** A — 230 V er forbudt — kun SELV ≤ 12 V AC

**Leksjon:** `fel-forskrifter/rom-soner-ip`

#### 1. Hvorfor riktig svar er riktig

**Sone 0** (badekar/dusj) — **230 V forbudt**. Kun **SELV ≤ 12 V AC** (NEK 400 våtrom).

#### 2. Hvilken teori spørsmålet tester

Rom, soner og IP — se `THEORY_EXPANDED_PHASE1.md` § rom-soner-ip

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Alle stikk uten krav** — Stikk uten krav = farlig i sone 0.

#### 5. Hvorfor alternativ C er feil

**C) Ingen regler** — Strenge regler gjelder — ikke «ingen regler».

#### 6. Hvorfor alternativ D er feil

**D) Kun høyspenning** — Høyspenning er aldri tillatt i våtrom.

#### 7. Huskeregel

Sone 0 = **ingen 230 V** — max **12 V AC SELV**.

---

### Spørsmål 59

**Spørsmål:** IP44 betyr blant annet beskyttelse mot:

**Alternativer:**
- **A)** Sprut fra alle retninger
- **B)** Nedsenking i vann (IPX7)
- **C)** Kun støv uten vannbeskyttelse
- **D)** Eksplosive atmosfærer (ATEX)

**Riktig svar:** A — Sprut fra alle retninger

**Leksjon:** `fel-forskrifter/rom-soner-ip`

#### 1. Hvorfor riktig svar er riktig

**IP44**: 4 = verktøy/staver >1 mm; 4 = **sprut fra alle retninger** — typisk utendørs stikk.

#### 2. Hvilken teori spørsmålet tester

Rom, soner og IP — se `THEORY_EXPANDED_PHASE1.md` § rom-soner-ip

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Nedsenking i vann (IPX7)** — Nedsenking = **IPX7/IP67**.

#### 5. Hvorfor alternativ C er feil

**C) Kun støv uten vannbeskyttelse** — Kun støv uten vann = IP4X eller lavere vannsiffer.

#### 6. Hvorfor alternativ D er feil

**D) Eksplosive atmosfærer (ATEX)** — ATEX = eksplosive atmosfærer — annet regelverk.

#### 7. Huskeregel

IP44 = **sprutbeskyttet** — 2. siffer 4 = sprut.

---

### Spørsmål 60

**Spørsmål:** Utendørs utstyr bør typisk ha:

**Alternativer:**
- **A)** Høyere IP-grad enn innendørs tørt rom
- **B)** Lavere IP enn innendørs
- **C)** IP00
- **D)** Ingen kapsling

**Riktig svar:** A — Høyere IP-grad enn innendørs tørt rom

**Leksjon:** `fel-forskrifter/rom-soner-ip`

#### 1. Hvorfor riktig svar er riktig

Utendørs utstyr trenger **høyere IP** enn tørt innendørs — regn, snø, støv.

#### 2. Hvilken teori spørsmålet tester

Rom, soner og IP — se `THEORY_EXPANDED_PHASE1.md` § rom-soner-ip

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Lavere IP enn innendørs** — Lavere IP utendørs = vanninntrengning.

#### 5. Hvorfor alternativ C er feil

**C) IP00** — IP00 = ingen beskyttelse — uegnet utendørs.

#### 6. Hvorfor alternativ D er feil

**D) Ingen kapsling** — Kapsling kreves — «ingen» er feil.

#### 7. Huskeregel

Utendørs = **høyere IP** enn tørt rom.

---

### Spørsmål 61

**Spørsmål:** For isolasjonsmåling brukes typisk:

**Alternativer:**
- **A)** Isolasjonstester (megger)
- **B)** Kun ohmmeter på live kurs
- **C)** Kun termometer
- **D)** Kun barometer

**Riktig svar:** A — Isolasjonstester (megger)

**Leksjon:** `maleteknikk/maleinstrumenter`

#### 1. Hvorfor riktig svar er riktig

**Isolasjonstester (megger)** bruker høy DC-testspenning (250/500/1000 V) på **avspent** kurs — måler MΩ.

#### 2. Hvilken teori spørsmålet tester

Måleinstrumenter (multimeter, megger, spenningsprøver) — `THEORY_EXPANDED_PHASE1_BATCH2.md` § maleinstrumenter

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun ohmmeter på live kurs** — Ohmmeter på live = **farlig** og feil.

#### 5. Hvorfor alternativ C er feil

**C) Kun termometer** — Termometer = temperatur.

#### 6. Hvorfor alternativ D er feil

**D) Kun barometer** — Barometer = trykk.

#### 7. Huskeregel

Isolasjon = **megger på avspent kurs**.

---

### Spørsmål 62

**Spørsmål:** Multimeter brukes blant annet til:

**Alternativer:**
- **A)** Spenning, strøm og motstand
- **B)** Kun jordingsmotstand uten riktig instrument
- **C)** Kun fukt
- **D)** Kun trykk

**Riktig svar:** A — Spenning, strøm og motstand

**Leksjon:** `maleteknikk/maleinstrumenter`

#### 1. Hvorfor riktig svar er riktig

**Multimeter** måler spenning, strøm og motstand — allround, velg riktig modus og CAT.

#### 2. Hvilken teori spørsmålet tester

Måleinstrumenter (multimeter, megger, spenningsprøver) — `THEORY_EXPANDED_PHASE1_BATCH2.md` § maleinstrumenter

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun jordingsmotstand uten riktig instrument** — Jordingsmotstand krever **dedikert metode/instrument** — ikke vanlig multimeter alene.

#### 5. Hvorfor alternativ C er feil

**C) Kun fukt** — Fukt = fuktmåler.

#### 6. Hvorfor alternativ D er feil

**D) Kun trykk** — Trykk = manometer.

#### 7. Huskeregel

Multimeter = **U, I, R** — sjekk modus.

---

### Spørsmål 63

**Spørsmål:** Spenningsprøver brukes til:

**Alternativer:**
- **A)** Verifisere spenningsløs tilstand
- **B)** Måle isolasjon
- **C)** Skjøte kabel
- **D)** Male tavle

**Riktig svar:** A — Verifisere spenningsløs tilstand

**Leksjon:** `maleteknikk/maleinstrumenter`

#### 1. Hvorfor riktig svar er riktig

**Spenningsprøver** verifiserer **spenningsløs tilstand** — dedikert, to-polet, etter avspenning.

#### 2. Hvilken teori spørsmålet tester

Måleinstrumenter (multimeter, megger, spenningsprøver) — `THEORY_EXPANDED_PHASE1_BATCH2.md` § maleinstrumenter

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Måle isolasjon** — Isolasjon = megger.

#### 5. Hvorfor alternativ C er feil

**C) Skjøte kabel** — Skjøte kabel = montasje.

#### 6. Hvorfor alternativ D er feil

**D) Male tavle** — Male tavle = vedlikehold.

#### 7. Huskeregel

Spenningsløs? → **spenningsprøver**.

---

### Spørsmål 64

**Spørsmål:** Måleinstrumenter skal:

**Alternativer:**
- **A)** Være egnet for målepunkt (CAT) og kalibrert/kontrollert
- **B)** Aldri kontrolleres
- **C)** Deles uten merking
- **D)** Brukes i ohms-modus på live kurs

**Riktig svar:** A — Være egnet for målepunkt (CAT) og kalibrert/kontrollert

**Leksjon:** `maleteknikk/maleinstrumenter`

#### 1. Hvorfor riktig svar er riktig

Instrumenter skal ha riktig **CAT-kategori** for målepunkt og være **kalibrert/kontrollert**.

#### 2. Hvilken teori spørsmålet tester

Måleinstrumenter (multimeter, megger, spenningsprøver) — `THEORY_EXPANDED_PHASE1_BATCH2.md` § maleinstrumenter

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Aldri kontrolleres** — Aldri kontrollere = brudd på målerutine.

#### 5. Hvorfor alternativ C er feil

**C) Deles uten merking** — Deling uten merking = sporbarhetsproblem.

#### 6. Hvorfor alternativ D er feil

**D) Brukes i ohms-modus på live kurs** — Ohms-modus på live = **farlig**.

#### 7. Huskeregel

**CAT + kalibrering** — aldri ohms på live.

---

### Spørsmål 65

**Spørsmål:** Spenning måles:

**Alternativer:**
- **A)** Parallelt med kretsen
- **B)** Serielt i kretsen
- **C)** Kun med megger på live
- **D)** Kun med hammer

**Riktig svar:** A — Parallelt med kretsen

**Leksjon:** `maleteknikk/male-spenning-strom`

#### 1. Hvorfor riktig svar er riktig

Spenning måles **parallelt** med lasten (samme punkter) — høy impedans, belaster ikke kretsen.

#### 2. Hvilken teori spørsmålet tester

Måling av spenning (parallelt) og strøm (serie/tang) — leksjon male-spenning-strom

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Serielt i kretsen** — Serielt = **strømmåling** (eller kortslutning ved spenning).

#### 5. Hvorfor alternativ C er feil

**C) Kun med megger på live** — Megger på live = feil.

#### 6. Hvorfor alternativ D er feil

**D) Kun med hammer** — Hammer = irrelevant.

#### 7. Huskeregel

**Spenning parallelt**, **strøm serie/tang**.

---

### Spørsmål 66

**Spørsmål:** Strøm måles best med strømtang ved:

**Alternativer:**
- **A)** Én leder om gangen
- **B)** Hele kabelen med begge ledere
- **C)** Kun PE
- **D)** Kun jordspyd uten leder

**Riktig svar:** A — Én leder om gangen

**Leksjon:** `maleteknikk/male-spenning-strom`

#### 1. Hvorfor riktig svar er riktig

Strømtang klemmer **én leder** — begge lederne gir motstrøm og feil avlesning (~0 A).

#### 2. Hvilken teori spørsmålet tester

Måling av spenning (parallelt) og strøm (serie/tang) — leksjon male-spenning-strom

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Hele kabelen med begge ledere** — Hele kabelen = felles magnetfelt kanselleres.

#### 5. Hvorfor alternativ C er feil

**C) Kun PE** — Kun PE gir ikke laststrøm.

#### 6. Hvorfor alternativ D er feil

**D) Kun jordspyd uten leder** — Jordspyd uten leder = feil metode.

#### 7. Huskeregel

Tang = **én leder om gangen**.

---

### Spørsmål 67

**Spørsmål:** Feil modus på multimeter ved spenning kan:

**Alternativer:**
- **A)** Gi farlig feil eller kortslutning
- **B)** Alltid være ufarlig
- **C)** Gi bedre resultat
- **D)** Ikke ha betydning

**Riktig svar:** A — Gi farlig feil eller kortslutning

**Leksjon:** `maleteknikk/male-spenning-strom`

#### 1. Hvorfor riktig svar er riktig

Feil modus (f.eks. ampere på spenning) kan **kortslutte** gjennom meter og gi **farlig feil**.

#### 2. Hvilken teori spørsmålet tester

Måling av spenning (parallelt) og strøm (serie/tang) — leksjon male-spenning-strom

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Alltid være ufarlig** — Alltid ufarlig = falsk — alvorlige ulykker dokumentert.

#### 5. Hvorfor alternativ C er feil

**C) Gi bedre resultat** — Feil modus gir ikke bedre resultat.

#### 6. Hvorfor alternativ D er feil

**D) Ikke ha betydning** — Modus har **alltid** betydning.

#### 7. Huskeregel

**Bekreft modus og område** før måling.

---

### Spørsmål 68

**Spørsmål:** 0 V målt kan bety:

**Alternativer:**
- **A)** Spenningsløst eller åpen krets — må tolkes i sammenheng
- **B)** Alltid trygt å berøre
- **C)** Alltid kortslutning
- **D)** Alltid jordfeil

**Riktig svar:** A — Spenningsløst eller åpen krets — må tolkes i sammenheng

**Leksjon:** `maleteknikk/male-spenning-strom`

#### 1. Hvorfor riktig svar er riktig

**0 V** kan bety spenningsløst **eller** åpen krets/feil målepunkt — må tolkes med kontekst og flere målinger.

#### 2. Hvilken teori spørsmålet tester

Måling av spenning (parallelt) og strøm (serie/tang) — leksjon male-spenning-strom

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Alltid trygt å berøre** — 0 V ≠ automatisk trygt — verifiser med prosedyre.

#### 5. Hvorfor alternativ C er feil

**C) Alltid kortslutning** — 0 V er ikke kortslutning (da ville strøm flyte).

#### 6. Hvorfor alternativ D er feil

**D) Alltid jordfeil** — 0 V er ikke jordfeil-indikator alene.

#### 7. Huskeregel

**0 V = tolke kontekst** — ikke anta trygt.

---

### Spørsmål 69

**Spørsmål:** Isolasjonsmotstand måles typisk i:

**Alternativer:**
- **A)** MΩ (megohm)
- **B)** kW
- **C)** km
- **D)** Hz

**Riktig svar:** A — MΩ (megohm)

**Leksjon:** `maleteknikk/isolasjonsmotstand`

#### 1. Hvorfor riktig svar er riktig

Isolasjonsmotstand oppgis i **MΩ (megohm)** — høy verdi = god isolasjon.

#### 2. Hvilken teori spørsmålet tester

Isolasjonsmotstand i MΩ — `THEORY_EXPANDED_PHASE1_BATCH2.md` § isolasjonsmotstand

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) kW** — kW = effekt.

#### 5. Hvorfor alternativ C er feil

**C) km** — km = lengde.

#### 6. Hvorfor alternativ D er feil

**D) Hz** — Hz = frekvens.

#### 7. Huskeregel

Isolasjon = **MΩ** (høy = god).

---

### Spørsmål 70

**Spørsmål:** Isolasjonsmåling utføres på:

**Alternativer:**
- **A)** Avspent kurs uten tilkoblet elektronikk
- **B)** Live anlegg med alt tilkoblet
- **C)** Kun under regn
- **D)** Kun med spenning på

**Riktig svar:** A — Avspent kurs uten tilkoblet elektronikk

**Leksjon:** `maleteknikk/isolasjonsmotstand`

#### 1. Hvorfor riktig svar er riktig

Isolasjonsmåling på **avspent kurs** — koble fra elektronikk som kan skades av testspenning.

#### 2. Hvilken teori spørsmålet tester

Isolasjonsmotstand i MΩ — `THEORY_EXPANDED_PHASE1_BATCH2.md` § isolasjonsmotstand

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Live anlegg med alt tilkoblet** — Live med alt tilkoblet = **farlig** og kan ødelegge utstyr.

#### 5. Hvorfor alternativ C er feil

**C) Kun under regn** — Regn = dårlig arbeidsforhold, ikke krav.

#### 6. Hvorfor alternativ D er feil

**D) Kun med spenning på** — Med spenning på = feil metode.

#### 7. Huskeregel

Megger = **avspent + frakoblet elektronikk**.

---

### Spørsmål 71

**Spørsmål:** Lav isolasjonsmotstand indikerer:

**Alternativer:**
- **A)** Mulig feil i isolasjon — fare for jordfeil
- **B)** Perfekt anlegg alltid
- **C)** Kun kosmetisk feil
- **D)** Ingen betydning

**Riktig svar:** A — Mulig feil i isolasjon — fare for jordfeil

**Leksjon:** `maleteknikk/isolasjonsmotstand`

#### 1. Hvorfor riktig svar er riktig

Lav MΩ = **sviktende isolasjon** → risiko for jordfeil, varmgang, brann — feilsøk før idrift.

#### 2. Hvilken teori spørsmålet tester

Isolasjonsmotstand i MΩ — `THEORY_EXPANDED_PHASE1_BATCH2.md` § isolasjonsmotstand

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Perfekt anlegg alltid** — Lav isolasjon er **aldrig** «perfekt anlegg».

#### 5. Hvorfor alternativ C er feil

**C) Kun kosmetisk feil** — Ikke kosmetisk — **sikkerhetsfare**.

#### 6. Hvorfor alternativ D er feil

**D) Ingen betydning** — Har stor betydning — kan utløse RCD/brann.

#### 7. Huskeregel

Lav MΩ → **feilsøk før drift**.

---

### Spørsmål 72

**Spørsmål:** Resultat av isolasjonsmåling skal:

**Alternativer:**
- **A)** Dokumenteres
- **B)** Glemmes
- **C)** Aldri noteres
- **D)** Kun sies muntlig uten logg

**Riktig svar:** A — Dokumenteres

**Leksjon:** `maleteknikk/isolasjonsmotstand`

#### 1. Hvorfor riktig svar er riktig

Isolasjonsresultat skal **dokumenteres** — del av verifikasjon (K14/K20) og samsvar.

#### 2. Hvilken teori spørsmålet tester

Isolasjonsmotstand i MΩ — `THEORY_EXPANDED_PHASE1_BATCH2.md` § isolasjonsmotstand

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Glemmes** — Glemme = dårlig kvalitetssikring.

#### 5. Hvorfor alternativ C er feil

**C) Aldri noteres** — Alltid noteres ved formell verifikasjon.

#### 6. Hvorfor alternativ D er feil

**D) Kun sies muntlig uten logg** — Muntlig uten logg = ikke etterprøvbart.

#### 7. Huskeregel

Måleresultat = **skriv det ned**.

---

### Spørsmål 73

**Spørsmål:** Formålet med jordingsmåling er å verifisere:

**Alternativer:**
- **A)** At feilstrøm har vei til jord slik at vern utløser
- **B)** Kun spenning på fase
- **C)** Kun effektforbruk
- **D)** Kun belysningsnivå

**Riktig svar:** A — At feilstrøm har vei til jord slik at vern utløser

**Leksjon:** `maleteknikk/jordingsmotstand`

#### 1. Hvorfor riktig svar er riktig

Jordingsmåling/loop verifiserer at **feilstrøm har vei til jord** slik at vern utløser tilstrekkelig raskt.

#### 2. Hvilken teori spørsmålet tester

Jordingsmotstand og loop impedance — leksjon jordingsmotstand, K05/K14

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun spenning på fase** — Fasespenning alene = annen måling.

#### 5. Hvorfor alternativ C er feil

**C) Kun effektforbruk** — Effekt = lastberegning.

#### 6. Hvorfor alternativ D er feil

**D) Kun belysningsnivå** — Belysningsnivå = lux.

#### 7. Huskeregel

God jord = **vern kan utløse ved feil**.

---

### Spørsmål 74

**Spørsmål:** PE-leder er:

**Alternativer:**
- **A)** Beskyttelsesjord
- **B)** Faseleder
- **C)** Nøytralleder som bærer arbeidstrøm
- **D)** Signalleder for styring

**Riktig svar:** A — Beskyttelsesjord

**Leksjon:** `maleteknikk/jordingsmotstand`

#### 1. Hvorfor riktig svar er riktig

**PE** = Protective Earth = **beskyttelsesjord** — fører feilstrøm, skal ikke bære arbeidsstrøm.

#### 2. Hvilken teori spørsmålet tester

Jordingsmotstand og loop impedance — leksjon jordingsmotstand, K05/K14

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Faseleder** — Faseleder = L.

#### 5. Hvorfor alternativ C er feil

**C) Nøytralleder som bærer arbeidstrøm** — N bærer arbeidsstrøm — PE gjør ikke det.

#### 6. Hvorfor alternativ D er feil

**D) Signalleder for styring** — Signalleder = styring/kommunikasjon.

#### 7. Huskeregel

**PE = beskyttelsesjord** — aldri arbeidsstrøm.

---

### Spørsmål 75

**Spørsmål:** Jordingsmåling er del av:

**Alternativer:**
- **A)** Verifikasjon ved ferdigstillelse/feilsøking
- **B)** Kun visuell kontroll av kabel farge
- **C)** Kun prosjekteringsfase uten feltmåling
- **D)** Kun intern revisjon uten teknisk måling

**Riktig svar:** A — Verifikasjon ved ferdigstillelse/feilsøking

**Leksjon:** `maleteknikk/jordingsmotstand`

#### 1. Hvorfor riktig svar er riktig

Jordingsmåling er del av **verifikasjon** ved ferdigstillelse og **feilsøking** — ikke bare teori.

#### 2. Hvilken teori spørsmålet tester

Jordingsmotstand og loop impedance — leksjon jordingsmotstand, K05/K14

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun visuell kontroll av kabel farge** — Kun farge = visuell kontroll, ikke erstatning.

#### 5. Hvorfor alternativ C er feil

**C) Kun prosjekteringsfase uten feltmåling** — Feltmåling kreves — ikke kun prosjektering.

#### 6. Hvorfor alternativ D er feil

**D) Kun intern revisjon uten teknisk måling** — Teknisk måling, ikke bare revisjon på papir.

#### 7. Huskeregel

Ferdig anlegg → **mål jord/loop**.

---

### Spørsmål 76

**Spørsmål:** Dårlig jordforbindelse kan gi:

**Alternativer:**
- **A)** At feilbeskyttelse ikke fungerer tilstrekkelig raskt
- **B)** Lavere regning alltid
- **C)** Bedre isolasjon
- **D)** Ingen konsekvens

**Riktig svar:** A — At feilbeskyttelse ikke fungerer tilstrekkelig raskt

**Leksjon:** `maleteknikk/jordingsmotstand`

#### 1. Hvorfor riktig svar er riktig

Dårlig jordforbindelse → **høy impedans** → for lite feilstrøm → vern utløser **ikke raskt nok** (farlig spenning på kapsling).

#### 2. Hvilken teori spørsmålet tester

Jordingsmotstand og loop impedance — leksjon jordingsmotstand, K05/K14

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Lavere regning alltid** — Lavere regning = irrelevant.

#### 5. Hvorfor alternativ C er feil

**C) Bedre isolasjon** — Isolasjon forbedres ikke av dårlig jord.

#### 6. Hvorfor alternativ D er feil

**D) Ingen konsekvens** — Alvorlig konsekvens — livsfare.

#### 7. Huskeregel

Dårlig PE = **feilbeskyttelse svikter**.

---

### Spørsmål 77

**Spørsmål:** Før berøring av anlegg etter avspenning skal du:

**Alternativer:**
- **A)** Verifisere spenningsløst med spenningsprøver
- **B)** Anta spenningsløst
- **C)** Kun se på bryter
- **D)** Spørre kollega uten måling

**Riktig svar:** A — Verifisere spenningsløst med spenningsprøver

**Leksjon:** `maleteknikk/sikker-maling`

#### 1. Hvorfor riktig svar er riktig

Etter avspenning: **verifiser spenningsløst med spenningsprøver** før berøring — obligatorisk steg.

#### 2. Hvilken teori spørsmålet tester

Sikker måleteknikk, LOTO, spenningsprøver — leksjon sikker-maling

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Anta spenningsløst** — Anta = livsfarlig.

#### 5. Hvorfor alternativ C er feil

**C) Kun se på bryter** — Se på bryter = utilstrekkelig.

#### 6. Hvorfor alternativ D er feil

**D) Spørre kollega uten måling** — Kollega uten måling = ikke verifikasjon.

#### 7. Huskeregel

**Mål — ikke anta** spenningsløs.

---

### Spørsmål 78

**Spørsmål:** Sikker målerutine inkluderer:

**Alternativer:**
- **A)** Planlegge, avspenne, verifisere, måle, dokumentere
- **B)** Kun måle live
- **C)** Kun dokumentere uten måling
- **D)** Hoppe over verifikasjon

**Riktig svar:** A — Planlegge, avspenne, verifisere, måle, dokumentere

**Leksjon:** `maleteknikk/sikker-maling`

#### 1. Hvorfor riktig svar er riktig

Sikker rutine: **planlegg → avspenn → verifiser → mål → dokumenter**.

#### 2. Hvilken teori spørsmålet tester

Sikker måleteknikk, LOTO, spenningsprøver — leksjon sikker-maling

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun måle live** — Kun live = unntak, ikke rutine.

#### 5. Hvorfor alternativ C er feil

**C) Kun dokumentere uten måling** — Dokument uten måling = verdiløst.

#### 6. Hvorfor alternativ D er feil

**D) Hoppe over verifikasjon** — Hoppe over verifikasjon = brudd på FSE.

#### 7. Huskeregel

**Plan → avspenn → verifiser → mål → dokumenter**.

---

### Spørsmål 79

**Spørsmål:** Ohm-modus på multimeter på live kurs er:

**Alternativer:**
- **A)** Farlig og feil
- **B)** Anbefalt alltid
- **C)** Påkrevd
- **D)** Ufarlig alltid

**Riktig svar:** A — Farlig og feil

**Leksjon:** `maleteknikk/sikker-maling`

#### 1. Hvorfor riktig svar er riktig

Ohm-modus på live kurs = **farlig** — lav impedans i meter kan gi høy strøm/kortslutning.

#### 2. Hvilken teori spørsmålet tester

Sikker måleteknikk, LOTO, spenningsprøver — leksjon sikker-maling

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Anbefalt alltid** — Aldri anbefalt på live.

#### 5. Hvorfor alternativ C er feil

**C) Påkrevd** — Ikke påkrevd — forbudt.

#### 6. Hvorfor alternativ D er feil

**D) Ufarlig alltid** — Kan være dødelig — ikke ufarlig.

#### 7. Huskeregel

**Aldri ohms-modus på spenningssatt anlegg**.

---

### Spørsmål 80

**Spørsmål:** LOTO står for:

**Alternativer:**
- **A)** Lock-out tag-out (lås og merk)
- **B)** Low ohm test only
- **C)** Light on terminal open
- **D)** Long operation time out

**Riktig svar:** A — Lock-out tag-out (lås og merk)

**Leksjon:** `maleteknikk/sikker-maling`

#### 1. Hvorfor riktig svar er riktig

**LOTO** = Lock-Out Tag-Out — **lås og merk** strømforsyning slik at den ikke kan kobles inn under arbeid.

#### 2. Hvilken teori spørsmålet tester

Sikker måleteknikk, LOTO, spenningsprøver — leksjon sikker-maling

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Low ohm test only** — Low ohm test only = fabrikkert.

#### 5. Hvorfor alternativ C er feil

**C) Light on terminal open** — Light on terminal open = fabrikkert.

#### 6. Hvorfor alternativ D er feil

**D) Long operation time out** — Long operation time out = fabrikkert.

#### 7. Huskeregel

**LOTO = lås + merkelapp** på bryter.

---

### Spørsmål 81

**Spørsmål:** Hovedbryterens hovedfunksjon er å:

**Alternativer:**
- **A)** Kunne frakoble hele fordelingen
- **B)** Kun måle spenning
- **C)** Kun merke kurser
- **D)** Kun jorde anlegget alene

**Riktig svar:** A — Kunne frakoble hele fordelingen

**Leksjon:** `installasjon/fordelingstavle`

#### 1. Hvorfor riktig svar er riktig

**Hovedbryter** kan **frakoble hele fordelingen** — sentral av/på for tavle ved arbeid eller brann.

#### 2. Hvilken teori spørsmålet tester

Fordelingstavle og vern — leksjon fordelingstavle, K05

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun måle spenning** — Måle spenning = måler, ikke hovedfunksjon.

#### 5. Hvorfor alternativ C er feil

**C) Kun merke kurser** — Merke kurser = kursfortegnelse.

#### 6. Hvorfor alternativ D er feil

**D) Kun jorde anlegget alene** — Jorde anlegget = jordspyd/PE — ikke hovedbryter alene.

#### 7. Huskeregel

Hovedbryter = **hele tavle av/på**.

---

### Spørsmål 82

**Spørsmål:** Gruppevern beskytter:

**Alternativer:**
- **A)** Enkeltkurs
- **B)** Hele inntaket uten unntak
- **C)** Kun overspenningsvern for hele bygget
- **D)** Kun jordspydet utenfor tavle

**Riktig svar:** A — Enkeltkurs

**Leksjon:** `installasjon/fordelingstavle`

#### 1. Hvorfor riktig svar er riktig

**Gruppevern (MCB)** beskytter **enkeltkurs** — ved feil slås én kurs ut, ikke nødvendigvis hele tavle.

#### 2. Hvilken teori spørsmålet tester

Fordelingstavle og vern — leksjon fordelingstavle, K05

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Hele inntaket uten unntak** — Hele inntak = **hovedvern**.

#### 5. Hvorfor alternativ C er feil

**C) Kun overspenningsvern for hele bygget** — OV for hele bygget = overspenningsvern, ikke gruppevern.

#### 6. Hvorfor alternativ D er feil

**D) Kun jordspydet utenfor tavle** — Jordspyd = jordelektrode, ikke kursvern.

#### 7. Huskeregel

Gruppevern = **én kurs**.

---

### Spørsmål 83

**Spørsmål:** Overspenningsvern (OV) beskytter mot:

**Alternativer:**
- **A)** Transienter/overspenning
- **B)** Kun overlast langsomt
- **C)** Kun jordfeil
- **D)** Kun mørke

**Riktig svar:** A — Transienter/overspenning

**Leksjon:** `installasjon/fordelingstavle`

#### 1. Hvorfor riktig svar er riktig

**Overspenningsvern (OV)** beskytter mot **transienter/overspenning** (lyn, bryteroperasjoner) — ikke overlast.

#### 2. Hvilken teori spørsmålet tester

Fordelingstavle og vern — leksjon fordelingstavle, K05

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun overlast langsomt** — Overlast langsomt = **automat/termisk**.

#### 5. Hvorfor alternativ C er feil

**C) Kun jordfeil** — Jordfeil = **RCD**.

#### 6. Hvorfor alternativ D er feil

**D) Kun mørke** — Mørke = irrelevant.

#### 7. Huskeregel

OV = **overspenning**. Automat = **overstrøm**.

---

### Spørsmål 84

**Spørsmål:** Kursfortegnelse i tavle skal:

**Alternativer:**
- **A)** Være tydelig og oppdatert
- **B)** Manglers alltid
- **C)** Kun være muntlig
- **D)** Skjules

**Riktig svar:** A — Være tydelig og oppdatert

**Leksjon:** `installasjon/fordelingstavle`

#### 1. Hvorfor riktig svar er riktig

**Kursfortegnelse** skal være **tydelig og oppdatert** — NEK 400/FEL krav til merking og sikker drift.

#### 2. Hvilken teori spørsmålet tester

Fordelingstavle og vern — leksjon fordelingstavle, K05

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Manglers alltid** — Manglers = brudd — farlig ved feilsøking/brann.

#### 5. Hvorfor alternativ C er feil

**C) Kun være muntlig** — Kun muntlig = utilstrekkelig.

#### 6. Hvorfor alternativ D er feil

**D) Skjules** — Skjules = motsatt av krav.

#### 7. Huskeregel

Tavle = **oppdatert kursliste**.

---

### Spørsmål 85

**Spørsmål:** Typisk rekkefølge fra nett er:

**Alternativer:**
- **A)** Inntak → måler → hovedvern → kurser
- **B)** Kurs → inntak → sol
- **C)** Kun kurs uten inntak
- **D)** PE → L direkte

**Riktig svar:** A — Inntak → måler → hovedvern → kurser

**Leksjon:** `installasjon/inntak-kurser`

#### 1. Hvorfor riktig svar er riktig

Fra nett: **inntak → måler → hovedvern → kurser** — standard fordelingskjede i bolig.

#### 2. Hvilken teori spørsmålet tester

Inntak, kurser, Ib — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § inntak-kurser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kurs → inntak → sol** — Kurs før inntak = fysisk umulig.

#### 5. Hvorfor alternativ C er feil

**C) Kun kurs uten inntak** — Inntak alltid først fra nett.

#### 6. Hvorfor alternativ D er feil

**D) PE → L direkte** — PE til L direkte = kortslutning.

#### 7. Huskeregel

**Nett → inntak → måler → hoved → kurser**.

---

### Spørsmål 86

**Spørsmål:** Komfyr har typisk:

**Alternativer:**
- **A)** Egen kurs med høyere vern/dimensjon
- **B)** Delt kurs med 10 lamper
- **C)** Ingen vern
- **D)** Kun 6 A vern alltid

**Riktig svar:** A — Egen kurs med høyere vern/dimensjon

**Leksjon:** `installasjon/inntak-kurser`

#### 1. Hvorfor riktig svar er riktig

Komfyr har **egen kurs** med høyere In (typisk 16–20 A) og større kabel — 7–8 kW last.

#### 2. Hvilken teori spørsmålet tester

Inntak, kurser, Ib — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § inntak-kurser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Delt kurs med 10 lamper** — Delt med 10 lamper = overbelastning og dårlig praksis.

#### 5. Hvorfor alternativ C er feil

**C) Ingen vern** — Alle kurser har vern — komfyr inkludert.

#### 6. Hvorfor alternativ D er feil

**D) Kun 6 A vern alltid** — 6 A = for lite (max ~1380 W).

#### 7. Huskeregel

Stor last (komfyr) = **egen kurs**.

---

### Spørsmål 87

**Spørsmål:** Belastningsstrøm Ib brukes til:

**Alternativer:**
- **A)** Dimensjonere vern og kabel
- **B)** Bestemme farge på kabelisolasjon
- **C)** Beregne målerens visuelle plassering
- **D)** Fastsette antall stikk uten belastning

**Riktig svar:** A — Dimensjonere vern og kabel

**Leksjon:** `installasjon/inntak-kurser`

#### 1. Hvorfor riktig svar er riktig

**Ib** (belastningsstrøm) brukes til å **dimensjonere vern og kabel** — fra P/U og samtidighetsfaktor.

#### 2. Hvilken teori spørsmålet tester

Inntak, kurser, Ib — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § inntak-kurser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Bestemme farge på kabelisolasjon** — Kabelisolasjonsfarge = standard NEK, ikke beregnet fra Ib.

#### 5. Hvorfor alternativ C er feil

**C) Beregne målerens visuelle plassering** — Målerplassering = installasjonsvalg.

#### 6. Hvorfor alternativ D er feil

**D) Fastsette antall stikk uten belastning** — Antall stikk krever Ib-beregning — ikke «uten belastning».

#### 7. Huskeregel

**Ib → velg In og kabel (Iz)**.

---

### Spørsmål 88

**Spørsmål:** TN-C-S innebærer at PEN splittes til N og PE i:

**Alternativer:**
- **A)** Fordelingstavle
- **B)** Hver stikkontakt
- **C)** Kun solcelle
- **D)** Aldri

**Riktig svar:** A — Fordelingstavle

**Leksjon:** `installasjon/inntak-kurser`

#### 1. Hvorfor riktig svar er riktig

**TN-C-S**: PEN (kombinert N+PE) **splittes til N og PE i fordelingstavle** — typisk norsk bolig.

#### 2. Hvilken teori spørsmålet tester

Inntak, kurser, Ib — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § inntak-kurser

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Hver stikkontakt** — Splitt i hver stikk = TN-S etter tavle, ikke der PEN kommer inn.

#### 5. Hvorfor alternativ C er feil

**C) Kun solcelle** — Solcelle = irrelevant.

#### 6. Hvorfor alternativ D er feil

**D) Aldri** — Splitt skjer alltid i praksis ved tavle.

#### 7. Huskeregel

TN-C-S: **PEN → N + PE i tavle**.

---

### Spørsmål 89

**Spørsmål:** Formål med jording (PE) er:

**Alternativer:**
- **A)** Feilstrømvei og beskyttelse mot farlig spenning på kapsling
- **B)** Øke spenningen i nøytralleder
- **C)** Erstatte jordfeilvern fullt ut
- **D)** Redusere kabeldimensjon uten beregning

**Riktig svar:** A — Feilstrømvei og beskyttelse mot farlig spenning på kapsling

**Leksjon:** `installasjon/jording-potential`

#### 1. Hvorfor riktig svar er riktig

**PE** gir **feilstrømvei** til jord slik vern utløser, og **utjevner potensial** på kapslinger.

#### 2. Hvilken teori spørsmålet tester

Jording og potentialutjevning — se `THEORY_EXPANDED_PHASE1.md` § jording-potential

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Øke spenningen i nøytralleder** — PE skal **ikke** øke spenning i N.

#### 5. Hvorfor alternativ C er feil

**C) Erstatte jordfeilvern fullt ut** — PE **supplerer** RCD — erstatter ikke.

#### 6. Hvorfor alternativ D er feil

**D) Redusere kabeldimensjon uten beregning** — Kabeldimensjon følger Ib/Iz — PE reduserer den ikke.

#### 7. Huskeregel

PE = **feilstrøm + utjevning**.

---

### Spørsmål 90

**Spørsmål:** Potentialutjevning kobler:

**Alternativer:**
- **A)** Ledende deler for å unngå potensialforskjell
- **B)** Kun fase og fase
- **C)** Kun N og L
- **D)** Ingenting

**Riktig svar:** A — Ledende deler for å unngå potensialforskjell

**Leksjon:** `installasjon/jording-potential`

#### 1. Hvorfor riktig svar er riktig

**Potentialutjevning** kobler **ledende deler** (rør, kummer, armatur) for **lik potensial** — unngår farlig spenning ved feil.

#### 2. Hvilken teori spørsmålet tester

Jording og potentialutjevning — se `THEORY_EXPANDED_PHASE1.md` § jording-potential

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun fase og fase** — Kun fase-fase = spenningsforsyning, ikke utjevning.

#### 5. Hvorfor alternativ C er feil

**C) Kun N og L** — N og L = arbeidskrets.

#### 6. Hvorfor alternativ D er feil

**D) Ingenting** — Utjevning kobler definitivt noe.

#### 7. Huskeregel

Utjevning = **samme potensial på alt ledende**.

---

### Spørsmål 91

**Spørsmål:** I TN-system kommer jord tilbake via:

**Alternativer:**
- **A)** PE/PEN til transformator
- **B)** Kun luft
- **C)** Kun isolasjon
- **D)** Kun batteri

**Riktig svar:** A — PE/PEN til transformator

**Leksjon:** `installasjon/jording-potential`

#### 1. Hvorfor riktig svar er riktig

I **TN-system** returnerer feilstrøm via **PE/PEN til jordet nøytralpunkt** i transformator — lukket feilsløyfe.

#### 2. Hvilken teori spørsmålet tester

Jording og potentialutjevning — se `THEORY_EXPANDED_PHASE1.md` § jording-potential

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun luft** — Luft er ikke returvei for feilstrøm.

#### 5. Hvorfor alternativ C er feil

**C) Kun isolasjon** — Isolasjon hindrer strøm — PE er nettopp lederen.

#### 6. Hvorfor alternativ D er feil

**D) Kun batteri** — Batteri er ikke nettets jordretur.

#### 7. Huskeregel

TN: feilstrøm → **PE/PEN → trafostasjon**.

---

### Spørsmål 92

**Spørsmål:** PE-leder skal:

**Alternativer:**
- **A)** Aldri brytes for å «fikse» jordfeil
- **B)** Alltid fjernes
- **C)** Byttes med N
- **D)** Kun brukes som fase

**Riktig svar:** A — Aldri brytes for å «fikse» jordfeil

**Leksjon:** `installasjon/jording-potential`

#### 1. Hvorfor riktig svar er riktig

**PE skal aldri brytes** for å «fikse» jordfeil — brudd gir livsfarlig spenning på kapsling og RCD-problemer.

#### 2. Hvilken teori spørsmålet tester

Jording og potentialutjevning — se `THEORY_EXPANDED_PHASE1.md` § jording-potential

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Alltid fjernes** — Fjerne PE = **forbudt** og farlig.

#### 5. Hvorfor alternativ C er feil

**C) Byttes med N** — PE erstatter **aldri** N.

#### 6. Hvorfor alternativ D er feil

**D) Kun brukes som fase** — PE er aldri fase.

#### 7. Huskeregel

**Aldri bryt PE** — feilsøk riktig.

---

### Spørsmål 93

**Spørsmål:** Kabeldimensjon velges blant annet etter:

**Alternativer:**
- **A)** Belastning og forlegning
- **B)** Kun farge
- **C)** Kun merke på verktøy
- **D)** Kun lengde uten strøm

**Riktig svar:** A — Belastning og forlegning

**Leksjon:** `installasjon/kabel-dimensjonering`

#### 1. Hvorfor riktig svar er riktig

Kabeldimensjon etter **belastning (Ib)** og **forlegning** (installasjonsmetode → **Iz** fra tabell).

#### 2. Hvilken teori spørsmålet tester

Kabeldimensjonering Iz ≥ In ≥ Ib — se `THEORY_EXPANDED_PHASE1.md` § kabel-dimensjonering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun farge** — Farge = standard, ikke dimensjonering.

#### 5. Hvorfor alternativ C er feil

**C) Kun merke på verktøy** — Verktøymerke = irrelevant.

#### 6. Hvorfor alternativ D er feil

**D) Kun lengde uten strøm** — Lengde alene uten strøm = ufullstendig.

#### 7. Huskeregel

**Ib + forlegning → Iz → velg mm²**.

---

### Spørsmål 94

**Spørsmål:** 3G2,5 betyr:

**Alternativer:**
- **A)** 3 ledere, 2,5 mm²
- **B)** 3 kW, 2,5 timer
- **C)** 3 V, 2,5 A
- **D)** 3 kurs, 2,5 m

**Riktig svar:** A — 3 ledere, 2,5 mm²

**Leksjon:** `installasjon/kabel-dimensjonering`

#### 1. Hvorfor riktig svar er riktig

**3G2,5** = **3 ledere**, **2,5 mm²** tverrsnitt (G = med jord/grønn-gul i eldre merking).

#### 2. Hvilken teori spørsmålet tester

Kabeldimensjonering Iz ≥ In ≥ Ib — se `THEORY_EXPANDED_PHASE1.md` § kabel-dimensjonering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 3 kW, 2,5 timer** — kW og timer = effekt og tid.

#### 5. Hvorfor alternativ C er feil

**C) 3 V, 2,5 A** — V og A = spenning og strøm.

#### 6. Hvorfor alternativ D er feil

**D) 3 kurs, 2,5 m** — 3 kurs = antall kurser, ikke kabelmerking.

#### 7. Huskeregel

**3G2,5** = 3 leder + **2,5 mm²**.

---

### Spørsmål 95

**Spørsmål:** Grunnregel for dimensjonering:

**Alternativer:**
- **A)** Iz ≥ In ≥ Ib (forenklet)
- **B)** Kabel alltid minst mulig
- **C)** Vern alltid størst mulig uten kontroll
- **D)** Ingen regler

**Riktig svar:** A — Iz ≥ In ≥ Ib (forenklet)

**Leksjon:** `installasjon/kabel-dimensjonering`

#### 1. Hvorfor riktig svar er riktig

Grunnregel: **Iz ≥ In ≥ Ib** — kabel tåler vern, vern tåler last.

#### 2. Hvilken teori spørsmålet tester

Kabeldimensjonering Iz ≥ In ≥ Ib — se `THEORY_EXPANDED_PHASE1.md` § kabel-dimensjonering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kabel alltid minst mulig** — Minst mulig kabel = brannfare.

#### 5. Hvorfor alternativ C er feil

**C) Vern alltid størst mulig uten kontroll** — Størst vern uten kontroll = kabel kan overopphetes.

#### 6. Hvorfor alternativ D er feil

**D) Ingen regler** — FEL/NEK har klare regler.

#### 7. Huskeregel

**Iz ≥ In ≥ Ib** — alltid.

---

### Spørsmål 96

**Spørsmål:** For liten kabel ved høy strøm gir:

**Alternativer:**
- **A)** Overoppheting og brannfare
- **B)** Lavere risiko
- **C)** Bedre isolasjon alltid
- **D)** Ingen effekt

**Riktig svar:** A — Overoppheting og brannfare

**Leksjon:** `installasjon/kabel-dimensjonering`

#### 1. Hvorfor riktig svar er riktig

For liten kabel ved høy strøm → **overoppheting** → isolasjonssvikt → **brannfare**.

#### 2. Hvilken teori spørsmålet tester

Kabeldimensjonering Iz ≥ In ≥ Ib — se `THEORY_EXPANDED_PHASE1.md` § kabel-dimensjonering

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Lavere risiko** — Høyere risiko, ikke lavere.

#### 5. Hvorfor alternativ C er feil

**C) Bedre isolasjon alltid** — Isolasjon **degraderes** ved varme.

#### 6. Hvorfor alternativ D er feil

**D) Ingen effekt** — Termisk effekt er reell og alvorlig.

#### 7. Huskeregel

Undersized kabel = **varme + brann**.

---

### Spørsmål 97

**Spørsmål:** Selektivitet betyr at:

**Alternativer:**
- **A)** Vern nærmest feilen løser ut først
- **B)** Hele anlegget alltid slås ut
- **C)** Ingen vern noensinne løser ut
- **D)** Kun hovedvern brukes

**Riktig svar:** A — Vern nærmest feilen løser ut først

**Leksjon:** `installasjon/vern-selektivitet`

#### 1. Hvorfor riktig svar er riktig

**Selektivitet** = vern **nærmest feilen** løser ut **først** — minimal påvirkning av resten.

#### 2. Hvilken teori spørsmålet tester

Selektivitet og vernhierarki — se `THEORY_EXPANDED_PHASE1.md` § vern-selektivitet

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Hele anlegget alltid slås ut** — Hele anlegget ut = **manglende** selektivitet.

#### 5. Hvorfor alternativ C er feil

**C) Ingen vern noensinne løser ut** — Ingen utløsning = vern gjør ikke jobben.

#### 6. Hvorfor alternativ D er feil

**D) Kun hovedvern brukes** — Kun hovedvern = ingen lokal beskyttelse.

#### 7. Huskeregel

Selektiv = **lokal utkobling først**.

---

### Spørsmål 98

**Spørsmål:** Typisk selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD gir ved jordfeil på kurs at:

**Alternativer:**
- **A)** 30 mA bør løse ut først
- **B)** 300 mA alltid slår ut alle kurser uten unntak
- **C)** Ingen av vernene skal løse ut
- **D)** Begge vernene permanent deaktiveres

**Riktig svar:** A — 30 mA bør løse ut først

**Leksjon:** `installasjon/vern-selektivitet`

#### 1. Hvorfor riktig svar er riktig

Ved jordfeil på kurs bak **30 mA gruppe-RCD** skal **30 mA løse ut før 300 mA hoved-RCD** — lokal utkobling.

#### 2. Hvilken teori spørsmålet tester

Selektivitet og vernhierarki — se `THEORY_EXPANDED_PHASE1.md` § vern-selektivitet

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) 300 mA alltid slår ut alle kurser uten unntak** — 300 mA først = dårlig selektivitet — mange kurser mister strøm.

#### 5. Hvorfor alternativ C er feil

**C) Ingen av vernene skal løse ut** — Minst ett vern **skal** utløse ved jordfeil.

#### 6. Hvorfor alternativ D er feil

**D) Begge vernene permanent deaktiveres** — Deaktivering = farlig og feil.

#### 7. Huskeregel

**30 mA før 300 mA** ved selektivt opplegg.

---

### Spørsmål 99

**Spørsmål:** Feil vernvalg kan gi:

**Alternativer:**
- **A)** Brann, utilsiktede utløsninger eller dårlig beskyttelse
- **B)** Alltid lavere energiforbruk
- **C)** Automatisk bedre selektivitet
- **D)** Unngåelse av all termisk belastning

**Riktig svar:** A — Brann, utilsiktede utløsninger eller dårlig beskyttelse

**Leksjon:** `installasjon/vern-selektivitet`

#### 1. Hvorfor riktig svar er riktig

Feil vernvalg → **brann** (for stort vern), **utilsiktede utkoblinger** (for lite vern/feil kombinasjon), eller **dårlig beskyttelse**.

#### 2. Hvilken teori spørsmålet tester

Selektivitet og vernhierarki — se `THEORY_EXPANDED_PHASE1.md` § vern-selektivitet

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Alltid lavere energiforbruk** — Lavere energiforbruk = irrelevant.

#### 5. Hvorfor alternativ C er feil

**C) Automatisk bedre selektivitet** — Selektivitet kommer av **planlegging**, ikke automatisk.

#### 6. Hvorfor alternativ D er feil

**D) Unngåelse av all termisk belastning** — Termisk belastning **økes** ved feil vern.

#### 7. Huskeregel

Feil vern = **brann eller dårlig drift**.

---

### Spørsmål 100

**Spørsmål:** Hovedvern vs gruppevern — hovedvern:

**Alternativer:**
- **A)** Beskytter hele tavle/inntak
- **B)** Kun én lampe
- **C)** Kun PE
- **D)** Kun data

**Riktig svar:** A — Beskytter hele tavle/inntak

**Leksjon:** `installasjon/vern-selektivitet`

#### 1. Hvorfor riktig svar er riktig

**Hovedvern** beskytter **hele tavle/inntak** — øverst i hierarkiet før gruppevern.

#### 2. Hvilken teori spørsmålet tester

Selektivitet og vernhierarki — se `THEORY_EXPANDED_PHASE1.md` § vern-selektivitet

#### 3. Hvorfor alternativ A er feil

*(Dette er riktig svar — se punkt 1.)*

#### 4. Hvorfor alternativ B er feil

**B) Kun én lampe** — Én lampe = sikring/automat på **lyskurs**.

#### 5. Hvorfor alternativ C er feil

**C) Kun PE** — PE er jordleder, ikke overstrømsvern.

#### 6. Hvorfor alternativ D er feil

**D) Kun data** — Data = svakstrøm — annet vern.

#### 7. Huskeregel

Hovedvern = **hele tavle**. Gruppe = **én kurs**.

---
