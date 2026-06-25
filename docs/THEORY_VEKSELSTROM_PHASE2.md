# El-Teori — Vekselstrøm og effekt Phase 2

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Korreksjoner:** [THEORY_VEKSELSTROM_CORRECTIONS.md](./THEORY_VEKSELSTROM_CORRECTIONS.md) (v1.0.0 → v1.0.1)  
**Sprint:** Phase 2 — Vekselstrøm Theory Production  
**Modul:** `vekselstrom-effekt`  
**Kompetansemål:** **K05** (fagmessig utførelse — dimensjonering, belastning og riktig vurdering av strøm/effekt) · **K06** (delvis — energieffektiv drift, forbruk over tid og fornuftig lastvalg)  
**Kilde:** [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) (Ib, In, cos φ) · [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) (AC-måling) · NEK 400 · grunnleggende fysikk

**Modulavgrensning:** `vekselstrom-effekt` = **AC-grunnlag, effekt, energi, enfase/trefase og cos φ på ELE3030-nivå**. **Ikke** transformatorberegninger, **ikke** motorteori (star-delta, dreiemoment), **ikke** industrikompensering (kondensatorbanker, detaljert Q-beregning), **ikke** kompleks impedans / vektorregning. Dybde **vern/koordinering** ligger i `vern-selektivitet`; **inntak/hovedsikring** i `installasjon/inntak-kurser`; **målemetode** i `maaling-feilsoking`.

**Scope:** Kun teori. Ingen SQL. Ingen quiz. Ingen seed.

**Forutsetninger (Phase 1):** `grunnleggende-elektrisitet/elektriske-storrelser` · `grunnleggende-elektrisitet/ohms-lov` · `grunnleggende-elektrisitet/effekt-energi` · `installasjon/inntak-kurser` (intro) · `installasjon/kabel-dimensjonering` (intro)

**Verifikasjonskonvensjon:** Påstander merket `⚠️ [VERIFISER: …]` krever kontroll mot gjeldende NEK 400-utgave, nettleverandørpraksis og læreplan ELE3030 før publisering i app.

**Phase 2 vs. Phase 1:** P1 introduserte **U, I, R, P**, enhetene **W/kWh**, **230 V / 400 V**, **50 Hz**, og **P = U × I** for enkle laster. Denne modulen går **dypere** i **vekselstrøm i praksis, Ohms lov under AC, effekt/energi/virkningsgrad, enfase vs. trefase og cos φ** — **ikke** «hva er en volt» (P1), **ikke** generell Ohms lov uten AC-kontekst (P1), **ikke** full vern-tabell (vern-modul).

| # | Slug | Tittel |
|---|------|--------|
| L1 | `strom-spenning-effekt` | Strøm, spenning og effekt |
| L2 | `ohms-lov-praksis` | Ohms lov i praksis |
| L3 | `effekt-energi-virkningsgrad` | Effekt, energi og virkningsgrad |
| L4 | `enfase-trefase` | Enfase og trefase |
| L5 | `cos-fi-reaktiv-effekt` | Cos φ og reaktiv effekt |
| L6 | `eksamen-feil` | Typiske eksamensoppgaver og feil |

**Leksjonsplan v1.0.1 (canonical):** Tabellen over er **autoritativ** for Phase 2-sprinten (6 leksjoner). Erstatter utkastet i [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) P2-05 (slugs `ac-grunnlag`, `sinus-frekvens`, `ac-effekt` osv.). **Seed, quiz og mikroleksjoner skal følge slugene i denne tabellen** — ikke arkitektur-tabellen. Bevisst omstrukturering: L1 kombinerer AC-grunnlag + norske nettverdier; L2 eier **Ohm i felt**; L4 samler **enfase/trefase**; L5 samler **cos φ** uten industridybde.

---

## L1 — Strøm, spenning og effekt

**Modul:** `vekselstrom-effekt/strom-spenning-effekt`  
**Varighet:** 12 min  
**Regelverk:** Grunnleggende elektroteknikk · NEK EN 50160 (spenningskvalitet i nett) ⚠️ [VERIFISER: relevans og referanse for ELE3030-oppgaver]

---

### Hva må kandidaten kunne?

- Skille **vekselstrøm (AC)** og **likestrøm (DC)** med **norske felt-eksempler** (230 V nett vs. 12/24 V batteri/solcelle)
- Forklare **hva «230 V» betyr** for vekselstrøm — **effektivverdi (RMS)**, ikke toppverdi
- Kjenne **50 Hz** og **perioden 0,02 s** — relevans for varme og måling
- Beskrive **sinusformet** spenning/strøm på oversiktsnivå (retning skifter, kurven gjentar seg)
- Koble **U, I og P** i enkel **resistiv AC-last** (ovn, varmekabel, glødepære)
- Unngå Phase 1-nivå «230 V finnes» — fokus på **AC-forståelse i montasje og feilsøking**

---

### Faglig teori

> **Phase 1 intro (`elektriske-storrelser`):** Prefiks, enheter, 230/400 V og 50 Hz som **fakta**. **Phase 2 her:** **hvorfor** nettet er AC, **hva RMS betyr**, og **hvordan** det påvirker måling og effekt.

**AC vs. DC — montør-perspektiv:**

| | **Vekselstrøm (AC)** | **Likestrøm (DC)** |
|---|----------------------|---------------------|
| **Retning** | Skifter (sinus 50 Hz) | Konstant |
| **Typisk i felt** | **230 V stikk**, **400 V trefase**, nett | **12/24 V** bil/båt, **48 V** sol/batteri, USB, styre |
| **Måling** | Multimeter **AC-modus**, RMS | **DC-modus** |
| **P-beregning (enkel)** | P ≈ U × I for **resistiv** last | P = U × I |

**Norske standardverdier (TN, lavspenning):**

| Målepunkt | Typisk verdi | Merknad |
|-----------|:------------:|---------|
| **L–N** (enfase) | **230 V AC** | Stikk, de fleste kurser i bolig |
| **L–L** (mellom faser) | **400 V AC** | Trefase, komfyr, varmepumpe, mindre næring |
| **Frekvens** | **50 Hz** | Perioden **T = 1/f = 0,02 s** |

**Sinusbølge — det du trenger på ELE3030:**

