# El-Teori — Kvalitetsreview Belysning (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 6 belysnings-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen omskriving. Ingen SQL. Ingen quiz.

---

## Resultat

| | |
|---|---|
| **P0** | **0** |
| **P1** | **10** |
| **P2** | **5** |

**Status: KLAR FOR QUIZ** — 0 P0. P1 rettes i v1.0.1 parallelt med quiz-skriving.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **8,5 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,4 / 10** |
| Gjennomsnitt pedagogisk kvalitet | **9,0 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **10** |
| **P2 (kosmetisk)** | **5** |
| Regneeksempler kontrollert | **5 / 5** matematisk OK |
| `⚠️ [VERIFISER]`-markeringer i kilden | **26** |

### Samlet anbefaling

Teoriutkastet er **sterkt på ELE3030-kjernetemaer**: **lm/lx/K/Ra**, **lyskildevalg (LED vs. halogen vs. lysstoff)**, **praktisk plassering**, **styring (dimmer/PIR/skumring/trappeautomat)**, **symptombasert feilsøking** og **L6 modulgrense-tabell**. **DALI/KNX** og **ingeniør-luxberegning** er konsekvent ekskludert — i tråd med sprint-brief og montør-nivå.

**Hovedutfordring:** **26× VERIFISER** (lux-tabell, NS 8200, NEK-kapitler, IP-soner), **arkitekturavvik** (T14 planla 5 leksjoner / 25 spørsmål + DALI vs. 6 canonical / ~40), **COMPETENCY_MAPPING** lister kun **K06** for `belysning` (teori sier K05+K06+K08), og **quiz-overlapp** med `vekselstrom-effekt` på **lm/W / kWh / Ib-sum** — **ikke faglige blokkerere**.

**Anbefalt workflow:**

1. Rett **P1-1/P1-2** (arkitektur + kompetansemål-metadata)
2. Lukk **P1-3** (lux-tabell mot NS 8200 / NEK 400-7-715 — én pensum-linje for quiz)
3. Presiser **P1-4/P1-5** (lyskilde lm/W — system vs. kilde)
4. Merk **P1-6/P1-7** i quiz-design — differensier fra vekselstrøm/installasjon/kretsskjema/måling
5. Lukk **VERIFISER** V1–V12 ved fagkontroll
6. Publiser **THEORY_BELYSNING_CORRECTIONS.md** → **v1.0.1**
7. Start **QUIZ_DRAFT_BELYSNING.md**

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **Grunnleggende fotometri (SI)** | lm, lx, cd, K, Ra/CRI — definisjoner og enheter |
| **NS 8200-serien** | Anbefalte lux-nivåer innendørs (Norge) ⚠️ utgave/kapittel |
| **NEK 400:2022** (struktur) | 400-5 (utstyr), 400-7-715 (arbeidsplass), 400-7-713 (nødlys), 400-4-41 (våtrom) |
| **IEC/EN-praksis** | IP-klasser, LED-driver, dimmerkompatibilitet (oversikt) |
| **Phase 1-teori** | `effekt-energi`, `inntak-kurser`, ev. `belysning` intro ⚠️ |
| **Phase 2-teori** | `vekselstrom-effekt` (P, Ib, kWh), `kretsskjemaer-symboler`, `maaling-feilsoking` |
| **COMPETENCY_MAPPING.md** | K06 belysning · K05 spredt |
| **CONTENT_ARCHITECTURE.md** T14 | Modul T14 plan vs. canonical 6 leksjoner |
| **THEORY_VEKSELSTROM_REVIEW.md** | K06-overlapp, modulgrense-mønster |
| **THEORY_KRETSSKJEMA_REVIEW.md** | Symbol-deferral, arkitekturavvik-mønster |

### 2.2 Prioritering

| Nivå | Betydning |
|------|-----------|
| **P0** | Faglig feil eller utdatert referanse som lærer kandidaten feil svar på ELE3030 |
| **P1** | Forenkling, overlapp, uklar terminologi, scenario-logikk, arkitekturavvik — bør rettes før seed |
| **P2** | Formulering, kosmetikk, pedagogisk presisjon |

