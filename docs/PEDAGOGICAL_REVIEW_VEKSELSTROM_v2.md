# El-Teori — Pedagogisk review Vekselstrøm mikroleksjoner v2 (Phase 2)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md](./QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md) v2.0.0  
**Forrige review:** [PEDAGOGICAL_REVIEW_VEKSELSTROM.md](./PEDAGOGICAL_REVIEW_VEKSELSTROM.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_VEKSELSTROM_v2.md](./QUIZ_REVIEW_VEKSELSTROM_v2.md) v2.0.0

**Scope:** Re-audit etter utbedring av VS07, VS18 og VS28. Ingen SQL-endringer.

**Audit-script:** `scripts/audit_pedagogical_vekselstrom.mjs` (peker på V2)

---

## Oppsummering

| Metrikk | v1.0.0 | v2.0.0 |
|---------|:------:|:------:|
| Spørsmål reviewet | 40 | **40** |
| **PASS** | 37 | **40** |
| **REVIEW** | 3 | **0** |
| **REJECT** | 0 | **0** |
| Gjennomsnitt pedagogisk score | 9,6 / 10 | **10,0 / 10** |
| Gjennomsnitt ordtelling (§2–8) | ~291 ord | **~305 ord** |
| Min ordtelling (§2–8) | 181 ord (VS18) | **205 ord** (VS30) |
| Spørsmål under 200 ord (§2–8) | 2 | **0** |
| §7 Huskeregel tilstede | 39 / 40 | **40 / 40** |
| §8 Hvordan tenke tilstede | 39 / 40 | **40 / 40** |
| Generisk distraktor-avslutning (§6) | 0 | **0** |

### Samlet anbefaling

**Status: PASS — SAFE TO GENERATE SEED**

Alle 40 mikroleksjoner oppfyller 9-seksjonsformatet og pedagogiske minstekrav. Mål **40 PASS · 0 REVIEW · 0 REJECT** er **nådd**.

---

## Endringer v1 → v2

| ID | v1-problem | v2-fix | Ord §2–8 v1 → v2 |
|----|------------|--------|:----------------:|
| **VS07** | Manglet §7 og §8 | Lagt til Huskeregel + Hvordan tenke (resistiv AC, RMS) | 205 → **362** |
| **VS18** | 181 ord — tynt §2–§4 | Utvidet §2–§8 — K06 LED/glød, montør-rådgivning | 181 → **375** |
| **VS28** | 182 ord — tynt §2–§4 | Utvidet §2–§8 — √3 vs √2, trefase-eksempler | 182 → **373** |

**Uendret:** Riktig svar, alternativer, §6 distraktor-tekst, §9 teori-koblinger, øvrige 37 spørsmål.

---

## Klassifiseringskriterier

| Status | Betydning |
|--------|-----------|
| **PASS** | Alle 9 seksjoner tilstede, ≥200 ord pedagogisk innhold (§2–8), unike distraktor-forklaringer, montør-eksempel, eksamensrelevant |
| **REVIEW** | Strukturelt OK, men én eller flere seksjoner trenger omskriving før seed |
| **REJECT** | Mangler seksjoner, under ordgrense, eller faglig feil som ville villedet lærlinger |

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
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på teoriprøven | ✅ |
| 9 | Kobling til teori-leksjon | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | **40 / 40** | Scenario-knyttet forklaring; VS07/18/28 utbedret |
| 2 | Forklaringsdybde | **40 / 40** | Alle ≥205 ord i §2–8; snitt ~305 |
| 3 | Praktiske elektriker-eksempler | **40 / 40** | Montør, lærling, eier i §4 — alltid feltkontekst |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 dekker ELE3030 / K05/K06 med elimineringssteg |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6-forklaringer — **ingen** Vern-style generisk avslutning |
| 6 | Huskeregler hjelper | **40 / 40** | VS07 §7 lagt til; korte, handlingsorienterte |
| 7 | Språk forståelig for lærlinger | **38 / 40** | Noe meta-språk («Phase 2», «vern-modul») i §3/§8 — P2, ikke REVIEW |
| 8 | Repetisjon unngått | **38 / 40** | Bevisst tematisk repetisjon (cos φ, √3) — ikke copy-paste i §6 |