- Spenning og strøm **varierer** mellom + og −
- **50 full syklusser per sekund** — i resistiv last merkes det som **kontinuerlig varme**, ikke som «puls» i normal belysning
- **230 V** på merkeplate og multimeter (AC) er **effektivverdi (RMS)** — verdien som gir **samme varmeeffekt** som en tilsvarende DC-spenning på en ren motstand
- **Toppverdi** Uₜₒₚ ≈ U_RMS × √2 ≈ 230 × 1,41 ≈ **325 V** — **ikke** det du regner med i P = U × I på eksamen

**Strøm, spenning og effekt — sammenheng (resistiv AC):**

For **ren motstand** (ovn, varmelement, gammel glødepære):

```
P = U × I        (W)
U = I × R
I = U / R
```

- **Høyere P** → **høyere I** → krever **større vern og kabel**
- Effekt er **øyeblikks** effekt (W) — **energi** (kWh) kommer i L3

**Integrasjon med andre moduler (referanse, ikke duplikat):**

| Spørsmål | I denne modulen | Utdypes i |
|----------|-----------------|-----------|
| «Hva viser multimeteret?» | RMS i **P/I-regning** | `maaling-feilsoking` |
| «Hvilken vern tåler kursen?» | I fra P og U | `vern-selektivitet` |
| «L–N vs. L–L?» | 230 vs. 400 | L4 |

> **Modulgrense mot `maaling-feilsoking` (L1):** Måling-modulen eier **målemodus, CAT, L–N/N–PE og sikker prosedyre**. Vekselstrøm eier **RMS i effekt- og strømberegning** (P, I, cos φ, √3). **Quiz-differensiering:** Vekselstrøm = regne **I** fra **P** med riktig **U** · Måling = velg modus / tolke målepunkt — ikke identiske stems.

---

### Hvorfor regelen finnes i praksis

Norsk **vekselstrømsnett** gjør det enkelt å **transformere** spenning, drive **motorer** og fordele energi over avstand — derfor møter montøren nesten alltid **AC** i installasjon, ikke DC. Forståelse av **RMS** og **50 Hz** hindrer at lærlingen blander **toppspensning** med **driftsspenning**, eller bruker **DC-formler** på **AC-måling**.

For **K05** må montøren vurdere om **effekt og strøm** er realistiske for vern og kabel — det starter med riktig **U** og **I**-forståelse.

---

### Praktisk eksempel

**Oppdrag:** Lærlingen skal sjekke om en **2 kW varmefolie** på bad kan kobles til **eksisterende B16-kurs** (230 V AC).

1. **Merkeplate:** 2000 W, 230 V AC, 50 Hz — **resistiv** last
2. **Beregnet strøm:** I = P / U = 2000 / 230 ≈ **8,7 A**
3. **Sammenlign med vern:** B16 → In = 16 A — **OK alene**, hvis ingen annen stor last på samme kurs
4. **Multimeter AC:** L–N ≈ **230 V** — bruk **AC-modus**, ikke DC
5. **Feil tenkning:** «325 V på merkeplate» (toppspensning) — **ikke** brukt i montør-beregning

**Læring:** Start med **230 V RMS** og **P = U × I** for ovn — cos φ kommer i L5 for motor/fluorescent.

---

### Regneeksempler

**Eksempel 1 — Strøm fra effekt (enfase, resistiv)**

Speilovn bad **2750 W**, **230 V AC**, cos φ = 1.

I = P / U = 2750 / 230 = **12,0 A**

→ **B16** dedikert kurs ⚠️ [VERIFISER: min In ≥ Ib og kabel Iz i oppgave]

---

**Eksempel 2 — Effekt fra måling**

Multimeter viser **U = 228 V AC**, **I = 12 A** (tang) på **varmtvannsbereder**.

P = U × I = 228 × 12 = **2736 W**

Sammenlign med merkeplate **3000 W** — noe lavere pga. **230 V nominelt** vs. målt 228 V (normal variasjon).

---

**Eksempel 3 — Periode og frekvens**

Frekvens **f = 50 Hz**.

T = 1 / f = 1 / 50 = **0,02 s** (20 ms)

En full sinusbølge tar **20 millisekunder**.

---

### Typiske feil på teoriprøven

- Tror **230 V** er **toppspensning** — det er **RMS**
- Bruker **P = U × I** med **400 V** på **enfase** stikk (skal være **230 V L–N**)
- Glemmer **AC vs. DC** — velger DC i distraktor når oppgaven er **stikkontakt**
- Blander **frekvens (Hz)** med **strøm (A)** eller **spenning (V)**
- Anta **konstant strøm** uten å koble til **effekt** og **vern**

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «12 V bilbatteri = samme som 230 V stikk» | **Ulik spenning og AC/DC** — helt ulike oppgaver |
| «230 × 1,41 = driftsspenning» | **√2 × RMS = topp** — ikke grunnlag for P = UI |
| «50 Hz = 50 A» | **Hz = frekvens**, ikke strøm |
| «AC har ingen retning» | AC **skifter retning** — RMS er praktisk måleverdi |
| «Effekt er alltid U × I» | For **cos φ < 1** gjelder **P = U × I × cos φ** (L5) |

---

### Huskeregler

- **Nett i Norge = AC, 50 Hz**
- **230 V stikk = L–N RMS** · **400 V = L–L** (trefase)
- **Resistiv varmelast:** P = U × I
- **Multimeter på AC** ved nett — **DC** ved batteri/styre
- **Høy P → høy I → sjekk vern**

---

### Hva kandidaten må kunne på teoriprøven

- Skille **AC og DC** i scenario (stikk vs. batteri)
- Bruke **230 V** og **50 Hz** som **norske standardverdier**
- Beregne **I** fra **P** og **U** for **ovn/varme** (cos φ = 1)
- Forklare **RMS** på enkleste nivå («det multimeteret viser»)
- Velge bort distraktorer med **feil spenningstype** eller **toppspensning**

---

### Oppsummering

L1 er **fundamentet**: norsk **AC-nett**, **RMS**, **50 Hz** og **P = U × I** for resistiv last. Neste leksjon tar **Ohms lov** inn i **måling og feilsøking** — ikke bare formel, men **hva tallene betyr i kabel og kontakt**.

---

## L2 — Ohms lov i praksis

**Modul:** `vekselstrom-effekt/ohms-lov-praksis`  
**Varighet:** 12 min  
**Regelverk:** Grunnleggende elektroteknikk · NEK 400 (overlast og kabel) ⚠️ [VERIFISER: henvisning ved oppvarming]

