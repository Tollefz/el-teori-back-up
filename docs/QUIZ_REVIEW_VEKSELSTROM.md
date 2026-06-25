# El-Teori — Quiz-review Vekselstrøm og effekt (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-import)  
**Kilde:** [QUIZ_DRAFT_VEKSELSTROM.md](./QUIZ_DRAFT_VEKSELSTROM.md) v1.0.0  
**Teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1 · [THEORY_VEKSELSTROM_CORRECTIONS.md](./THEORY_VEKSELSTROM_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit og forklaring stemmer med teori v1.0.1 og ELE3030-nivå |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Duplikat** | Unngår Phase 1 intro, NEK Iz-tabell, jording Zs, vern B/C/Im-dybde, måling CAT/prosedyre, kretsskjema |
| **Scenario-realisme** | Montør-/garasje-/tavle-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer |
| **K05 / K06** | Dimensjonering/AC-regning (K05) · energi/η/K06-valg (K06) — korrekt tagget |
| **ELE3030** | Autentisk teoriprøveformat — regning, enheter, klassiske feil |
| **Modulgrenser** | AC-effekt, √3, cos φ — ikke transformator, star-delta, kompleks Z, kondensatorbank |
| **Svarfordeling** | Balansert A/B/C/D uten systematisk posisjonsbias |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for forklaringer/seed |
| **REVIEW** | Faglig hovedsakelig OK — krever omskriving/presisering før import |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| **Totalt spørsmål** | 40 |
| **PASS** | **39 (97,5 %)** |
| **REVIEW** | **1 (2,5 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **9,1 / 10** |
| Scenario-spørsmål | 28 (70 %) — over 50 % krav ✅ |
| K05 + K06 (faktisk tag) | **35 + 5 = 40** ✅ |
| Fasit i spørsmålstekst korrekt | 40 / 40 ✅ |
| Fasitnøkkel vs. brødtekst | 40 / 40 ✅ |
| Modulnivå REVIEW | 1 (R-K06-META — header) |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `strom-spenning-effekt` (7) | 7 | 0 | 0 | 9,2 |
| L2 `ohms-lov-praksis` (7) | 7 | 0 | 0 | 9,1 |
| L3 `effekt-energi-virkningsgrad` (7) | 6 | 1 | 0 | 8,8 |
| L4 `enfase-trefase` (7) | 7 | 0 | 0 | 9,2 |
| L5 `cos-fi-reaktiv-effekt` (6) | 6 | 0 | 0 | 9,0 |
| L6 `eksamen-feil` (6) | 6 | 0 | 0 | 9,3 |

### Samlet anbefaling

**Status: IMPORTERBAR ETTER 1 REVIEW — 39 PASS · 1 REVIEW · 0 REJECT.**

Quizsettet er **sterkt på RMS/spenningsfall**, **R = U²/P-modellen**, **Ib med cos φ**, **√3 trefase**, **η vs. K06** og **L6 modulgrense-distraktorer**. Modulgrenser mot Phase 1, NEK, Jording, Vern, Måling og Kretsskjema er **bevisst håndtert**. Hovedsvakhet: **VS20 nær Phase 1-duplikat** og **header oppgir feil K06-antall** (kosmetisk).

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 7+7+7+7+6+6 | 7+7+7+7+6+6 | ✅ |
| Scenario-andel | ≥ 50 % | 70 % | ✅ |
| K05 + K06 | Ja | 35 + 5 (tag) | ✅ |
| Fasit korrekt (spørsmålstekst) | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Unngå P1-duplikat | Ja | 1 nær overlap (VS20) | ⚠️ |
| Unngå NEK 400-duplikat | Ja | Iz kun distraktor (VS05, VS36) | ✅ |
| Unngå Jording-duplikat | Ja | Zs/N–PE kun distraktor | ✅ |
| Unngå Vern-duplikat | Ja | In/Ib-sammenligning, ikke B/C/Im | ✅ |
| Unngå Måling-duplikat | Ja | RMS/spenningsfall vinklet regning | ✅ |
| Unngå Kretsskjema-duplikat | Ja | Enlinje kun distraktor (VS36) | ✅ |
| Realistiske scenarioer | Ja | 40 / 40 | ✅ |
| Plausible distraktorer | Ja | 40 / 40 | ✅ |
| ELE3030-relevans | Høy | 40 / 40 | ✅ |
| Modulgrenser | Ja | VS40 avviser transformator/star-delta | ✅ |
| Svarfordeling balansert | ~10 per bokstav | 10 / 10 / 10 / 10 | ✅ |

---

## 4. Modulnivå — REVIEW (R-K06-META)

### R-K06-META — Header vs. faktisk K06-telling

| | Header (linje 23) | Faktisk i spørsmålstekst (tag) |
|---|:-----------------:|:------------------------------:|
| **K05** | 26 | **35** |
| **K06** | 14 | **5** (VS16, VS17, VS18, VS20, VS21) |

**Problem:** Header sier **K06 = 14** — faktisk er **5 spørsmål** tagget K06 (alle i L3). Per-spørsmål-tags er **konsistente**; feilen er kun i **metadata-linje 23**.

**Konsekvens:** Kosmetisk — blokkerer ikke import hvis seed leser `**Kompetansemål:**` per spørsmål. **K06-dekning** er konsentrert i L3 (5/7) — i tråd med teori («K06 delvis»).

**Anbefaling:** Oppdater header til **K05 = 35 · K06 = 5** ved neste quiz-versjon. **Blokkerer ikke 39 PASS.**

---

## 5. REVIEW-spørsmål (1)

### VS20 — Effekt vs. energi (L3)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — A er riktig |
| **Problem** | Nær **duplikat av Phase 1 `effekt-energi` Q11** («Effekt måles i Watt» / W vs Wh-kontrast). VS20 spør samme **W vs kWh**-skille uten scenario eller regnetall |
| **ELE3030** | Relevant enhetssjekk — men **tynn merverdi** etter Phase 1 for brukere som nettopp fullførte P1 |
| **Distraktorer** | OK — B/C/D er klassiske feller |
| **Flere riktige** | Nei |
| **Anbefaling** | Erstatt med **scenario** (f.eks. «bereder 3 kW, 2 h/dag — hva er kWh?» uten identisk P1 Q10-stem) eller slå sammen med VS16-type regning. Behold **K06**-tag |

---

## 6. REJECT-spørsmål (0)

Ingen spørsmål har **feil fasit** i spørsmålstekst eller **ufixbar tvetydighet**. Alle 40 er teknisk korrekte (verifisert regning nedenfor).

---

## 7. Duplikatkontroll

### Phase 1

| P1-tema | Phase 2-vinkel | Status |
|---------|----------------|:------:|
| `elektriske-storrelser` — 230 V, AC, enheter | VS01/03/06 — **RMS, periode, AC/DC felt** | ✅ |
| `ohms-lov` — U = IR, R = 23 Ω | VS09/13 — **spenningsfall, R = U²/P** | ✅ |
| `effekt-energi` — P = UI, kWh, sum kurs | VS15/16/19/39 — **cos φ i Ib, garasje/kjøkken, ikke 2370 W stue** | ✅ |
| `effekt-energi` Q11 — W vs Wh | **VS20** — nær recall-duplikat | ⚠️ REVIEW |
| `effekt-energi` Q10 — E = P × t | VS16 — **2,5 kW × 2 h** (andre tall) | ✅ |
| `serie-parallell` | VS12 — **parallell stikk feltforståelse** | ✅ |

**Konklusjon:** Ingen direkte stem-duplikat unntatt **VS20**. Phase 2 tester **dybde** (spenningsfall, √3, cos φ) som spesifisert i teori v1.0.1.

### NEK 400-modulen

| NEK-tema | Vekselstrøm-unngåelse | Status |
|----------|----------------------|:------:|
| Iz-tabelloppslag | VS05/36 — **Ib-regning**; Iz kun distraktor | ✅ |
| Iz ≥ In ≥ Ib full sjekk | VS19/24/35 — **Ib vs. In oversikt**, ikke kabeltype | ✅ |
| 5000 W / B20 brudd | VS24 — **kun I-beregning**; NEK tester **In < Ib** | ✅ |

### Jording-modulen

| Jording-tema | Vekselstrøm-håndtering | Status |
|--------------|------------------------|:------:|
| Zs-beregning | Distraktor VS10-D, VS37-A/C/D | ✅ |
| Løs nøytral / N–PE | VS08-C — **avvist**; henvisning jording | ✅ |
| PEN/TT-dybde | Ikke testet | ✅ |

### Vern-modulen

| Vern-tema | Vekselstrøm-håndtering | Status |
|-----------|------------------------|:------:|
| B/C/D karakteristikk | Ikke testet | ✅ |
| In vs. Ib | VS02/05/15/19/35/39 — **strømregning**, ikke vernvalg | ✅ |
| B13 som typisk vern | VS02-B — **distraktor** (teori fjernet B13 fra typisk liste) | ✅ |
| Selektivitet / RCD | Ikke testet | ✅ |

### Måling-modulen

| Måling-tema | Vekselstrøm-håndtering | Status |
|-------------|------------------------|:------:|
| AC vs. DC modus / CAT | VS01 — **RMS-forklaring**, ikke prosedyre | ✅ |
| Mål under last | VS10 — **diagnose-vinkel** («hva burde gjort»); Måling eier instrument/prosedyre | ✅ |
| L–N vs. L–L valg | VS26 — **spenning for beregning**, ikke målemetode | ✅ |
| N–PE / løs nøytral | VS08-C — distraktor | ✅ |

**VS10 spesialkontroll:** Overlapper **eliminasjonslogikk** med Måling (spenningsfall under last), men quiz vinkler **feilsøkingskonklusjon** (målt uten last) — i tråd med THEORY_VEKSELSTROM_CORRECTIONS **P1-5 modulgrense**. **PASS** — ikke REVIEW.

### Kretsskjema-modulen

| Kretsskjema-tema | Vekselstrøm-håndtering | Status |
|------------------|------------------------|:------:|
| Enlinjeskjema | VS36-D — **distraktor** i sjekkliste | ✅ |
| Kursidentitet via skjema | Ikke testet | ✅ |

### Intern repetisjon (modul)

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| 11 kW komfyr trefase | VS22, VS23 | ✅ Regning + feilidentifikasjon |
| Garasje spenningsfall / Ib | VS08, VS15 | ✅ L2 Ohm vs. L3 sum cos φ |
| 2300 W ovn / R = 23 Ω | VS09, VS30 | ✅ Spenningsfall vs. cos φ-sammenligning |
| 3000 W bereder | VS04, VS39 | ✅ P-beregning vs. sum på kurs |
| 1500 W ventilator cos 0,8 | VS29 | ✅ Teori L5-praktisk — bevisst align |
| RMS | VS01, VS07 | ✅ Scenario + anvendt |

---

## 8. Spesialkontroll

### L1 — RMS og AC-grunnlag (VS01–VS07)

| ID | Faglig | Modulgrense | Status |
|----|--------|-------------|:------:|
| VS01 | 228 V RMS vs. 325 V topp — korrekt | Måling = modus; VS = RMS i regning | **PASS** |
| VS02 | 2750/230 = 12,0 A — korrekt | Ikke Iz-tabell | **PASS** |
| VS03 | AC/DC felt — korrekt | Ikke P1 «hva er volt» | **PASS** |
| VS04 | 228×12 = 2736 W — korrekt | cos φ = 1 resistiv | **PASS** |
| VS05 | 2000/230 = 8,7 A — korrekt | Ib vs. In oversikt | **PASS** |
| VS06 | T = 0,02 s — korrekt | Hz vs. A-felle | **PASS** |
| VS07 | P ≈ U×I RMS — korrekt | Toppspensning avvist (B) | **PASS** |

### L2 — Ohm og spenningsfall (VS08–VS14)

| ID | Faglig | Modulgrense | Status |
|----|--------|-------------|:------:|
| VS08 | R = 17,6 Ω · spenningsfall — korrekt | Ikke P1 2000 W/205 V | **PASS** |
| VS09 | I = 9,1 A · P = 1910 W — korrekt | Fast R fra merkeplate (P1-7) | **PASS** |
| VS10 | Mål under last — korrekt | Zs distraktor | **PASS** |
| VS11 | I = U/R høy · vern løser — korrekt | Ik/Zs utenfor | **PASS** |
| VS12 | Parallell stikk — korrekt | Feltforståelse | **PASS** |
| VS13 | R = U²/P — korrekt | Phase 2-modell | **PASS** |
| VS14 | Lavere U → lavere P — korrekt | cos φ irrelevant (D distraktor) | **PASS** |

### L3 — Energi, η, K06 (VS15–VS21)

| ID | Faglig | K06 | Status |
|----|--------|:---:|--------|
| VS15 | Ib ≈ 11,0 A — korrekt | K05 | **PASS** |
| VS16 | 5 kWh/dag — korrekt | K06 | **PASS** |
| VS17 | 375 W ut — korrekt | K06 | **PASS** |
| VS18 | LED vs. glød K06 — korrekt | K06 | **PASS** |
| VS19 | 17,8 A · margin — korrekt; C er falsk distraktor | K05 | **PASS** |
| VS20 | W vs kWh — korrekt | K06 | **REVIEW** (P1-nær) |
| VS21 | η = P_ut/P_in — korrekt | K06 | **PASS** |

**VS19 tvetydighetskontroll:** C sier «akkurat på grensen» ved 17,8 A på B20 (20 A) — **faktisk feil** (margin ≈ 2,2 A). Kun D er forsvarlig. **Ingen tvetydighet.**

### L4 — Enfase/trefase (VS22–VS28)

| ID | Faglig | Modulgrense | Status |
|----|--------|-------------|:------:|
| VS22 | 15,9 A trefase — korrekt | √3 = 1,73 | **PASS** |
| VS23 | Feil 230 V — korrekt | Klassisk ELE3030-feil | **PASS** |
| VS24 | 21,7 A enfase — korrekt | NEK tester In<Ib; VS tester I | **PASS** |
| VS25 | 13 A vs. 4,3 A — korrekt | Sammenligning | **PASS** |
| VS26 | L–N 230 V stikk — korrekt | N–PE = Måling | **PASS** |
| VS27 | P = √3×U×I×cos φ — korrekt | Ikke transformator | **PASS** |
| VS28 | √3 ≈ 1,73 — korrekt | 1,41 = √2 distraktor | **PASS** |

### L5 — Cos φ og reaktiv effekt (VS29–VS34)

| ID | Faglig | Modulgrense | Status |
|----|--------|-------------|:------:|
| VS29 | 8,2 A — korrekt | Ikke kondensatorbank | **PASS** |
| VS30 | Motor høyere I — korrekt | Ikke motorteori | **PASS** |
| VS31 | cos φ ≈ 0,87 — korrekt | S = 2300 VA | **PASS** |
| VS32 | Ib undervurdert — korrekt | cos φ = 1 antatt feil | **PASS** |
| VS33 | S = U×I — korrekt | W vs VA | **PASS** |
| VS34 | kWh på P — korrekt | Q vs kWh | **PASS** |

### L6 — Eksamen og modulgrense (VS35–VS40)

| ID | Faglig | Modulgrense | Status |
|----|--------|-------------|:------:|
| VS35 | 9,4 A · B16 OK — korrekt | Inrush nevnt utenfor | **PASS** |
| VS36 | AC/DC steg 1 — korrekt | Iz/enlinje distraktor | **PASS** |
| VS37 | Zs → jording/vern — korrekt | Modulgrense-spørsmål | **PASS** |
| VS38 | cos φ ≈ 1 mål — korrekt | cos φ = 0 distraktor | **PASS** |
| VS39 | 21,7 A over B16 — korrekt | Sum på kurs | **PASS** |
| VS40 | Transformator utenfor — korrekt | Scope L6 | **PASS** |

---

## 9. Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Fasit korrekt | **40 / 40** | Regning verifisert (vedlegg §11) |
| 2. Ett riktig svar | **40 / 40** | VS19: C er bevisst falsk |
| 3. Ingen tvetydighet | **40 / 40** | Ingen dual-defensible funnet |
| 4. Ingen duplikat | **39 / 40** | VS20 nær P1 Q11 |
| 5. Realistiske scenarioer | **40 / 40** | Garasje, bad, kjøkken, verksted |
| 6. Plausible distraktorer | **40 / 40** | 230 vs 400, cos φ = 1, √3 glemt |
| 7. ELE3030-relevans | **40 / 40** | Regning + enhetssjekk + feil |
| 8. K05/K06-dekning | **40 / 40** | K06 konsentrert L3 (5) — header feil |
| 9. Svarfordeling | **40 / 40** | 10/10/10/10 — stemmer med header |

---

## 10. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | K | Status | Merknad |
|----|---------|------|:-----:|---|:------:|---------|
| VS01 | L1 | scenario | B | K05 | **PASS** | RMS vs. topp |
| VS02 | L1 | scenario | C | K05 | **PASS** | Speilovn 2750 W |
| VS03 | L1 | scenario | D | K05 | **PASS** | AC/DC felt |
| VS04 | L1 | scenario | A | K05 | **PASS** | P = U×I målt |
| VS05 | L1 | scenario | B | K05 | **PASS** | 2 kW varmefolie B16 |
| VS06 | L1 | anvendt | C | K05 | **PASS** | T = 0,02 s |
| VS07 | L1 | anvendt | D | K05 | **PASS** | RMS resistiv |
| VS08 | L2 | scenario | A | K05 | **PASS** | Garasje spenningsfall |
| VS09 | L2 | scenario | B | K05 | **PASS** | R = 23 Ω fast |
| VS10 | L2 | scenario | C | K05 | **PASS** | Mål under last |
| VS11 | L2 | scenario | D | K05 | **PASS** | Lav R → høy I |
| VS12 | L2 | scenario | A | K05 | **PASS** | Parallell stikk |
| VS13 | L2 | anvendt | B | K05 | **PASS** | R = U²/P |
| VS14 | L2 | anvendt | C | K05 | **PASS** | U↓ → P↓ |
| VS15 | L3 | scenario | D | K05 | **PASS** | Ib cos φ garasje |
| VS16 | L3 | scenario | A | K06 | **PASS** | kWh regning |
| VS17 | L3 | scenario | B | K06 | **PASS** | Motor η |
| VS18 | L3 | scenario | C | K06 | **PASS** | K06 LED |
| VS19 | L3 | scenario | D | K05 | **PASS** | Kjøkken B20 margin |
| VS20 | L3 | anvendt | A | K06 | **REVIEW** | Nær P1 Q11 |
| VS21 | L3 | anvendt | B | K06 | **PASS** | η definisjon |
| VS22 | L4 | scenario | C | K05 | **PASS** | 11 kW √3 |
| VS23 | L4 | scenario | D | K05 | **PASS** | Feil 230 V |
| VS24 | L4 | scenario | A | K05 | **PASS** | Enfase 5000 W |
| VS25 | L4 | scenario | B | K05 | **PASS** | Enfase vs trefase I |
| VS26 | L4 | scenario | C | K05 | **PASS** | Stikk L–N |
| VS27 | L4 | anvendt | D | K05 | **PASS** | Trefase P-formel |
| VS28 | L4 | anvendt | A | K05 | **PASS** | √3 ≈ 1,73 |
| VS29 | L5 | scenario | B | K05 | **PASS** | cos φ 0,8 |
| VS30 | L5 | scenario | C | K05 | **PASS** | Ovn vs motor I |
| VS31 | L5 | scenario | D | K05 | **PASS** | cos φ fra måling |
| VS32 | L5 | scenario | A | K05 | **PASS** | cos φ undervurdert |
| VS33 | L5 | anvendt | B | K05 | **PASS** | S = U×I |
| VS34 | L5 | anvendt | C | K05 | **PASS** | Q vs kWh |
| VS35 | L6 | scenario | D | K05 | **PASS** | Kompressor trefase |
| VS36 | L6 | scenario | A | K05 | **PASS** | Sjekkliste steg 1 |
| VS37 | L6 | scenario | B | K05 | **PASS** | Zs modulgrense |
| VS38 | L6 | scenario | C | K05 | **PASS** | cos φ = 0 felle |
| VS39 | L6 | scenario | D | K05 | **PASS** | Sum over B16 |
| VS40 | L6 | anvendt | A | K05 | **PASS** | Scope star-delta |

---

## 11. Fasit verifikasjon (regning)

| ID | Beregning | Forventet | Stemmer |
|----|-----------|-----------|:-------:|
| VS02 | 2750/230 | 11,96 → **12,0 A** | ✅ |
| VS04 | 228×12 | **2736 W** | ✅ |
| VS05 | 2000/230 | **8,7 A** | ✅ |
| VS06 | 1/50 | **0,02 s** | ✅ |
| VS08 | 230²/3000; 218/17,6 | R≈17,6; I≈12,4 | ✅ |
| VS09 | 210/23; 210×9,1 | **9,1 A; 1910 W** | ✅ |
| VS15 | 2000/230 + 400/(230×0,85) + 60/230 | **≈11,0 A** | ✅ |
| VS16 | 2,5×2 | **5 kWh** | ✅ |
| VS17 | 0,75×500 | **375 W** | ✅ |
| VS19 | 4100/230 | **17,8 A** | ✅ |
| VS22 | 11000/(1,73×400) | **15,9 A** | ✅ |
| VS24 | 5000/230 | **21,7 A** | ✅ |
| VS25 | 3000/230; 3000/(1,73×400) | **13,0; 4,3 A** | ✅ |
| VS29 | 1500/(230×0,8) | **8,2 A** | ✅ |
| VS30 | 2300/230; 2300/(230×0,75) | **10,0; 13,3 A** | ✅ |
| VS31 | 2000/2300 | **0,87** | ✅ |
| VS32 | 4000/230; 4000/(230×0,85) | **17,4; 20,5 A** | ✅ |
| VS35 | 5500/(1,73×400×0,85) | **9,4 A** | ✅ |
| VS39 | 5000/230 | **21,7 A** | ✅ |

Kompakt fasitnøkkel (vedlegg linje 826–867) validert mot `**Riktig svar:**` i hvert spørsmål — **0 avvik**.

| Faktisk fordeling | A | B | C | D |
|-----------------|:--:|:-:|:-:|:-:|
| Spørsmålstekst | **10** | **10** | **10** | **10** |
| Header | 10 | 10 | 10 | 10 | ✅ |

---

## 12. Anbefalt workflow

1. **Omskriv VS20** — scenario-basert W/kWh eller slå med VS16 (unngå P1 Q11-duplikat)
2. **Oppdater header** — K05 = 35 · K06 = 5 (R-K06-META)
3. QUIZ_EXPLANATIONS_VEKSELSTROM (når opprettet)
4. Pedagogisk audit → seed for `vekselstrom-effekt`

---

## 13. Konklusjon

| | |
|---|---|
| **PASS** | **39 / 40** |
| **REVIEW** | **1** (VS20) |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Nesten nådd** — 1 lett REVIEW |
| **Sterkeste områder** | VS08/09 spenningsfall, VS15 cos φ Ib, VS22/23 √3, VS37 modulgrense, fasitfordeling |
| **Svakeste områder** | VS20 P1-nær recall; header K06-telling |

**Anbefaling: IMPORTERBAR ETTER 1 REVIEW** — quizsettet oppfyller audit-kriterier med én unntak. Modulgrenser mot Phase 1, NEK, Jording, Vern, Måling og Kretsskjema er verifisert. Spesialkontroll L2 (spenningsfall), L3 (η/K06), L5 (cos φ) og L6 (integrasjon): **ingen REJECT**.

**Godkjent for videre produksjon:** 2026-06-14 *(etter VS20-korreksjon)*

---

## Referanser

- [QUIZ_DRAFT_VEKSELSTROM.md](./QUIZ_DRAFT_VEKSELSTROM.md) v1.0.0
- [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1
- [THEORY_VEKSELSTROM_CORRECTIONS.md](./THEORY_VEKSELSTROM_CORRECTIONS.md)
- [QUIZ_REVIEW_VERN.md](./QUIZ_REVIEW_VERN.md) (metode)
- [QUIZ_REVIEW_MAALING.md](./QUIZ_REVIEW_MAALING.md) (metode)
- [QUIZ_REVIEW_KRETSSKJEMA.md](./QUIZ_REVIEW_KRETSSKJEMA.md) (metode)
