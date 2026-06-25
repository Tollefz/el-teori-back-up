# El-Teori — Pedagogisk review Vekselstrøm mikroleksjoner (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_VEKSELSTROM_V1.md](./QUIZ_EXPLANATIONS_VEKSELSTROM_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_VEKSELSTROM_v2.md](./QUIZ_REVIEW_VEKSELSTROM_v2.md) v2.0.0

**Scope:** Pedagogisk audit av 40 mikroleksjoner (9 seksjoner). Ingen SQL-endringer. Ingen omskriving.

**Audit-script:** `scripts/audit_pedagogical_vekselstrom.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **40** |
| **PASS** | **37** |
| **REVIEW** | **3** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **9,6 / 10** |
| Gjennomsnitt ordtelling (§2–8) | **~291 ord** |
| Min ordtelling (§2–8) | **181 ord** (VS18) |
| Spørsmål under 200 ord (§2–8) | **2** (VS18, VS28) |
| Bokstavreferanser (A/B/C/D) i brødtekst | **0** |
| Generisk distraktor-avslutning (§6) | **0** |
| Identiske Vern-style boilerplate-setninger | **0** |
| §7 Huskeregel tilstede | **39 / 40** |
| §8 Hvordan tenke tilstede | **39 / 40** |

### Samlet anbefaling

**Status: REVIEW — IKKE IMPORTKLAR**

Mikroleksjonspakken er pedagogisk sterk og unngår Verns hovedproblem (generisk §6), men **3 av 40** oppfyller ikke fullstendig minstekrav: **VS07** mangler §7 og §8; **VS18** og **VS28** er under 200 ord i §2–8. Mål **40 PASS · 0 REVIEW · 0 REJECT** er **ikke nådd**. Etter utbedring av disse tre forventes **SAFE TO GENERATE SEED**.

---

## Klassifiseringskriterier

| Status | Betydning |
|--------|-----------|
| **PASS** | Alle 9 seksjoner tilstede, ≥200 ord pedagogisk innhold (§2–8), unike distraktor-forklaringer, montør-eksempel, eksamensrelevant |
| **REVIEW** | Strukturelt OK eller nesten OK, men én eller flere seksjoner trenger tillegg/omskriving før seed |
| **REJECT** | Mangler seksjoner, vesentlig under ordgrense, eller faglig feil som ville villedet lærlinger |

**Ordtelling:** Jording/Måling/Kretsskjema-pipeline bruker §2–8 som hovedmål (ikke kun §2–4+§6).

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 40/40 |
|---|---------|:-----:|
| 1 | Riktig svar (alternativtekst) | ✅ |
| 2 | Hvorfor riktig svar er riktig | ✅ |
| 3 | Hva konseptet betyr | ✅ |
| 4 | Praktisk eksempel | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Hvorfor de andre svarene er feil | ✅ |
| 7 | Huskeregel | ⚠️ **39/40** — VS07 mangler |
| 8 | Hvordan tenke på teoriprøven | ⚠️ **39/40** — VS07 mangler |
| 9 | Kobling til teori-leksjon | ✅ |

**Merknad:** VS07 hopper direkte fra §6 til §9. §6-innholdet er ellers komplett med tre unike distraktor-forklaringer.

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | **37 / 40** | L1/L2/L6 sterke scenarioer; VS07 strukturhull; VS18/VS28 for korte kjerne-seksjoner |
| 2 | Forklaringsdybde | **37 / 40** | Snitt ~291 ord; VS18 (181) og VS28 (182) under 200; L3/L4 snitt lavere enn L1/L2 |
| 3 | Praktiske elektriker-eksempler | **39 / 40** | Montør/lærling/eier i §4 — VS18 §4 har feltregning uten eksplisitt «montør»-ord |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 dekker ELE3030 / K05/K06 med elimineringssteg; L6 modulgrense korrekt |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6-forklaringer per alternativ — **ingen** Vern-style generisk avslutning |
| 6 | Huskeregler hjelper | **39 / 40** | VS07 mangler §7; øvrige korte og handlingsorienterte |
| 7 | Språk forståelig for lærlinger | **37 / 40** | Noe meta-språk («Phase 2», «modulgrense», «vern-modul») i §3/§8 — P2, ikke REVIEW alene |
| 8 | Repetisjon unngått | **38 / 40** | Bevisst tematisk repetisjon (cos φ, √3, 230 vs 400 V) — ikke copy-paste i §6 |

---

## Hovedfunn

### F1 — VS07: Mangler §7 og §8 (P1 struktur)

**Alvorlighet:** P1 (blokkerer PASS)

VS07 (`Hvilken påstand om resistiv AC-last…`) har full §2–§6 og §9, men **ingen Huskeregel** og **ingen Hvordan tenke på teoriprøven**. Innholdet i §2–§6 er pedagogisk solid (RMS, P = U × I for resistiv AC). Fix: legg til §7+§8 etter samme mal som VS01–VS06 — estimert 30–40 ord hver.

### F2 — VS18 og VS28: Under ordgrense (P1 dybde)

**Alvorlighet:** P1 (blokkerer PASS)

| ID | Ord §2–8 | Problem |
|----|:--------:|---------|
| **VS18** | 181 | K06 energieffektivitet — §2–§4 telegrafisk; §4 mangler montør/lærling-kontekst |
| **VS28** | 182 | √3 ≈ 1,73 — naturlig kort faktaspørsmål, men under 200-ordsgrensen |

Begge har full struktur (§1–§9), unike §6-forklaringer og gyldig §8. Fix: utvid §3 og §4 med 20–30 ord hver (VS18: montør rådgir eier; VS28: flere trefase-eksempler vs. √2).

### F3 — Ingen Vern-style §6-boilerplate (styrke)

**Alvorlighet:** N/A — positivt funn

0 forekomster av «Alternativet frister kandidater som har hørt regelen halvt…». Alle 40 spørsmål har **alternativtekst** i §6, ikke A/B/C/D.

---

## Sammenligning med Vern-review (læringspunkter)

| Vern-problem (17 REVIEW) | Vekselstrøm-status |
|--------------------------|:------------------:|
| Identisk generisk avslutning i §6 (51 forekomster) | ✅ **Ikke funnet** |
| Boilerplate §3/§4 (~28 spørsmål) | ✅ **Ikke funnet** |
| Inverterte spørsmål (§6 overskrift vs. innhold) | ✅ **VS37/VS40 håndtert korrekt** |

Vekselstrøm-pakken unngår hovedårsaken til Verns pedagogiske REVIEW. L6-spørsmål om modulgrense (VS37, VS40) og distraktor-eliminering (VS38) forklarer **hvorfor** hvert alternativ er feil i **oppgavens kontekst**.

---

## Boilerplate og repetisjon — rapport

### Generisk copy-paste (Vern P1-nivå)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| «Alternativet frister kandidater som har hørt regelen halvt…» | **0** | ✅ Ingen REVIEW-grunn |
| Identisk avslutning på alle tre distraktorer i §6 | **0** | ✅ |

### Strukturell mal (akseptabel — samme som Måling/Kretsskjema)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| «Slik eliminerer du feil svar:» i §8 | **39** | ✅ VS07 mangler §8 |
| «Hva kandidaten bør se etter / Ord som avslører / Distraktorer / Slik eliminerer» i §8 | **39** | ✅ Forventet pipeline-format |

### Meta-språk (P2 — kvalitetsheving, blokkerer ikke PASS)

| Frase / mønster | Forekomster | Eksempler |
|-----------------|:-----------:|-----------|
| «Phase 2» / «Phase 1» | **~8** | VS03, VS07, VS14, VS36 m.fl. |
| «jording-modul» / «vern-modul» | **5** | VS08, VS35, VS37, VS40 |
| «modulgrense» | **2** | VS37, VS40 |
| «5-stegs sjekkliste» | **1** | VS36 |
| «kretsskjema-modul» / «NEK/kabel-modul» | **2** | VS36 |

**Totalt meta/boilerplate-henvisninger:** ~**18** (kontekstuell modulgrense — pedagogisk forankret i L6). For ren ELE3030-tekst kan interne slug-navn erstattes ved v1.1 — kosmetisk.

### Bevisst tematisk repetisjon (pedagogisk forsterking)

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| P/U uten cos φ på motor | VS29, VS30, VS32, VS38 | ✅ Ulike scenarioer (vifte, blandet last, garasje, distraktor) |
| 230 V i stedet for 400 V (trefase) | VS22, VS23, VS35 | ✅ Komfyr → lærling-feil → kompressor |
| √3 vs √2 | VS01, VS28, VS22 | ✅ RMS-topp vs trefase — ulike kontekster |
| Ib-sum / margin mot In | VS15, VS19, VS39 | ✅ Garasje → kjøkken → tilleggslast |
| Spenningsfall vs lastfeil | VS08, VS09, VS14 | ✅ Garasje-kurs → merkeplate-R → U-fall |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **VS01** | L1 | 461 | RMS vs toppverdi — eier/lærling-dialog, dybde uten fluff |
| **VS03** | L1 | 440 | AC/DC-grense — solcelle + varmekabel samme dag |
| **VS12** | L2 | 430 | Parallell ovner — Ohm i praksis med feltrealisme |
| **VS02** | L1 | 428 | Speilovn 2750 W — Ib-regning og vern-nivå |
| **VS08** | L2 | 404 | Garasje spenningsfall — skiller installasjon fra lastfeil |
| **VS35** | L6 | 364 | Integrert trefase + cos φ + Ib vs In — ELE3030-nivå |
| **VS04** | L1 | 397 | Bereder cos φ = 1 — multimeter vs merkeplate |
| **VS13** | L2 | 387 | Merkeplate-R som arbeidsverktøy |

---

## Svakeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Status | Merknad |
|----|---------|:--------:|:------:|---------|
| **VS18** | L3 | 181 | **REVIEW** | Under 200 ord; §2–§4 for korte; utvid §3/§4 |
| **VS28** | L4 | 182 | **REVIEW** | Under 200 ord; √3-faktaspørsmål — utvid §3/§4 |
| **VS07** | L1 | 205 | **REVIEW** | Mangler §7+§8 — strukturhull |
| **VS30** | L5 | 205 | **PASS** | Kort men ≥200; cos φ sammenligning OK |
| **VS37** | L6 | 206 | **PASS** | Modulgrense Zs — effektiv, minimal fluff |
| **VS21** | L3 | 210 | **PASS** | η-definisjon — kort men tilstrekkelig |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt score | Snitt ord §2–8 |
|---------|:--------:|:----:|:------:|:-----------:|:--------------:|
| L1 `strom-spenning-effekt` | 7 | 6 | 1 | 9,6 | ~379 |
| L2 `ohms-lov-praksis` | 7 | 7 | 0 | 10,0 | ~378 |
| L3 `effekt-energi-virkningsgrad` | 7 | 6 | 1 | 9,1 | ~247 |
| L4 `enfase-trefase` | 7 | 6 | 1 | 9,1 | ~226 |
| L5 `cos-fi-reaktiv-effekt` | 6 | 6 | 0 | 10,0 | ~237 |
| L6 `eksamen-feil` | 6 | 6 | 0 | 10,0 | ~270 |

**Observasjon (P2):** L3 og L4 har lavere snittordtelling enn L1/L2 — tilsvarende mønster som [PEDAGOGICAL_REVIEW_MAALING.md](./PEDAGOGICAL_REVIEW_MAALING.md) O1. §5+§7+§8 kompenserer for de fleste; VS18/VS28 faller likevel under grensen.

---

## Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Ord §2–8 | Status | Merknad |
|----|---------|------|:--------:|:------:|---------|
| VS01 | L1 | scenario | 461 | **PASS** | RMS vs toppverdi — multimeter 228 V |
| VS02 | L1 | scenario | 428 | **PASS** | Speilovn 2750 W — B16 dimensjonering |
| VS03 | L1 | scenario | 440 | **PASS** | AC/DC samme dag — solcelle + varmekabel |
| VS04 | L1 | scenario | 397 | **PASS** | Bereder 3000 W — cos φ = 1 |
| VS05 | L1 | scenario | 385 | **PASS** | Varmefolie 2 kW — B16 margin |
| VS06 | L1 | anvendt | 337 | **PASS** | 50 Hz periode |
| VS07 | L1 | anvendt | 205 | **REVIEW** | Resistiv AC — **mangler §7+§8** |
| VS08 | L2 | scenario | 404 | **PASS** | Garasje spenningsfall 25 m 1,5 mm² |
| VS09 | L2 | scenario | 376 | **PASS** | Merkeplate-R vs målt U under last |
| VS10 | L2 | scenario | 322 | **PASS** | 230 V multimeter — ovn «må virke» |
| VS11 | L2 | scenario | 351 | **PASS** | R ≈ 0,2 Ω L–N — kortslutning |
| VS12 | L2 | scenario | 430 | **PASS** | To ovner parallell — total I |
| VS13 | L2 | anvendt | 387 | **PASS** | R fra merkeplate U²/P |
| VS14 | L2 | anvendt | 373 | **PASS** | Fast R — U-fall og P |
| VS15 | L3 | scenario | 360 | **PASS** | Garasje B16 — sum Ib blandet last |
| VS16 | L3 | scenario | 271 | **PASS** | Bereder kWh — P × t |
| VS17 | L3 | scenario | 214 | **PASS** | Motor η — P_ut fra P_in |
| VS18 | L3 | scenario | 181 | **REVIEW** | K06 LED vs glød — **under 200 ord** |
| VS19 | L3 | scenario | 268 | **PASS** | Kjøkken B20 — sum 4100 W, margin |
| VS20 | L3 | scenario | 222 | **PASS** | Panelovn 1,8 kW × 3,5 h → kWh |
| VS21 | L3 | anvendt | 210 | **PASS** | η = P_ut / P_in |
| VS22 | L4 | scenario | 243 | **PASS** | 11 kW komfyr trefase — I ≈ 15,9 A |
| VS23 | L4 | scenario | 261 | **PASS** | 11 kW / 230 — enfase-feil |
| VS24 | L4 | scenario | 211 | **PASS** | Enfase 5000 W — I-regning |
| VS25 | L4 | scenario | 215 | **PASS** | 3000 W enfase vs trefase |
| VS26 | L4 | scenario | 222 | **PASS** | Stikkontakt — L–N vs L–L |
| VS27 | L4 | anvendt | 247 | **PASS** | Trefase P-formel |
| VS28 | L4 | anvendt | 182 | **REVIEW** | √3 ≈ 1,73 — **under 200 ord** |
| VS29 | L5 | scenario | 233 | **PASS** | Vifte cos φ 0,8 — Ib ≈ 8,2 A |
| VS30 | L5 | scenario | 205 | **PASS** | Ovn + motor — cos φ sum |
| VS31 | L5 | scenario | 243 | **PASS** | Målt cos φ fra P, U, I |
| VS32 | L5 | scenario | 236 | **PASS** | Motor uten cos φ — undervurdering |
| VS33 | L5 | anvendt | 235 | **PASS** | S = U × I |
| VS34 | L5 | anvendt | 268 | **PASS** | Q vs kWh — strømregning |
| VS35 | L6 | scenario | 364 | **PASS** | Kompressor 5500 W 3~ — Ib vs B16 |
| VS36 | L6 | scenario | 217 | **PASS** | 5-stegs sjekkliste — steg 1 AC/DC |
| VS37 | L6 | scenario | 206 | **PASS** | Zs — modulgrense jording/vern |
| VS38 | L6 | scenario | 287 | **PASS** | cos φ = 0 distraktor — eliminer |
| VS39 | L6 | scenario | 237 | **PASS** | B16 sum 5000 W — over In |
| VS40 | L6 | anvendt | 310 | **PASS** | Tema utenfor modulen |

---

## Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Pedagogisk kvalitet | **37 / 40** | 3 REVIEW — ellers scenario-knyttet og tydelig |
| 2. Forklaringsdybde | **37 / 40** | Min 181 ord · snitt 291 · 2 under grense |
| 3. Praktiske eksempler | **39 / 40** | VS18 §4 uten montør-nøkkelord |
| 4. Eksamensrelevans | **40 / 40** | §5 + §8 eliminering · L6 modulgrense |
| 5. Feilalternativer | **40 / 40** | 0 generisk Vern-avslutning |
| 6. Huskeregler | **39 / 40** | VS07 mangler |
| 7. Språk lærlinger | **37 / 40** | Meta modulnavn P2 |
| 8. Repetisjon/boilerplate | **38 / 40** | Strukturmal §8 OK · 0 §6 copy-paste |

---

## Observasjoner (P2 — valgfri v1.1, blokkerer ikke PASS)

### O1 — L3/L4 lavere ordtelling enn L1/L2

| Metrikk | L1–L2 (VS01–VS14) | L3–L6 (VS15–VS40) |
|---------|:-----------------:|:-----------------:|
| Snitt ord §2–8 | ~379 | ~248 |
| Spørsmål under 220 ord | 0 | 12 |

Kjerne-seksjonene i L3/L4 er mer telegrafiske, men de fleste holder ≥200 ord totalt i §2–8. VS18 og VS28 er unntak.

### O2 — Meta-språk for lærlinger (~11 spørsmål berørt)

Interne modulnavn («vern-modul», «jording-modul», «Phase 2») hjelper app-kontekst i L6. For ren sensor-tekst: erstatt med «vern og jording» / «grunnleggende kurs».

### O3 — §8 elimineringsmal (39/40)

Alle unntatt VS07 har «Slik eliminerer du feil svar»-struktur — identisk **form**, unikt **innhold**. Samme praksis som Måling/Kretsskjema — akseptert som pipeline-standard.

---

## Styrker

- **100 % unike §6-distraktor-forklaringer** — ingen Vern P1-problem
- **Null A/B/C/D i brødtekst** — alternativtekst i §1 og §6
- **Sterk L1/L2** — RMS, Ib-regning, spenningsfall, Ohm i felt
- **L6 modulgrense** pedagogisk forankret (VS36–VS40) uten å eie Zs/Iz
- **Integrert ELE3030-scenario** i VS35 (trefase + cos φ + vern)
- **Quiz v1.0.1 VS20** reflektert korrekt (kWh-regning)

---

## Anbefalt workflow (før seed)

1. **VS07:** Legg til §7 Huskeregel + §8 Hvordan tenke (mal fra VS06)
2. **VS18:** Utvid §3/§4 med montør-rådgivning — mål ≥200 ord §2–8
3. **VS28:** Utvid §3/§4 med flere √3 vs √2-eksempler — mål ≥200 ord §2–8
4. Re-run: `node scripts/audit_pedagogical_vekselstrom.mjs`
5. Ved 40 PASS: seed via micro_lesson_builder (når tilgjengelig)

---

## Konklusjon

| | |
|---|---|
| **PASS** | **37 / 40** |
| **REVIEW** | **3** (VS07, VS18, VS28) |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Ikke nådd** |
| **Boilerplate-setninger (Vern-type)** | **0** |
| **Strukturell §8-mal** | **39** (VS07 mangler) |
| **Sterkeste** | VS01, VS03, VS12, VS02, VS08, VS35 |
| **Svakeste (REVIEW)** | VS18, VS28, VS07 |

**Anbefaling: REVIEW — utbedre VS07, VS18 og VS28 før seed.**

Etter disse tre tilleggene forventes pakken på nivå med Kretsskjema/Måling (**SAFE TO GENERATE SEED**).

**Audit fullført:** 2026-06-14

---

## Referanser

- [QUIZ_EXPLANATIONS_VEKSELSTROM_V1.md](./QUIZ_EXPLANATIONS_VEKSELSTROM_V1.md)
- [QUIZ_REVIEW_VEKSELSTROM_v2.md](./QUIZ_REVIEW_VEKSELSTROM_v2.md)
- [PEDAGOGICAL_REVIEW_KRETSSKJEMA.md](./PEDAGOGICAL_REVIEW_KRETSSKJEMA.md)
- [PEDAGOGICAL_REVIEW_MAALING.md](./PEDAGOGICAL_REVIEW_MAALING.md)
- [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md)