### 2.3 Scoring per leksjon

| Score | Faglig korrekthet | ELE3030-relevans | Pedagogisk kvalitet |
|-------|-------------------|------------------|---------------------|
| 9–10 | Solid, få forbehold | Kjerneeksamenstema | Tydelig, komplett |
| 7–8 | Hovedsakelig korrekt | Høy relevans | God struktur |
| 5–6 | Vesentlige forbehold | Middels | Hull eller uklarhet |
| 1–4 | Alvorlige feil | Lav | Utilstrekkelig |

---

## 3. Kontrollområde 1–8 (oversikt)

| # | Kontrollområde | Resultat | Merknad |
|---|----------------|:--------:|---------|
| 1 | Faglig korrekthet | **PASS*** | *P1-4/P1-5 lm/W · P1-3 lux-tabell |
| 2 | Lumen / lux / candela | **PASS** | L1 kjerne — riktig skille og symbolbruk |
| 3 | Kelvin og fargetemperatur | **PASS** | K ≠ watt · romtabell med VERIFISER |
| 4 | Ra / CRI | **PASS** | Ra 80+/90+ oversikt — VERIFISER minimum |
| 5 | Lyskilder | **PASS*** | *P1-4/P1-5 system vs. kilde lm/W |
| 6 | Styring av belysning | **PASS** | PIR/skumring/trappe/dimmer — DALI unngått |
| 7 | Feilsøking | **PASS** | Symptom→årsak · modulgrense måling |
| 8 | ELE3030-relevans | **PASS** | L6 sjekkliste · montør-scenario · modulgrense |

---

## 4. P0 — Må rettes før publisering

**Ingen P0 funnet.**

Kontrollert mot kjente feilmønstre og spesialfokus:

| Kjent feil / spesialfokus | Status i belysning |
|----------------------------|:------------------:|
| **Watt = lysstyrke** | ✅ Eksplisitt avvist (L1, L6) |
| **Lux på merkeplate** | ✅ Avvist — lm på kilden |
| **Kelvin = watt / varme °C** | ✅ Avvist (L1) |
| **Candela = lux** | ✅ Skilt (L1) |
| **DALI som pensum** | ✅ Modulgrense konsekvent |
| **Luxpunkt-beregning (DIALux)** | ✅ Ekskludert |
| **PIR = tilstedeværelse** | ✅ «Stille person» adressert (L4) |
| **PIR = skumring** | ✅ Skilt (L4, L6) |
| **Trappeautomat = PIR** | ✅ Skilt (L4, L6) |
| **Halogen-dimmer på LED** | ✅ Feilkilde (L4, L5) |
| **NEK 400-612 (utdatert)** | ✅ Ikke brukt |
| **1-pol bryter fase** | ✅ Standard TN-praksis (L4) |

### 4.1 Regneeksempler — full audit (5/5)

| Sted | Beregning | Dokument | Beregnet | OK |
|------|-----------|:--------:|:--------:|:--:|
| L1 praktisk | 5×50 W → 250 W; 5×5 W → 25 W | 90 % reduksjon | 90 % | ✅ |
| L1 praktisk | 5×600 lm = 3000 lm | 3000 lm | OK | ✅ |
| L3 praktisk | 12×7 W = 84 W | 84 W | OK | ✅ |
| L3 praktisk | 84 + 20 = 104 W | 104 W | OK | ✅ |
| L6 integrert | 8×7 + 15 = 71 W | 71 W | OK | ✅ |

**Ingen matematiske feil.** Ib/vern-vurdering er **bevisst deferred** til `vekselstrom-effekt` / `installasjon` — korrekt modulgrense.

### 4.2 Spesialfokus-audit (detalj)