---

### Hva må kandidaten kunne?

- Bruke **U = I × R** og omforminger i **AC-kretser med resistiv last**
- Tolke **målt U og I** sammen — finne **R**, vurdere **P**
- Forklare **spenningsfall** — lavere U ved last gir lavere P (symptom: «ovn varmer dårlig»)
- Skille **lav R** (kortslutning, varm kabel) fra **høy R** (brudd, dårlig skrue)
- Koble Ohm til **vern utløsning** på oversikt (høy I ved lav R) — detaljer i vern-modul
- Unngå Phase 1-nivå «formel finnes» — fokus på **felt-tolkning**

---

### Faglig teori

> **Phase 1 intro (`ohms-lov`):** U = I × R med enkle regneoppgaver. **Phase 2 her:** **målt verdi i anlegg**, **spenningsfall** og **feilsøking**.

**Ohms lov — tre måter montøren bruker den:**

```
U = I × R
I = U / R
R = U / I
```

**Resistiv AC-last** (ovn, varme): Ohms lov gjelder med **RMS-verdier** av U og I.

**Spenningsfall — praktisk problem:**

Lang kurs eller **dårlig forbindelse** → **høyere R** i kabel/ledd → **U faller ved last**:

| Tilstand | U ulastet | U under last | Tolkning |
|----------|:---------:|:------------:|----------|
| Normal | ≈ 230 V | ≈ 225–230 V | OK |
| Spenningsfall | 230 V | **210 V eller lavere** | Kabel/forbindelse — sjekk dimensjon og klemmer |
| Brudd | 0 V | 0 V | Åpen krets |
| Løs nøytral | Varierende | Ustabilt | Se måling-modul (N–PE) |

**Relasjon til effekt:**

P = U × I = U² / R = I² × R

- **Lavere U** med **samme R** → **lavere I og P** — ovn «orker ikke»
- **Lavere R** (kortslutning) → **høy I** → vern **løser ut**

**Serie vs. parallell (kort repetisjon — dybde i P1 `serie-parallell`):**

| Kobling | R_total | I | U |
|---------|---------|---|---|
| **Serie** | R₁ + R₂ | Samme i hele kretsen | Deles |
| **Parallell** | Mindre enn minste R | Deles | Samme U over greiner |

I **230 V bolig** er stikk normalt **parallell** på samme kurs — **samme U**, **I deles** mellom laster.

**Modulgrense:** Full **kortslutningsstrøm Ik**, **Zs** og **utløsningstid** → `jording-potentialutjevning` og `vern-selektivitet`.

---

### Hvorfor regelen finnes i praksis

Ohms lov er **broen mellom måling og diagnose**. Montøren som bare leser «230 V» uten **last**, kan misforstå anlegget. **Spenningsfall** under last er et av de vanligste tegnene på **underdimensjonert kabel** eller **dårlig klemme** — ikke defekt ovn.

For **K05** er det faglig å **måle, regne og konkludere** — ikke gjette.

---

### Praktisk eksempel

**Oppdrag:** Garasje — **3000 W varmeovn** virker svak. Merkeplate **230 V, 3000 W**. **25 m kurs 3G1,5** fra tavle.

**Måling (AC, under drift):**

| Punkt | Verdi |
|-------|:-----:|
| U ved tavle (L–N) | **230 V** |
| U ved ovn (L–N) | **218 V** |
| I ved ovn | **12,4 A** |
| P beregnet | 218 × 12,4 ≈ **2703 W** |

**Merkeplate-R (fast referanse):** R = U_nom² / P = 230² / 3000 ≈ **17,6 Ω**

**Forventet** ved 230 V: I_nom = 3000 / 230 ≈ **13,0 A**, P_nom = **3000 W**

**Konklusjon:** Ovnen er sannsynligvis **OK** — **spenningsfall** i lang kurs (218 V vs. 230 V ved tavle). Regn med **R fra merkeplate**, ikke målt U/I under spenningsfall: I = 218 / 17,6 ≈ **12,4 A**, P ≈ **2703 W** (**ca. 10 % tap**). Sjekk **kabeldimensjon** og **klemmer** før ny ovn.

---

### Regneeksempler

**Eksempel 1 — Finn R fra merkeplate**

Varmeovn **230 V**, **2300 W**, cos φ = 1.

R = U² / P = 230² / 2300 = **23,0 Ω**

I = P / U = 2300 / 230 = **10 A** (kontroll: U / R = 230 / 23 = **10 A**)

---

**Eksempel 2 — Spenningsfall (fast R fra merkeplate)**

Samme ovn **2300 W** — **R = 23,0 Ω** (fra merkeplate, **uavhengig** av målt spenningsfall). Målt **U = 210 V** ved ovn.

I = U / R = 210 / 23 ≈ **9,1 A**

P = U × I = 210 × 9,1 ≈ **1910 W** — **ca. 17 % tap** i effekt vs. 2300 W nominelt

---

**Eksempel 3 — Kortslutning (illustrasjon)**

Teoretisk **R ≈ 0,1 Ω** ved feil, **U ≈ 230 V**:

I = 230 / 0,1 = **2300 A**

→ Vern **løser umiddelbart** — derfor **aldri** jobb uten avspenning og riktig vern ⚠️ [VERIFISER: Ik/Zs-beregning utenfor denne modulen]

---

### Typiske feil på teoriprøven

- Måler **spenning uten last** og konkluderer «anlegg OK»
- Glemmer at **R = U/I** krever **konsistente målepunkter**
- Tror **høy R alltid er bra** (isolasjon vs. **brudd**)
- Blander **Ω** (motstand) og **kW** (effekt)
- Bruker **DC Ohm** på **live AC** uten forståelse av RMS

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «0 V = alltid trygt» | **Indusert spenning**, feil jord — må **verifiseres avspent** |
| «230 V og 10 A gir alltid 2300 W» | **Spenningsfall** endrer P |
| «Dobbel strøm = dobbel R» | **I = U/R** — omvendt proporsjon |
| «Parallell = samme strøm» | **Parallell = samme U**, strøm **deles** |
| «Ohm gjelder ikke AC» | Gjelder for **resistiv** AC med **RMS** |

---

### Huskeregler

- **Mål under last** når du feilsøker «svak ytelse»
- **U = I × R** — finn den ukjente fra **to målte**
- **Lav U + normal ovn** → tenk **spenningsfall**, ikke ny ovn
- **Høy I + lav R** → **kortslutning** / feil — vern skal løse
- **Serie = samme I** · **Parallell = samme U**