---

## Sammenligning med v1-review

| v1-funn | v2-status |
|---------|:---------:|
| VS07 mangler §7+§8 | ✅ **Lukket** — 362 ord §2–8 |
| VS18 under 200 ord (181) | ✅ **Lukket** — 375 ord, montør-scenario |
| VS28 under 200 ord (182) | ✅ **Lukket** — 373 ord, trefase-eksempler |
| 0 Vern-style §6-boilerplate | ✅ **Uendret positivt** |

---

## Sammenligning med Vern-review (læringspunkter)

| Vern-problem (17 REVIEW) | Vekselstrøm v2-status |
|--------------------------|:---------------------:|
| Identisk generisk avslutning i §6 (51 forekomster) | ✅ **Ikke funnet** |
| Boilerplate §3/§4 (~28 spørsmål) | ✅ **Ikke funnet** |
| Inverterte spørsmål (§6 overskrift vs. innhold) | ✅ **VS37/VS40 håndtert korrekt** |

---

## Boilerplate og repetisjon — rapport

### Generisk copy-paste (Vern P1-nivå)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| «Alternativet frister kandidater som har hørt regelen halvt…» | **0** | ✅ |
| Identisk avslutning på alle tre distraktorer i §6 | **0** | ✅ |

### Strukturell mal (akseptabel)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| «Slik eliminerer du feil svar:» i §8 | **40** | ✅ Unikt innhold per spørsmål |
| «Hva kandidaten bør se etter / Ord / Distraktorer / Slik eliminerer» | **40** | ✅ Pipeline-standard |

### Meta-språk (P2 — valgfri v1.1)

| Frase / mønster | Forekomster |
|-----------------|:-----------:|
| «Phase 2» / «Phase 1» | ~8 |
| «jording-modul» / «vern-modul» | 5 |
| «modulgrense» | 2 |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **VS01** | L1 | 461 | RMS vs toppverdi — eier/lærling-dialog |
| **VS03** | L1 | 440 | AC/DC-grense — solcelle + varmekabel |
| **VS12** | L2 | 430 | Parallell ovner — Ohm i praksis |
| **VS02** | L1 | 428 | Speilovn 2750 W — Ib og B16 |
| **VS08** | L2 | 404 | Garasje spenningsfall |
| **VS18** | L3 | 375 | K06 LED/glød — utbedret montør-rådgivning |
| **VS28** | L4 | 373 | √3 vs √2 — utbedret trefase-dybde |
| **VS07** | L1 | 362 | Resistiv AC — utbedret med §7+§8 |

---

## Svakeste mikroleksjoner (fortsatt PASS)

| ID | Leksjon | Ord §2–8 | Merknad |
|----|---------|:--------:|---------|
| **VS30** | L5 | 205 | Kortest — cos φ sammenligning OK |
| **VS37** | L6 | 206 | Modulgrense Zs — effektiv |
| **VS21** | L3 | 210 | η-definisjon — tilstrekkelig |
| **VS24** | L4 | 211 | Enfase 5000 W |
| **VS17** | L3 | 214 | Motor η |

Ingen faller under 200 ord eller mangler seksjoner.

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt score | Snitt ord §2–8 |
|---------|:--------:|:----:|:------:|:-----------:|:--------------:|
| L1 `strom-spenning-effekt` | 7 | 7 | 0 | 10,0 | ~401 |
| L2 `ohms-lov-praksis` | 7 | 7 | 0 | 10,0 | ~378 |
| L3 `effekt-energi-virkningsgrad` | 7 | 7 | 0 | 10,0 | ~274 |
| L4 `enfase-trefase` | 7 | 7 | 0 | 10,0 | ~253 |
| L5 `cos-fi-reaktiv-effekt` | 6 | 6 | 0 | 10,0 | ~237 |
| L6 `eksamen-feil` | 6 | 6 | 0 | 10,0 | ~270 |

---

## Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Ord §2–8 | Status | Merknad |
|----|---------|------|:--------:|:------:|---------|
| VS01 | L1 | scenario | 461 | **PASS** | Lærlingen måler L–N på stikkontakt med multimeter i  |
| VS02 | L1 | scenario | 428 | **PASS** | Ny speilovn bad: merkeplate 2750 W, 230 V AC, cos φ  |
| VS03 | L1 | scenario | 440 | **PASS** | Montøren skal koble 24 V DC styring fra solcellesyst |
| VS04 | L1 | scenario | 397 | **PASS** | Varmtvannsbereder merket 3000 W, 230 V AC. Multimete |
| VS05 | L1 | scenario | 385 | **PASS** | Lærlingen skal sjekke om 2 kW varmefolie kan på egen |
| VS06 | L1 | anvendt | 337 | **PASS** | Norsk fordelingsnett har frekvens 50 Hz. Hva er peri |
| VS07 | L1 | anvendt | 362 | **PASS** | Hvilken påstand om resistiv AC-last (ovn, varmekabel |
| VS08 | L2 | scenario | 404 | **PASS** | Garasje: varmeovn 3000 W, 230 V. 25 m kurs 3G1,5. Un |
| VS09 | L2 | scenario | 376 | **PASS** | Varmeovn 2300 W, 230 V — R = 23,0 Ω (fra merkeplate) |
| VS10 | L2 | scenario | 322 | **PASS** | Eier: «Det står 230 V på multimeteret — ovnen må vær |
| VS11 | L2 | scenario | 351 | **PASS** | Ved feilsøking finner montøren R ≈ 0,2 Ω mellom L og |
| VS12 | L2 | scenario | 430 | **PASS** | To ovner på samme 230 V kurs (parallell) er begge på |
| VS13 | L2 | anvendt | 387 | **PASS** | Hvordan finner montøren R fra merkeplate (230 V, P w |
| VS14 | L2 | anvendt | 373 | **PASS** | Varmeovn har fast R fra merkeplate. U faller fra 230 |
| VS15 | L3 | scenario | 360 | **PASS** | Garasje B16 (230 V). Samtidig drift: |
| VS16 | L3 | scenario | 271 | **PASS** | Varmtvannsbereder 2,5 kW kjører 2 timer per dag. Hva |
| VS17 | L3 | scenario | 214 | **PASS** | Avtrekksvifte: merkeplate P_in = 500 W, η = 75 % (mo |
| VS18 | L3 | scenario | 375 | **PASS** | Eier vil senke strømregningen i stue. Samme bruktid  |
| VS19 | L3 | scenario | 268 | **PASS** | Kjøkken B20 — oppgaven antar samtidig bruk: vannkoke |
| VS20 | L3 | scenario | 222 | **PASS** | Panelovn kontor 1,8 kW, 230 V AC (cos φ = 1) står på |
| VS21 | L3 | anvendt | 210 | **PASS** | Hva er virkningsgrad η for motor? |
| VS22 | L4 | scenario | 243 | **PASS** | Ny komfyr merket 11 kW, 400 V 3~, cos φ ≈ 1. Hva er  |
| VS23 | L4 | scenario | 261 | **PASS** | Lærling regner 11 kW komfyr med I = 11000 / 230 = 47 |
| VS24 | L4 | scenario | 211 | **PASS** | Enfase panelovn 5000 W, 230 V (cos φ = 1). Hvilken I |
| VS25 | L4 | scenario | 215 | **PASS** | 3000 W last, cos φ = 1. Sammenlign enfase 230 V og t |
| VS26 | L4 | scenario | 222 | **PASS** | Montøren skal måle spenning på vanlig stikkontakt i  |
| VS27 | L4 | anvendt | 247 | **PASS** | Symmetrisk trefase aktiv effekt (ELE3030). Hvilken f |
| VS28 | L4 | anvendt | 373 | **PASS** | Hva er √3 avrundet brukt på ELE3030? |
| VS29 | L5 | scenario | 233 | **PASS** | Avtrekksvifte 230 V: merkeplate P = 1500 W, cos φ =  |
| VS30 | L5 | scenario | 205 | **PASS** | To laster: ovn P = 2300 W, cos φ = 1 og motor P = 23 |
| VS31 | L5 | scenario | 243 | **PASS** | Målt på 230 V enfase-last: I = 10 A, P = 2000 W. Hva |
| VS32 | L5 | scenario | 236 | **PASS** | Garagekurs dimensjonert med Ib = P/U (cos φ = 1) for |
| VS33 | L5 | anvendt | 235 | **PASS** | Hva er tilsynelatende effekt S (enfase)? |
| VS34 | L5 | anvendt | 268 | **PASS** | Hva er riktig om reaktiv effekt Q og strømregning (k |
| VS35 | L6 | scenario | 364 | **PASS** | Verksted: ny kompressor 400 V 3~, P = 5500 W, cos φ  |
| VS36 | L6 | scenario | 217 | **PASS** | Eksamensscenario: «Motor merket 230 V, P og cos φ gi |
| VS37 | L6 | scenario | 206 | **PASS** | På teoriprøven: «Beregn Zs for vernutløsning ved end |
| VS38 | L6 | scenario | 287 | **PASS** | Distraktor på eksamen: «cos φ = 0 gir lavest strøm o |
| VS39 | L6 | scenario | 237 | **PASS** | B16-kurs har allerede varmtvannsbereder 3000 W (cos  |
| VS40 | L6 | anvendt | 310 | **PASS** | Hvilket tema er utenfor `vekselstrom-effekt`-modulen |

---

## Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Pedagogisk kvalitet | **40 / 40** | Alle REVIEW-funn lukket |
| 2. Forklaringsdybde | **40 / 40** | Min 205 ord · snitt 305 |
| 3. Praktiske eksempler | **40 / 40** | VS18 §4 utbedret med montør |
| 4. Eksamensrelevans | **40 / 40** | §5 + §8 eliminering |
| 5. Feilalternativer | **40 / 40** | 0 generisk Vern-avslutning |
| 6. Huskeregler | **40 / 40** | VS07 §7 lagt til |
| 7. Språk lærlinger | **38 / 40** | Meta modulnavn P2 |
| 8. Repetisjon/boilerplate | **38 / 40** | Strukturmal §8 OK |

---

## Styrker

- **100 % unike §6-distraktor-forklaringer** — ingen Vern P1-problem
- **Konsekvent 9-seksjonsformat** — 40/40 komplett
- **Null A/B/C/D i brødtekst**
- **Sterk L1/L2** — RMS, Ib, spenningsfall, Ohm i felt
- **L6 modulgrense** pedagogisk forankret
- **v1 REVIEW-funn lukket** uten endring av quiz-fasit eller alternativer

---

## Anbefalt workflow

1. `node scripts/audit_pedagogical_vekselstrom.mjs` — bekreft 40 PASS
2. `scripts/parse_explanations_vekselstrom_v2.mjs` (ved seed-fase)
3. `scripts/micro_lesson_builder_vekselstrom.mjs` → seed SQL

---

## Konklusjon

| | |
|---|---|
| **PASS** | **40 / 40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Nådd** |
| **Boilerplate-setninger (Vern-type)** | **0** |
| **Strukturell §8-mal** | **40** (unikt innhold) |
| **Sterkeste** | VS01, VS03, VS12, VS02, VS08, VS18, VS28 |
| **Svakeste (PASS)** | VS30, VS37, VS21 |

**Anbefaling: SAFE TO GENERATE SEED** — mikroleksjonspakken er pedagogisk importklar.

**Godkjent for videre produksjon:** 2026-06-14

---

## Referanser

- [QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md](./QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md)
- [QUIZ_EXPLANATIONS_VEKSELSTROM_V1.md](./QUIZ_EXPLANATIONS_VEKSELSTROM_V1.md)
- [PEDAGOGICAL_REVIEW_VEKSELSTROM.md](./PEDAGOGICAL_REVIEW_VEKSELSTROM.md)
- [PEDAGOGICAL_REVIEW_KRETSSKJEMA.md](./PEDAGOGICAL_REVIEW_KRETSSKJEMA.md)
- [PEDAGOGICAL_REVIEW_MAALING.md](./PEDAGOGICAL_REVIEW_MAALING.md)