| Tema | Vurdering i kilden | Resultat |
|------|-------------------|:--------:|
| **Lux-anbefalinger** | L3-tabell 50–750 lx per romtype, alle ⚠️ VERIFISER | ✅ **PASS*** |
| **Bolig vs. næring** | L3 tabell + scenarioer (kjøkken bolig, kontor næring) | ✅ **PASS** |
| **LED vs. halogen vs. lysstoff** | L2 tabell + L1/L2 scenarioer; lm/W som K06-nøkkel | ✅ **PASS*** |
| **PIR (bevegelsessensor)** | L4: deteksjon, tidsforsinkelse, K06, kontor-unntak | ✅ **PASS** |
| **Skumringssensor** | L4: lux-grense, utendørs, kombi PIR | ✅ **PASS** |
| **Trappeautomat** | L4: tidsbegrenset etter trykk; ≠ PIR | ✅ **PASS** |
| **IP-referanser** | L2 IP-klasse, L2 IPX4 dusj ⚠️, L4 IP65 carport ⚠️ | ✅ **PASS*** |
| **NEK-referanser** | 400-5, 400-7, 400-7-715, 400-7-713, 400-4-41, 400-6 | ✅ **PASS*** |
| **NS-referanser** | NS 8200 definisjoner + lux — kapittel uavklart | ✅ **PASS*** |
| **Modulgrense vekselstrøm** | P, Ib, kWh deferred · L6-tabell | ✅ **PASS** |
| **Modulgrense installasjon** | Kabel/In deferred · sum W pekes | ✅ **PASS*** |
| **Modulgrense kretsskjema** | Symboler deferred konsekvent | ✅ **PASS** |
| **Modulgrense måling** | Luxmeter-prosedyre deferred | ✅ **PASS** |

---

## 5. P1 — Bør forbedres

### P1-1 — Arkitekturavvik: T14 planla 5 leksjoner / 25 spørsmål + DALI