---

### Hva kandidaten må kunne på teoriprøven

- Regne **R, I, U** når to størrelser er gitt (resistiv AC)
- Tolke **spenningsfall-scenario** (218 V ved ovn vs. 230 V ved tavle)
- Koble **lav R** til **høy I** og **vern**
- Skille **serie/parallell** i enkel stikk-kurs
- Avvise **DC-tolkning** på **230 V nett-oppgave**

---

### Oppsummering

Ohms lov i Phase 2 handler om **diagnose**: spenningsfall, kortslutning og **sammenheng med effekt**. L3 bygger videre med **energi over tid** og **virkningsgrad** — **kWh** og **K06**.

---

## L3 — Effekt, energi og virkningsgrad

**Modul:** `vekselstrom-effekt/effekt-energi-virkningsgrad`  
**Varighet:** 12 min  
**Regelverk:** Grunnleggende · energiregnskap (kWh) ⚠️ [VERIFISER: K06-henvisning i læreplan]

---

### Hva må kandidaten kunne?

- Skille **effekt (W/kW)** og **energi (Wh/kWh)** tydelig
- Beregne **E = P × t** og omregne **W ↔ kW**, **Wh ↔ kWh**
- Summere **belastning på kurs (Ib)**: resistiv **P/U** og **P/(U × cos φ)** for motor/ventilator
- Forklare **virkningsgrad η** (motor: **P_ut/P_in**) og **energieffektivitet (K06)** — **ikke** bland begrepene
- Koble **høy effekt over tid** til **kWh-kostnad** og **K06** (energibevisst valg)
- Unngå Phase 1-duplikat uten dybde — inkluder **η** og **AC-kontekst**

---

### Faglig teori

> **Phase 1 intro (`effekt-energi`):** P = U × I, kWh, sum på kurs. **Phase 2 her:** **virkningsgrad**, **energi som faglig valg** (K06), og **AC** i eksempler.

**Effekt vs. energi:**

| | **Effekt (P)** | **Energi (E)** |
|---|----------------|----------------|
| **Spørsmål** | Hvor **kraftig** nå? | Hvor **mye** over tid? |
| **Enhet** | W, kW | Wh, kWh |
| **Formel** | P = U × I (cos φ = 1) | **E = P × t** |
| **Analogi** | Hastighet (km/t) | Distanse (km) |

**Tre effektformler (resistiv):**

```
P = U × I
P = I² × R
P = U² / R
```

**Total belastning på kurs (Ib):**

1. **Resistiv last** (ovn, LED, PC): I = P / U (230 V, cos φ = 1)
2. **Motor/ventilator** (cos φ < 1): I = P / (U × cos φ)
3. **Summer strømbidrag** på samme kurs → sammenlign **Ib** med **In** (vern)

> **Modulgrense mot `nek-400-normer` (tabelloppslag):** NEK-modulen eier **Iz ≥ In ≥ Ib** med **tabell og kabeltype**. Vekselstrøm eier **cos φ og √3 i Ib/P-beregning**. **Quiz-differensiering:** NEK = velg **Iz**/kabel fra tabell · Vekselstrøm = regn **Ib** fra lastdata.

**Virkningsgrad η (motor) vs. energieffektivitet (K06):**

```
η = P_ut / P_in   (motor — mekanisk nyttig vs. elektrisk tilført)
```

| Type | Forklaring | Eksempel |
|------|------------|----------|
| **Motor η** | P_ut / P_in | P_in 400 W, η 80 % → **320 W** mekanisk |
| **Energieffektivitet (K06)** | Samme **lysbehov**, ulik **P** og **kWh** | **60 W glød** vs. **10 W LED** for «nok lys» i rommet |
| **Varmeovn** | Elektrisk P → varme ≈ 100 % nyttig som varme | 2000 W → 2000 W varme |

**K06-vinkel:** Lavere **P** for samme **funksjon** (lys, varme-tid) → lavere **kWh** — dette er **energieffektiv valg**, ikke motor-**η**. Montøren anbefaler **riktig effekt** og **fordeling** — ikke «størst mulig vern».

**Modulgrense:** **Tariff, nettleie og avtalestruktur** — kun **kWh-logikk**, ikke full økonomimodul.

---

### Hvorfor regelen finnes i praksis

**Vern og kabel** dimensjoneres for **strøm (Ib)**, som kommer fra **effekt**. **Energi (kWh)** avgjør **driftskostnad** og **miljøbelastning** — **K06** krever at kandidaten forstår **forbruk over tid**, ikke bare «den virker».

**Virkningsgrad (motor)** forklarer **tap i motor**. **Energieffektivitet (K06)** forklarer hvorfor **10 W LED** erstatter **60 W glød** — samme **lux**, lavere **kWh** — **uten** å kalle glød «5 % η».

---

### Praktisk eksempel

**Oppdrag:** Garasje **B16**. Tilkoblet:

| Last | P (W) | cos φ | I (A) |
|------|:-----:|:-----:|:-----:|
| Varmeovn | 2000 | 1,0 | 2000 / 230 = **8,7** |
| Avtrekksvifte | 400 | 0,85 | 400 / (230 × 0,85) = **2,0** |
| LED-armatur | 60 | 1,0 | 60 / 230 = **0,3** |

**Ib** ≈ 8,7 + 2,0 + 0,3 = **11,0 A** → **OK** mot B16 (margin)

**Energi varmeovn 5 h/dag, 30 dager:**

P = 2 kW → E = 2 × 5 × 30 = **300 kWh/mnd** (kun ovn)

**K06-råd:** Senk termostat / kortere tid — **kWh** faller proporsjonalt. Bytt **ikke** B16 til B10 uten å fjerne last — **Ib** er problemet, ikke vernet.

---

### Regneeksempler

**Eksempel 1 — Energi**

Varmtvannsbereder **3000 W** (3 kW), **2 timer/dag**.

E = 3 kW × 2 h = **6 kWh/dag**

Per år (365 dager): 6 × 365 = **2190 kWh** ⚠️ [VERIFISER: faktisk drift varierer med t thermostat]

---

**Eksempel 2 — Sum effekt og vern**

Kjøkkenkurs **B20**. Last: vannkoker **2200 W**, micro **900 W**, kaffemaskin **1000 W** — **ikke samtidig max** i oppgaven: **samtidig** bruk antatt.

P_total = 2200 + 900 + 1000 = **4100 W**

Ib = 4100 / 230 = **17,8 A**

17,8 A < 20 A → **OK** for B20, men **lite margin** — faglig å informere eier

---

**Eksempel 3 — Virkningsgrad**

Motordrevet ventilator merket **P_in = 400 W**, **η = 80 %**.

P_ut = η × P_in = 0,80 × 400 = **320 W** mekanisk nyttig

**Tap** = 400 − 320 = **80 W** (varme i motor) — **cos φ < 1** nærmere analyse i L5

---

### Typiske feil på teoriprøven

- Blander **kW** og **kWh**
- Glemmer **tid** i energi: E = P × **t**
- Summerer **effekter** på **ulike kurser** som én Ib
- Tror **η > 100 %** er mulig
- Regner **kWh** med **W** uten å dele på 1000

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «2000 W = 2000 kWh» | **W** vs. **kWh** — treng **tid** |
| «B16 tåler 16 kW» | **16 A**, ikke kW — regn **Ib** |
| «LED og glød like kWh hvis samme W» | Samme **merket P** → samme **kWh** over tid — men **10 W LED gir ofte nok lys som 60 W glød** (K06 energieffektivitet, **ikke** motor-η) |
| «All effekt blir varme» | **Nyttig arbeid + tap** — η < 100 % for motor |
| «Sum P = 5000 W på B16 OK» | Ib = 5000/230 ≈ **21,7 A** → **overlast** |

---

### Huskeregler

- **W = nå** · **kWh = over tid**
- **E = P × t** — husk enheter (kW × h = kWh)
- **Sum Ib** — resistiv **P/U** + motor **P/(U×cos φ)**
- **η (motor) = P_ut / P_in** — aldri over 100 %
- **K06:** lavere **P** eller kortere **t** → lavere **kWh**

---

### Hva kandidaten må kunne på teoriprøven

- Regne **kWh** fra **W** og **timer**
- Summere **last på kurs** og vurdere mot **In**
- Forklare **η (motor)** og **K06 energieffektivitet** — **ikke** bland begrepene
- Skille **effekt** og **energi** i distraktorer
- Gi **enkel K06-anbefaling** (reduser tid/effekt)

---

### Oppsummering

L3 knytter **AC-effekt** til **forbruk** og **dimensjonering**. **Virkningsgrad** er broen til **K06**. L4 introduserer **400 V trefase** — ny **spenning** og **√3-formel**.

---

## L4 — Enfase og trefase

**Modul:** `vekselstrom-effekt/enfase-trefase`  
**Varighet:** 12 min  
**Regelverk:** NEK 400 (systemspenninger) ⚠️ [VERIFISER: 230/400 V TN-C-S i oppgaver]

---

### Hva må kandidaten kunne?

- Skille **enfase (230 V L–N)** og **trefase (400 V L–L)** i **norske anlegg**
- Kjenne **typiske laster**: enfase — stikk, ovn, belysning; trefase — komfyr, varmepumpe, mindre næring
- Beregne **P** og **I** for **enfase**: P = U × I (cos φ = 1)
- Beregne **P** og **I** for **symmetrisk trefase**: **P = √3 × U_L-L × I × cos φ**
- Bruke **√3 ≈ 1,73** — **ikke** utledning, bare **montør-formel**
- Unngå **transformator- og motorteor** — kun **tilkobling og beregning**

---

### Faglig teori

**Enfase — det meste i bolig:**

- **Én fase (L)** + **nøytral (N)** → **230 V** mellom L og N
- **Stikk, lamper, de fleste ovner**, mindre varmtvann
- **Formel (cos φ = 1):** P = U × I · **U = 230 V**

**Trefase — større laster:**

- **Tre faser (L1, L2, L3)** — **400 V** mellom **hvilket som helst fasepar** (L–L)
- **Ren symmetrisk trefase-last** (f.eks. komfyr 400 V 3~) kobles på **tre faser** — **N-leder** er **ikke** nødvendig **i selve lasten**
- I **TN-S/TN-C-S** finnes **N** i anlegget for **enfase-tillegg** og **nøytralstrøm ved ubalanse** — blandet anlegg bruker **N** ofte
- **Typisk:** komfyr **11 kW**, varmepumpe, ventilasjon, verksted

**Hvorfor trefase i praksis:**

- **Samme effekt** med **lavere strøm per leder** enn tre separate enfase-kurser
- **Enklere** å drive **større motor/last** — **motordetaljer utenfor pensum**

**Beregning — enfase:**

```
P = U × I × cos φ
U = 230 V (L–N)
```

**Beregning — symmetrisk trefase (ELE3030):**

```
P = √3 × U_L-L × I × cos φ
U_L-L = 400 V
√3 ≈ 1,73
```

**I fra P (trefase):**

```
I = P / (√3 × U_L-L × cos φ)
```

**Asymmetri / nøytralstrøm:** Nevn at **u balanse** kan gi **nøytralstrøm** — **ikke regne** asymmetri på ELE3030 ⚠️ [VERIFISER: pensumdybde]

**Integrasjon:**

| Tema | Her | Utdypes |
|------|-----|---------|
| Komfyrkurs, kabel | P og I | `installasjon/inntak-kurser` |
| Vern dimensjon | Ib | `vern-selektivitet` |
| Måling L–L | 400 V AC | `maaling-feilsoking` |

---

### Hvorfor regelen finnes i praksis

Montøren **må vite** om en komfyr er **400 V trefase** eller **230 V enfase** før **kabel, vern og tilkobling**. Feil system → **feil vern**, **feil sikring** eller **farlig tilkobling**.

**400 V** gir **lavere strøm** ved samme effekt — derfor **mindre kabel** mulig — men **høyere spenning** krever **strengere sikkerhet** (FSE).

---

### Praktisk eksempel

**Oppdrag:** Ny **11 kW komfyr**, merkeplate **400 V 3~**, cos φ ≈ 1.

**Beregning:**

I = P / (√3 × U) = 11000 / (1,73 × 400) = 11000 / 692 ≈ **15,9 A**

→ **3-pol B16** eller **B20** ⚠️ [VERIFISER: Ib-margin og Iz i oppgave] · **5G2,5** eller per tabell

**Feil:** Regne med **230 V** → I = 11000/230 = **47,8 A** — **helt feil** for trefase 400 V