| | |
|---|---|
| **Sted** | Modulheader (~29) vs. [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T14 (~345–346) |
| **Problem** | T14 sier **5 leksjoner · 25 spørsmål** og læringsmål **«Kjenne DALI/LED-grunnlag»**. Teori definerer **6 canonical leksjoner · ~40 spørsmål** og **ekskluderer DALI-dybde**. |
| **Konsekvens** | Seed/quiz-planlegging kan divergere fra T14 hvis arkitektur leses uten canonical-tabell. |
| **Anbefaling** | Oppdater **CONTENT_ARCHITECTURE.md** T14 til 6 leksjoner / ~40 spørsmål og fjern DALI fra læringsmål (eller merk «intro kun»). Canonical tabell i teori er **autoritativ** for sprint — samme mønster som Kretsskjema P1-2. |

---

### P1-2 — Kompetansemål: teori K05+K06+K08 vs. COMPETENCY_MAPPING kun K06

| | |
|---|---|
| **Sted** | Modulheader (~7) vs. [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) (~580) |
| **Problem** | Teori mapper **K05** (montering/valg), **K06** (energi/styring) og **K08** (dokumentasjon). COMPETENCY_MAPPING lister `belysning` **kun under K06**. |
| **Konsekvens** | Quiz-metadata og kompetanse-audit kan feilallokere K05/K08-tagger. |
| **Anbefaling** | Oppdater COMPETENCY_MAPPING: `belysning` → **K05, K06, K08 (delvis)** — eller presiser i teori at K05/K08 er **støttet indirekte** (som vekselstrøm). Én linje må være **autoritativ** før quiz. |

---

### P1-3 — Lux-tabell: uverifisert mot NS 8200 / NEK 400-7-715

| | |
|---|---|
| **Sted** | L3 tabell (~352–362) |
| **Problem** | Ni romtyper med lux-intervaller — **alle** merket ⚠️ VERIFISER. Verdier er **pedagogisk plausible** (f.eks. kjøkken benk 300–500, kontor skjerm 300–500, gang 50–100), men **ikke låst** mot gjeldende NS 8200-utgave eller NEK 400-7-715 tabeller. |
| **Konsekvens** | Quiz med **eksakte tall** (f.eks. «anbefalt lux stue») kan gi **feil fasit** hvis tabell avviker fra pensum. |
| **Anbefaling** | Lukk VERIFISER mot **NS 8200** (bolig/næring) og **NEK 400-7-715** (arbeidsplass) før quiz — velg **intervall** eller **typisk verdi** per pensum. Quiz: foretrekk **«høyere enn generell»** for arbeidsflate fremfor eksakt 437 lx. |

**Foreløpig vurdering av intervaller (ikke autoritativ):**

| Rom | Teori | Kommentar |
|-----|-------|-----------|
| Gang 50–100 | Lav grense mulig | NS pleier ofte ~100 lx — nedre grense 50 kan være lav |
| Stue 100–200 | OK | Typisk bolig |
| Kjøkken benk 300–500 | OK | Matcher arbeidsflate-logikk |
| Bad speil 300–500 | OK | Side/front-belysning korrekt råd |
| Kontor skjerm 300–500 | OK | NS-EN 12464-1 ofte 500 lx kontor — intervall forsvarlig |
| Verksted 500–750 | OK | Detaljarbeid |

---

### P1-4 — Lysstoff lm/W 80–100: kilde vs. system

| | |
|---|---|
| **Sted** | L2 tabell (~220) · L2 næringsscenario (~273) |
| **Problem** | **80–100 lm/W** for T8/T5 beskriver ofte **rør alene**. **System** inkl. ballast/driver gir typisk **~70–85 lm/W** ved merket 36 W rør. Sammenligning med **LED armatur 80–150+ lm/W** kan **overdrive** lysstoff-fordel. |
| **Konsekvens** | Kandidat kan tro lysstoff ≈ LED på lm/W — feil i **K06-rangering**. |
| **Anbefaling** | v1.0.1: presiser «**rør** (uten ballasttap)» eller senk system-intervall · quiz: test **LED > lysstoff > halogen** uten eksakte lm/W-tall for lysstoff. |

---

### P1-5 — Intern inkonsistens: halogen lm/W (L1 vs. L2)

| | |
|---|---|
| **Sted** | L1 (~135): halogen **~12 lm/W** (600 lm / 50 W) · L2 tabell (~219): halogen **~15–25 lm/W** |
| **Problem** | Begge kan være **sant for ulike produkter** (GU10 eco vs. MR16), men **samme modul** bruker **12** i scenario og **15–25** i tabell uten forklaring. |
| **Konsekvens** | Eksamensoppgave «typisk lm/W halogen» — uklar fasit. |
| **Anbefaling** | Harmoniser til **«15–25 lm/W (ofte ~12–15 for eldre GU10)»** eller bruk **samme tall** i eksempel og tabell. |

---

### P1-6 — Overlapp `vekselstrom-effekt` (K06 / lm/W / kWh)

| | |
|---|---|
| **Sted** | L1 K06-vinkel (~138) · L2 energieffektivitet (~242–249) · L4 kWh (~473, 531) vs. [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) L3 (~438, 451, 525) |
| **Problem** | Vekselstrøm L3 dekker **«60 W glød vs. 10 W LED — samme lux, lavere kWh»** og **K06 energieffektivitet**. Belysning L1–L2 repeterer **lm/W** og **90 % lavere effekt** med **samme narrative**. |
| **Konsekvens** | Quiz kan **duplisere** «hvilken sparer mest strøm»-stems. Modulgrense er **deklarert** — ikke feil — men sensor-risiko. |
| **Anbefaling** | Belysning-quiz: test **lm, lux, K, Ra, plassering, styring, feilsøking** · Vekselstrøm-quiz: test **P, Ib, kWh-regning**. Unngå identisk «50 W halogen → 5 W LED»-stem. |

---

### P1-7 — Overlapp installasjon/vekselstrøm: sum W → Ib

| | |
|---|---|
| **Sted** | L3 (~410) · L6 (~782) — «104 W / 71 W på kurs — Ib sjekk» |
| **Problem** | **Sum watt og Ib** hører til `vekselstrom-effekt` + `installasjon`. Teori **peker riktig**, men scenario **inviterer** til Ib-quiz i belysning-modul. |
| **Konsekvens** | Feil modul-tagging: «B16 holder for 104 W?» → **installasjon/vekselstrøm**, ikke belysning. |
| **Anbefaling** | Behold som **modulgrense-eksempel** i L6 · quiz: **ikke** regn Ib i `belysning`-taggede spørsmål — bruk «**sum effekt pekes til annen modul**» som eksamensstil. |

---

### P1-8 — NEK 400: kapittelhenvisninger uspecificerte

| | |
|---|---|
| **Sted** | L1 (~48), L2 (~197), L3 (~333), L4 (~466), L5 (~604) |
| **Problem** | **NEK 400-5 / 400-7 / 400-4-41 / 400-6** referert uten **kapittel/punkt**. IP-soner våtrom (400-7-701/702) **ikke** navngitt — kun «sone 1/2 ⚠️». |
| **Konsekvens** | Samme mønster som Kretsskjema P1-8 — ikke blokkerende, men vanskelig å verifisere. |
| **Anbefaling** | Lukk VERIFISER med **NEK 400-7-701** (soner bad) og **400-7-715** (lux arbeid) ved v1.0.1 · quiz: **ikke** test sonenummer uten pensumbekreftelse. |

---

### P1-9 — Phase 1 `belysning` slug usikker

| | |
|---|---|
| **Sted** | Modulheader (~14) · «Relatert Phase 1» (~878) |
| **Problem** | «`belysning` (intro hvis P1 leksjon finnes) ⚠️» — **eksakt P1-dekning** ikke bekreftet i repo. |
| **Konsekvens** | Phase 1 vs. Phase 2-quiz kan **misse** eller **duplisere** intro. |
| **Anbefaling** | Avklar mot app/seed: finnes P1 `belysning/*`? Oppdater «Relatert Phase 1»-tabell med **konkrete slugs**. |

---

### P1-10 — Minimum last dimmer: produktspesifikt eksempel

| | |
|---|---|
| **Sted** | L5 (~671–672) |
| **Problem** | «Dimmer **40–400 W** — **6 × 7 W = 42 W** — på grensen» er **realistisk scenario**, men **40 W min** er **produsentavhengig** (LED-dimmere kan ha 5–10 W min). |
| **Konsekvens** | Quiz med fast «minimum 40 W» kan være **feil** for noen produkter. |
| **Anbefaling** | Behold som **illustrasjon** · merk ⚠️ i quiz: «**les dimmerens merkeplate**» · unngå universell min-last-fasit. |

---

## 6. P2 — Kosmetisk

| ID | Sted | Beskrivelse |
|----|------|-------------|
| P2-1 | L3 ~372 | Markdown: «**Dimensjonering av **antall**» — bold syntaks ødelagt |
| P2-2 | Moduloppsummering ~859 | L1 lister **K05** men ikke **K06** — L1 omtaler lm/W (K06) i brødtekst |
| P2-3 | L4 ~495 | «1-pol bryter fase» — kunne nevne **parallelkoblet bryter** henvises kretsskjema (kosmetisk) |
| P2-4 | Pipeline | Opprett **THEORY_BELYSNING_CORRECTIONS.md** etter P1 (som øvrige moduler) |
| P2-5 | L2 ~221 | CFL-rad mangler avsluttende `\|` i tabell — rendering kan variere |

---

## 7. Detaljert kontroll per område

### 7.1 Lumen / lux / candela (L1)

| Element | Vurdering |
|---------|-----------|
| lm = total lysflux fra kilde | ✅ |
| lx = lm/m² på flate | ✅ Forenklet formel merket «uten tap» |
| cd = lysstyrke i retning | ✅ Spot vs. flood |
| Skille lm vs. lux | ✅ **Kjerneeksamen** |
| Kelvin ≠ watt | ✅ |
| Ra/CRI intro | ✅ Ra 80+ / 90+ med VERIFISER |
| Symbol Φ, E, I | ✅ Fotometrisk konvensjon |
| Strålevinkel påvirker lux | ✅ |

**Resultat: PASS**

---

### 7.2 Kelvin og fargetemperatur (L1, L3)

| Element | Vurdering |
|---------|-----------|
| 2700–3000 K varmt — stue/soverom | ✅ |
| 4000 K nøytralt — kontor/kjøkken/bad | ✅ *VERIFISER romtype |
| 5000 K+ kjølig — verksted | ✅ |
| «Varmt lys» = lav K | ✅ Kundespråk |
| L3 kjøkken 4000 K + spise 2700 K sone | ✅ Realistisk — ⚠️ VERIFISER i tilbud |

**Resultat: PASS**

---

### 7.3 Ra / CRI (L1, L2, L3)

| Element | Vurdering |
|---------|-----------|
| Ra = fargegjengivelse | ✅ |
| Ra 80+ minimum innendørs | ✅ *VERIFISER NEK/NS |
| Ra 90+ fargekritisk | ✅ Butikk/verksted |
| Lav Ra → kundeklage | ✅ Praktisk |

**Resultat: PASS**

---

### 7.4 Lyskilder — LED, halogen, lysstoff (L2)

| Element | Vurdering |
|---------|-----------|
| LED standardvalg nytt arbeid | ✅ |
| Driver innebygd vs. retrofit | ✅ |
| Halogen varme + brannavstand | ✅ *VERIFISER NEK avstand |
| Lysstoff starter/driver/rør | ✅ L5 forberedt |
| Glødepære historisk | ✅ |
| CFL sjeldnere | ✅ |
| lm/W som K06-nøkkel | ✅ |
| Levetid LED 25 000–50 000 t | ✅ *VERIFISER L70 |
| DALI/KNX ekskludert | ✅ |
| lm/W tabell intern inkonsistens halogen | ⚠️ **P1-5** |
| Lysstoff system lm/W | ⚠️ **P1-4** |

**Resultat: PASS***

---

### 7.5 Plassering / lux / bolig vs. næring (L3)

| Element | Vurdering |
|---------|-----------|
| Generell vs. arbeidsbelysning | ✅ **Kjerne** |
| Kjøkken: lys foran, ikke bak | ✅ |
| Bad speil: side/front | ✅ |
| Downlight jevn fordeling | ✅ |
| Bolig vs. næring tabell | ✅ K08/FDV-næring |
| Ingen DIALux / refleksjonskoeffisient | ✅ Modulgrense |
| Lux-tabell | ⚠️ **P1-3** |

**Resultat: PASS***

---

### 7.6 Styring — bryter, dimmer, PIR, skumring, trappe (L4)

| Element | Vurdering |
|---------|-----------|
| Styringshierarki | ✅ |
| LED-kompatibel dimmer | ✅ |
| Leading/trailing edge oversikt | ✅ *VERIFISER norsk praksis |
| Minimum last / flimmer | ✅ → L5 |
| PIR = bevegelse, tidsforsinkelse | ✅ |
| PIR kontor — stille person | ✅ |
| Skumring = lux-grense omgivelse | ✅ |
| PIR + skumring kombi utendørs | ✅ Carport-scenario |
| Trappeautomat = tid etter trykk | ✅ |
| DALI/KNX distraktor | ✅ |
| Kryssbryter → kretsskjema | ✅ Modulgrense |

**Resultat: PASS**

---

### 7.7 Feilsøking (L5)

| Element | Vurdering |
|---------|-----------|
| Rekkefølge: spenning → bryter → dimmer → armatur | ✅ |
| LED: driver, dimmer, kobling, 12 V polaritet | ✅ |
| Flimmer: dimmer, kobling, min last | ✅ |
| Lysstoff: rør, starter, driver | ✅ |
| RCD: fukt, IP, isolasjon | ✅ → verneutstyr/måling |
| Isolér dimmer med direkte test | ✅ Sterk praksis |
| Bytt armatur som diagnose | ✅ |
| Måling deferred | ✅ Modulgrense |

**Resultat: PASS**

---

### 7.8 Modulgrenser (L1–L6, spesielt L6)

| Grense | Vurdering |
|--------|-----------|
| `vekselstrom-effekt` — P, Ib, cos φ, kWh | ✅ L6-tabell + L3/L6 peker |
| `installasjon` — B16, Iz, kabel | ✅ L6-tabell |
| `kretsskjemaer-symboler` — bryter/lampe | ✅ L4, L6 |
| `maaling-feilsoking` — multimeter, luxmeter | ✅ L1, L5, L6 |
| DALI/KNX/Modbus | ✅ Utenfor pensum |
| DIALux/luxpunkt | ✅ Utenfor pensum |
| Nødlys full dimensjonering | ✅ Kun referanse 400-7-713 |

**Resultat: PASS** — **sterkeste modulgrep** sammen med L4 styring.

---

## 8. Duplikatkontroll

| Sjekk | Resultat | Merknad |
|-------|:--------:|---------|
| Phase 1 `effekt-energi` | **Delvis** | Watt ≠ lys — P2 eier lm/lx |
| Phase 1 `inntak-kurser` | **Komplementær** | P1 kurser · P2 armaturvalg |
| `vekselstrom-effekt` L3 K06 LED/glød | **Overlapp** | **P1-6** |
| `vekselstrom-effekt` Ib-sum | **Overlapp** | **P1-7** — peker riktig |
| `kretsskjemaer-symboler` | **Unngått** | Konsekvent deferral |
| `maaling-feilsoking` | **Unngått*** | Lux **betydning** her · **prosedyre** der |
| `installasjon` / vern | **Unngått*** | Sum W som modulgrense-eksempel |
| CONTENT_ARCHITECTURE T14 DALI | **Avvik** | **P1-1** |

---

## 9. ⚠️ [VERIFISER] — status (utvalg)

| # | Sted | Påstand | Status | Anbefaling |
|---|------|---------|--------|------------|
| V1 | Header | NS 8200 gjeldende utgave | **Åpen** | **P1-3** |
| V2 | L1 | NEK 400-7-715 relevans ELE3030 | **Åpen** | Bekreft pensum |
| V3 | L1 | Ra 80+ minimum | **Åpen** | EU/NEK praksis |
| V4 | L1 | Halogen 600 lm / 50 W | **OK** | Typisk GU10 — **P1-5** |
| V5 | L2 | LED lm/W, levetid L70 | **Åpen** | Produsentdata |
| V6 | L2 | IPX4 dusj, sone 1/2 | **Åpen** | **P1-8** NEK 400-7-701 |
| V7 | L3 | Hele lux-tabell | **Åpen** | **P1-3** — kritisk for quiz |
| V8 | L3 | UGR/blending kontor | **Åpen** | Intro OK |
| V9 | L4 | Trailing edge LED Norge | **OK** | Generell praksis |
| V10 | L4 | IP65 carport | **OK** | Utendørs |
| V11 | L5 | Dimmer 40–400 W min | **Åpen** | **P1-10** |
| V12 | L6 | Nødlys egen norm | **OK** | Modulgrense |

**26 markeringer totalt** — høyere enn Kretsskjema (12), lavere enn Vekselstrøm (22) — passende for **norm-tung** modul **uten regning**.

---

## 10. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `lys-grunnbegreper` | 9,0 | 10 | 9,5 | **PASS** |
| L2 `lyskilder` | 8,0 | 9,5 | 9,0 | **PASS*** |
| L3 `plassering-dimensjonering` | 8,0 | 9,5 | 9,0 | **PASS*** |
| L4 `styring-belysning` | 9,0 | 10 | 9,5 | **PASS** |
| L5 `feilsoking-belysning` | 8,5 | 9,5 | 9,0 | **PASS*** |
| L6 `eksamen-feil-belysning` | 9,0 | 10 | 9,5 | **PASS** |

*\*P1-funn — rettes i v1.0.1. Ingen leksjon blokkerer quiz alene.*

**Sterkeste leksjoner:** L1 (lm/lx/K/Ra-språk), L4 (PIR/skumring/trappe/dimmer), L6 (sjekkliste + modulgrense)  
**Svakeste leksjoner:** L2 (lm/W-tabell inkonsistens), L3 (lux-tabell uverifisert)

---

## 11. ELE3030-relevans (detalj)

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| lm vs. lux distraktor | 10/10 | L1, L6 — klassiker |
| Watt ≠ lysstyrke | 10/10 | Gjennomgående |
| Kelvin / Ra valg | 9/10 | L1, L3 — *VERIFISER |
| LED vs. halogen K06 | 9/10 | L2 — *P1-4/P1-6 overlapp VS |
| Lux per romtype | 9/10 | L3 — *P1-3 tabell |
| PIR / skumring / trappe | 10/10 | L4 — **kjerne** |
| Dimmer + LED feilsøking | 10/10 | L5 |
| Modulgrense L6 | 10/10 | Matcher pipeline |
| Ingen DALI/DIALux | 10/10 | Modulheader |
| Montør-scenarioer | 9,5/10 | Stue, kjøkken, carport, kontor |

**Gjennomsnitt ELE3030-relevans: 9,4 / 10**

---

## 12. Pedagogikk og progresjon

| Leksjon | Progresjon | Vurdering |
|---------|------------|-----------|
| L1 | Fotometrisk språk | ✅ Fundament for L2–L6 |
| L2 | Teknologi + lm/W | ✅ K06 bro |
| L3 | Rom + plassering | ✅ K05 praksis |
| L4 | Styring + energi | ✅ K06 produkt |
| L5 | Feilsøking | ✅ Symptom→årsak |
| L6 | Integrasjon | ✅ Sjekkliste |

**Sprint-format:** Alle 10 seksjoner tilstede i alle 6 leksjoner — **konsistent** med Vekselstrøm/Kretsskjema/Verneutstyr-pipeline.

**Lærling-språk:** Montør-scenario-tungt, lite ingeniør-jargon — **PASS**. Unntak: **UGR**, **L70**, **trailing edge** — introdusert med kontekst.

**Sterkeste pedagogiske grep:** L1 lm/lx-skille · L3 generell+arbeidsbelysning · L4 PIR≠skumring≠trappe · L6 modulgrense-tabell · DALI konsekvent distraktor.

---

## 13. Anbefalt workflow

1. Rett **P1-1** (CONTENT_ARCHITECTURE T14 → 6 leksjoner, fjern DALI-dybde)
2. Rett **P1-2** (COMPETENCY_MAPPING K05/K06/K08)
3. Lukk **P1-3** (lux-tabell mot NS 8200 / NEK 400-7-715)
4. Harmoniser **P1-4/P1-5** (lm/W tabell + halogen-eksempel)
5. Merk **P1-6/P1-7** i quiz-designguide
6. Lukk **P1-8/P1-9/P1-10** ved v1.0.1
7. Kosmetikk **P2-1/P2-5**
8. Publiser **THEORY_BELYSNING_CORRECTIONS.md** → **v1.0.1**
9. Start **QUIZ_DRAFT_BELYSNING.md**

---

## 14. Konklusjon

| | |
|---|---|
| **P0** | **0** |
| **P1** | **10** |
| **P2** | **5** |
| **Faglig score (snitt)** | **8,5 / 10** |
| **ELE3030-relevans (snitt)** | **9,4 / 10** |
| **Pedagogisk kvalitet (snitt)** | **9,0 / 10** |
| **Quiz-klarhet** | **Ja** — med P1 parallelt i v1.0.1 |
| **Sterkeste områder** | L1 lm/lx/K/Ra, L4 styring (PIR/skumring/trappe/dimmer), L6 modulgrense, DALI/DIALux-ekskludering, montør-scenarioer, feilsøkingsrekkefølge L5 |
| **Svakeste områder** | Lux-tabell uverifisert (26× VERIFISER), COMPETENCY_MAPPING-avvik, lm/W inkonsistens halogen/lysstoff, overlap vekselstrøm K06, arkitektur T14 vs. 6-leksjons sprint |

**Anbefaling: KLAR FOR QUIZ** — 0 P0, på linje med Vekselstrøm/Kretsskjema/Verneutstyr-review. P1 adresseres i **THEORY_BELYSNING_CORRECTIONS.md** (v1.0.1) parallelt med quiz, slik at mikroleksjoner **låser lux-verdier** og **ikke dupliserer** `vekselstrom-effekt`-stems om lm/W/Ib.

---

## Referanser

- [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.0
- [THEORY_VEKSELSTROM_REVIEW.md](./THEORY_VEKSELSTROM_REVIEW.md)
- [THEORY_KRETSSKJEMA_REVIEW.md](./THEORY_KRETSSKJEMA_REVIEW.md)
- [THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md)
- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T14
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) — K06 belysning