**Enfase alternativ (mindre komfyr):** **7360 W, 230 V** → I = 7360/230 = **32 A** — krever **egen kurs B32** ⚠️ [VERIFISER: typisk praksis bolig]

---

### Regneeksempler

**Eksempel 1 — Trefase komfyr**

P = **11 kW**, U_L-L = **400 V**, cos φ = **1**.

I = 11000 / (1,73 × 400) = **15,9 A**

---

**Eksempel 2 — Enfase ovn**

P = **5000 W**, U = **230 V**.

I = 5000 / 230 = **21,7 A**

→ **B25** / dedikert kurs ⚠️ [VERIFISER: Iz og NEK-tabell]

---

**Eksempel 3 — Sammenligning**

**3000 W** last:

| System | Formel | I |
|--------|--------|:-:|
| Enfase 230 V | 3000/230 | **13,0 A** |
| Trefase 400 V | 3000/(1,73×400) | **4,3 A** per fase |

**Samme effekt** — **lavere fase-strøm** på trefase.

---

### Typiske feil på teoriprøven

- Bruker **230 V** på **400 V trefase**-oppgave
- Glemmer **√3** i trefase **P** eller **I**
- Tror **400 V** er **L–N** i boligstikk
- Anta **3 × 230 V = 690 V** «total» — **feil modell**
- Blander **enfase komfyr** og **trefase komfyr** uten å lese merkeplate

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «400 V stikk i stue» | **230 V L–N** i vanlig stikk — **400 V L–L** i tavle/trefase |
| «P = 400 × I uten √3» | Trefase: **√3 × U × I × cos φ** |
| «Trefase = tre ganger enfase-spenning» | **400 V L–L** er **fase–fase**, ikke 3×230 |
| «Nøytral alltid null i trefase» | **N** finnes i **TN** — **nøytralstrøm** ved ubalanse |
| «All komfyr er 400 V» | Les **merkeplate** — **230 V enfase** finnes |

---

### Huskeregler

- **Stikk = 230 V enfase (L–N)**
- **Stor komfyr/vp = ofte 400 V trefase**
- **Trefase: P = √3 × U × I × cos φ** · **U = 400 V L–L**
- **√3 ≈ 1,73** — husk på eksamen
- **Les merkeplate** før beregning

---

### Hva kandidaten må kunne på teoriprøven

- Velge **riktig spenning** (230 vs. 400) fra scenario
- Regne **I** for **11 kW trefase** med **√3**
- Regne **Ib** for **enfase** last
- Skille **enfase og trefase** distraktorer
- **Ikke** starte transformator- eller motorteor

---

### Oppsummering

L4 gir **verktøyet** for **400 V**-anlegg uten **industridypdykk**. L5 legger **cos φ** når last **ikke** er ren motstand — **motor, lysarmatur, gammel fluorescents**.

---

## L5 — Cos φ og reaktiv effekt (ELE3030-nivå)

**Modul:** `vekselstrom-effekt/cos-fi-reaktiv-effekt`  
**Varighet:** 12 min  
**Regelverk:** Grunnleggende effektlære · NEK 400 (inntak cos φ, oversikt) ⚠️ [VERIFISER: krav til cos φ ved større inntak i oppgaver]

---

### Hva må kandidaten kunne?

- Definere **effektfaktor cos φ** på **oversiktsnivå**
- Skille **aktiv effekt P**, **reaktiv effekt Q** og **tilsynelatende effekt S**
- Bruke **P = U × I × cos φ** og **S = U × I**
- Forklare **cos φ = 1** for **ovn** og **cos φ < 1** for **motor/ gammel belysning**
- Forstå at **samme P** med **lavere cos φ** gir **høyere I** — konsekvens for **kabel og vern**
- **Ikke** dimensionere **kondensatorbanker** eller regne **detaljert Q**

---

### Faglig teori

> **Modulgrense:** **Industrikompensering**, **harmoniske**, **detaljert Q-regning** og **motor magnetisering** → **utenfor ELE3030**. Her: **forståelse** og **enkle tall**.

**Tre effekttyper (oversikt):**

| Symbol | Navn | Enhet | Betydning |
|:------:|------|:-----:|-----------|
| **P** | Aktiv effekt | W | **Reelt arbeid** — varme, lys, mekanisk |
| **Q** | Reaktiv effekt | var ⚠️ [VERIFISER: om var brukes i lærebok] | **Magnetfelt** — bygges/slippes, **ikke forbrukt** som kWh ⚠️ |
| **S** | Tilsynelatende effekt | VA | **U × I** — det «strømmen ser ut til» å bære |

**Effektfaktor:**

```
cos φ = P / S
```

**Hovedformler (enfase, ELE3030):**

```
S = U × I
P = U × I × cos φ
P = S × cos φ
I = P / (U × cos φ)
```

**Typiske cos φ (veiledende, ikke tabellpåbud):**

| Last | cos φ (ca.) |
|------|:-----------:|
| Varmeovn, varmekabel | **1,0** |
| Glødepære | **1,0** |
| LED (driver) | **0,9–1,0** ⚠️ [VERIFISER] |
| Fluorescent (gammel) | **0,5–0,8** |
| Motor (liten) | **0,7–0,85** |
| Sveiseomformer / elektronikk | **varierer** — ofte distraktor, ikke dyperegning |

**Konsekvens — samme P, ulik cos φ:**

| | cos φ = 1 | cos φ = 0,8 |
|---|:---------:|:-----------:|
| P | 2300 W | 2300 W |
| U | 230 V | 230 V |
| **I** | 10,0 A | **12,5 A** |

**Lavere cos φ** → **høyere strøm** ved **samme nyttig effekt** → **tykkere kabel**, **større vern**, **høyere tap**

**Reaktiv effekt — montør-forklaring:**

Motor trenger **magnetiserende strøm** — strøm **oscillerer** mellom nett og magnetfelt. **KWh måles på P**, ikke Q — men **I** (og dermed **S**) påvirkes.

**Kompensering (kun intro):**

Større anlegg kan ha **kondensatorer** for å **heve cos φ** — **planlegging** ⚠️ [VERIFISER: hvem dimensionerer]. Montør på ELE3030: **kjenner begrepet**, **regner ikke bank**.

**K06-vinkel:** **Høyere cos φ** (bedre last) → **lavere I** → **lavere tap** i kabel — **energieffektivt** anlegg.

**Integrasjon med vern-modul:**

Ib = P / (U × cos φ) — **cos φ < 1** → **høyere Ib** enn «P/U alene».

---

### Hvorfor regelen finnes i praksis

Nettet og **kabel** må dimensjoneres for **strøm I**, ikke bare **nyttig effekt P**. Anlegg med **mange motorer** og **gammel belysning** kan ha **OK P** men **høy I** — **varmere kabel**, **større inntak**.

For **K05** må montøren **ikke** anta cos φ = 1 på **motor** uten å sjekke **merkeplate/datablad** ⚠️ [VERIFISER: typisk oppgaveantagelse].

---

### Praktisk eksempel

**Oppdrag:** Ventilator **230 V**, merkeplate **P = 1500 W**, **cos φ = 0,8**.

**Ib:**

I = P / (U × cos φ) = 1500 / (230 × 0,8) = 1500 / 184 ≈ **8,2 A**

**Feil (cos φ = 1):** I = 1500/230 = **6,5 A** → **undervurderer** strøm → **for lite vern-margin** hvis andre feil

**S (tilsynelatende):**

S = U × I = 230 × 8,2 ≈ **1886 VA**

Sjekk: P = S × cos φ = 1886 × 0,8 ≈ **1500 W** ✓

---

### Regneeksempler

**Eksempel 1 — Finn I med cos φ**

P = **3680 W**, U = **230 V**, cos φ = **0,85**.

I = 3680 / (230 × 0,85) = 3680 / 195,5 ≈ **18,8 A**

→ **B20** minimum ⚠️ [VERIFISER: margin]

---

**Eksempel 2 — Finn cos φ**

Målt **U = 230 V**, **I = 10 A**, **P = 2000 W**.

S = U × I = 2300 VA

cos φ = P / S = 2000 / 2300 ≈ **0,87**

---

**Eksempel 3 — Sammenligning ovn vs. motor**

Begge **P = 2300 W**, **U = 230 V**:

| Last | cos φ | I |
|------|:-----:|:-:|
| Ovn | 1,0 | **10,0 A** |
| Motor | 0,75 | **13,3 A** |

**Samme effekt** — **motor trekker mer strøm**

---

### Typiske feil på teoriprøven

- Anta **cos φ = 1** på **motor**-oppgave uten grunn
- Blander **W** og **VA**
- Tror **Q** (reaktiv) **regnes på strømregning** som **kWh**
- Regner **kondensator** uten at oppgaven ber om det
- Glemmer **cos φ** i **Ib** ved **inntak** med mange motorer (L5 intro — detalj inntak i installasjon-modul)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «P = U × I alltid» | **P = U × I × cos φ** når cos φ ≠ 1 |
| «cos φ = 0 er best» | **cos φ nær 1** er **effektivt** — **0** er teoretisk ekstrem |
| «Reaktiv effekt = sløsing alltid» | **Nødvendig** for motor — **styrer I** |
| «LED har alltid cos φ = 1» | **Avhenger av driver** — les oppgave |
| «Kompensering = montørens hverdag» | **Intro-begrep** — **ikke** bankberegning på ELE3030 |

---

### Huskeregler

- **Ovn/varme:** cos φ ≈ **1** → **P = U × I**
- **Motor:** cos φ **< 1** → **I = P / (U × cos φ)**
- **S = U × I** · **P = S × cos φ**
- **Lavere cos φ** → **høyere I** ved samme P
- **Ikke regn kondensatorbank** på teoriprøven

---

### Hva kandidaten må kunne på teoriprøven

- Regne **I** med **cos φ** gitt
- Regne **cos φ** fra **P, U, I**
- Forklare **hvorfor motor øker strøm**
- Skille **W** (P) og **VA** (S)
- Avvise **industri-kompensering** som **ELE3030-løsning**

---

### Oppsummering

L5 er **grensen** mot **industri/elkraft** — **forståelse og enkel regning**. L6 samler **eksamensmønstre** og **modulgrenser** på tvers av modulen.

---

## L6 — Typiske eksamensoppgaver og feil

**Modul:** `vekselstrom-effekt/eksamen-feil`  
**Varighet:** 12 min  
**Regelverk:** ELE3030 mønster · tverrgående K05/K06

---

### Hva må kandidaten kunne?

- Løse **integrerte scenario** med **U, I, P, cos φ, enfase/trefase**
- Gjenkjenne **distraktorer**: DC, feil spenning, glemte √3, cos φ = 1 på motor
- **5-stegs sjekkliste** før regning på eksamen
- Koble **beregnet Ib** til **vern** (In) — **oversikt**, detalj i vern-modul
- Vurdere **K06** (kWh, η, unngå overdimensjonert last)
- Unngå **modul-lekkasje** (transformator, star-delta, Zs-dybde)

---

### Faglig teori

**ELE3030 mønster — hva sensor tester:**

| Type | Eksempel |
|------|----------|
| **Regning enfase** | Ovn 230 V → I, P, kWh |
| **Regning trefase** | Komfyr 11 kW 400 V → I med √3 |
| **Cos φ** | Motor P og cos φ → I |
| **Spenningsfall** | Lav U → lavere P — Ohm |
| **Sum på kurs** | Flere laster → Ib vs. In |
| **K06-valg** | Lavere kWh — LED, kortere tid |
| **Modulgrense** | «Hva hører til annen modul?» |

**5-stegs sjekkliste (før regning):**

1. **AC eller DC?** (nett vs. batteri)
2. **Enfase eller trefase?** (230 L–N vs. 400 L–L)
3. **cos φ = 1?** (ovn ja · motor les oppgave)
4. **Riktig formel** — P = UI, P = √3×U×I×cos φ, E = P×t
5. **Enhetssjekk** — W, kW, kWh, A — og **sammenlign In**

**Modulgrense-tabell (L6):**

| Tema | **vekselstrom-effekt** | **Annen modul** |
|------|:----------------------:|-----------------|
| P, I, U, cos φ intro | ✅ | |
| √3 trefase | ✅ | |
| kWh, η | ✅ | |
| **Iz ≥ In ≥ Ib** detalj | | `vern-selektivitet` |
| **Zs, jordfeil** | | `jording-potentialutjevning` |
| **Multimeter CAT/prosedyre** | | `maaling-feilsoking` |
| **Inntak/hovedsikring valg** | | `installasjon/inntak-kurser` |
| **Transformator, star-delta** | ❌ | Utenfor pensum |
| **Kondensatorbank dimensjon** | ❌ | Utenfor pensum |

**Typiske tall på eksamen (realistiske):**

| Parameter | Typisk verdi |
|-----------|--------------|
| U enfase | **230 V** |
| U trefase | **400 V L–L** |
| f | **50 Hz** |
| cos φ resistiv | **1,0** |
| cos φ motor | **0,75–0,85** |
| √3 | **1,73** |
| Vern | **B10, B16, B20, B25, B32** |
| Komfyr trefase | **7,4–11 kW** |

---

### Hvorfor regelen finnes i praksis

Eksamen tester om kandidaten **tenker i riktig rekkefølge** — ikke bare om de husker **én formel**. Feil **spenningstype** eller **glemte cos φ** gir **systematisk feil svar** som sensor bruker som **distraktorer**.

---

### Praktisk eksempel

**Integrert scenario (eksamen-lignende):**

Lager har ny **trefase kompressor** **400 V**, **P = 5500 W**, **cos φ = 0,85**. Eksisterende **3-pol B16**. Montøren vurderer:

**Steg 1–3:** AC · trefase · cos φ < 1

**Steg 4:**

I = P / (√3 × U × cos φ) = 5500 / (1,73 × 400 × 0,85) = 5500 / 588 ≈ **9,4 A**

**Steg 5:** 9,4 A < 16 A → **B16 OK** for strøm — **men** sjekk **Iz** og **startstrøm** ⚠️ [VERIFISER: inrush — ofte «OK» på ELE3030 uten detalj]

**Distraktor-feil:** I = 5500/230 = **23,9 A** (feil U) → feil konklusjon «B25 nødvendig»

---

### Regneeksempler

**Eksempel 1 — Full enfase-kjede**

**Varmtvannsbereder 3000 W, 230 V**, cos φ = 1, **B16**, **3 timer/dag**.

I = 3000/230 = **13,0 A** → **OK** vs. B16

E = 3 kW × 3 h = **9 kWh/dag**

---

**Eksempel 2 — Trefase + cos φ**

**P = 8000 W**, **400 V**, cos φ = **0,9**.

I = 8000 / (1,73 × 400 × 0,9) = 8000 / 622 ≈ **12,9 A**

---

**Eksempel 3 — Modulgrense (konsept)**

Spørsmål: «Hva må **beregnes med Zs** for vernutløsning?»

→ **Ikke** vekselstrøm-modulens kjerne — **jording/vern** ⚠️ [VERIFISER: formulering i quiz]

---

### Typiske feil på teoriprøven

- **Hoppe over sjekkliste** — regner med feil U
- **Glemme √3** på **alle** trefase-oppgaver
- **cos φ = 1** på **motor** uten grunn
- **Summere kW** på **ulike kurser** til **ett vern**
- **Blande kW og kWh**
- Velge **transformatorformel** fra **industridistraktor**

---

### Eksamensfeller

| # | Felle | Riktig |
|:-:|-------|--------|
| 1 | 230 V på 400 V trefase | Les **system** på merkeplate |
| 2 | P = U × I uten cos φ | **Motor/fluorescent** → cos φ |
| 3 | √3 på enfase | **Kun trefase** |
| 4 | Topp-spenning 325 V i P | Bruk **RMS 230 V** |
| 5 | DC 12 V distraktor på stikk | **AC 230 V** |
| 6 | «Størst vern = tryggest» | **In vs. Ib og Iz** — vern-modul |
| 7 | kWh uten tid | **E = P × t** |
| 8 | Industri Q/kondensator | **Utenfor ELE3030** |

---

### Huskeregler

- **Sjekkliste før regning** — AC, enfase/trefase, cos φ
- **230 / 400 / √3 / cos φ** — fire nøkler
- **Sum P på samme kurs**
- **Enheter** — W, kW, kWh, A
- **Modulgrense** — avvis transformator/motor-dybde

---

### Hva kandidaten må kunne på teoriprøven

- Løse **minst én** oppgave av hver type: **enfase PUI**, **trefase √3**, **cos φ**, **kWh**, **spenningsfall**
- **Eliminere** distraktorer systematisk
- **Koble Ib** til **In** (OK / ikke OK)
- **K06:** foreslå **lavere kWh** uten å **underdimensjonere** vern
- **Peke** reaktiv/vernutløsning/Zs til **riktig modul**

---

### Oppsummering

L6 er **integrasjon og eksamenstaktikk**. Modulen `vekselstrom-effekt` gir **praktisk AC-forståelse** for **montør på ELE3030** — grunnlag for **inntak, vern og dimensjonering** i andre Phase 2-moduler, **uten** elkraft-dypdykk.

---

## Moduloppsummering

| Leksjon | Kjerne | K05 | K06 |
|---------|--------|:---:|:---:|
| L1 Strøm, spenning, effekt | AC, RMS, 50 Hz, P = UI | ✅ | |
| L2 Ohms lov i praksis | Spenningsfall, R, diagnose | ✅ | |
| L3 Effekt, energi, virkningsgrad | kWh, sum kurs, η | ✅ | ✅ |
| L4 Enfase og trefase | 230 vs. 400, √3 | ✅ | |
| L5 Cos φ og reaktiv effekt | P, S, cos φ intro | ✅ | ✅ |
| L6 Eksamen og feil | Sjekkliste, modulgrense | ✅ | ✅ |

**Neste steg (utenfor dette dokumentet):** Quiz-produksjon → mikroleksjoner → seed for `vekselstrom-effekt`.

**Status v1.0.1:** **KLAR FOR QUIZ** — se [THEORY_VEKSELSTROM_CORRECTIONS.md](./THEORY_VEKSELSTROM_CORRECTIONS.md).

**Relatert Phase 1 (ikke dupliser i quiz):**

| P1-leksjon | P1 dekker | P2 tester i stedet |
|------------|-----------|-------------------|
| `elektriske-storrelser` | Enheter, 230/400, prefiks | RMS, AC-fordeler, felt |
| `ohms-lov` | U = IR grunn | Spenningsfall, måling under last |
| `effekt-energi` | P = UI, kWh intro | η, cos φ forberedelse, AC-sum |

---

## Referanser

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) § P2-05
- [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) — Ib med cos φ
- [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) — AC-måling
- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) — Phase 1 grunnlag
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) — K05, K06
