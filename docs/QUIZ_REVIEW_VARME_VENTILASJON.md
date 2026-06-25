# El-Teori — Quiz-review Varme og ventilasjon (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-forklaringer)  
**Kilde:** [QUIZ_DRAFT_VARME_VENTILASJON.md](./QUIZ_DRAFT_VARME_VENTILASJON.md) v1.0.0  
**Teori:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2 · [THEORY_VARME_VENTILASJON_CORRECTIONS.md](./THEORY_VARME_VENTILASJON_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit stemmer med teori v1.0.2, ELE3030-nivå og modulscope |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Intern duplikat** | Unngår repetisjon av samme lærepunkt uten ny vinkel (kompakt 20-spørsmål sett) |
| **Ekstern duplikat** | Unngår `vekselstrom-effekt`, `installasjon`, `belysning`, `maaling-feilsoking` som eget lærepunkt |
| **Scenario-realisme** | Montør-/eier-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer; VVS/COP/KNX/kWh/Ib som bevisste feller |
| **K05 / K06 / K08** | K05 = montasje/valg/feilsøking · K06 = energi/styring/prinsipp · K08 = dokumentasjon/modulgrense |
| **Modulgrense** | Ingen VVS (m³/h, kanal), COP-beregning, KNX/DALI-pensum, kWh/Ib-regning, måleprosedyre |
| **Spesialfokus** | panelovn · varmekabel · gulvvarme · termostat · romføler · gulvføler · ventilasjon · varmegjenvinning · energiøkonomi |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for forklaringer/seed etter evt. kosmetikk |
| **REVIEW** | Faglig hovedsakelig OK — krever omskriving/presisering før seed |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| **Totalt spørsmål** | 20 |
| **PASS** | **17 (85,0 %)** |
| **REVIEW** | **3 (15,0 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **8,7 / 10** |
| Scenario-spørsmål | 20 (100,0 %) — over 80 % krav ✅ |
| K05 + K06 + K08 | 10 + 8 + 2 = 20 ✅ |
| Fasit teknisk korrekt | 20 / 20 ✅ |
| Fasitfordeling A/B/C/D | 5 / 5 / 5 / 5 ✅ |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `varmeprinsipper` (3) | 2 | 1 | 0 | 8,5 |
| L2 `elektrisk-oppvarming` (5) | 5 | 0 | 0 | 9,0 |
| L3 `ventilasjon-grunnlag` (3) | 3 | 0 | 0 | 8,8 |
| L4 `styring-og-regulering` (4) | 3 | 1 | 0 | 8,6 |
| L5 `feilsoking-varme-ventilasjon` (3) | 2 | 1 | 0 | 8,5 |
| L6 `eksamen-feil-varme` (2) | 2 | 0 | 0 | 9,0 |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER** — 0 REJECT, alle fasit korrekte. **3 REVIEW** (overlap/tagg/tvetydighet) bør rettes i `QUIZ_DRAFT_VARME_VENTILASJON` v1.0.1 **parallelt** med forklaringer; **seed/import etter v1.0.1**.

Quizsettet er **sterkt på modulgrenser** (VV08, VV19, VV20), **panelovn/varmekabel/gulvvarme** (L2), **gulvføler vs romføler** (VV12), **100 % scenario**, **balansert fasit** og **kompakt 20-spørsmål dekning** uten filler. Hovedsvakheter: **VV02 overlap mot vekselstrøm/P1**, **VV14/VV02 energi-cluster** og **VV16 K08-tagg + marginal «lunkent gulv»**.

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 20 | 20 | ✅ |
| Fordeling L1–L6 | 3+5+3+4+3+2 | 3+5+3+4+3+2 | ✅ |
| Scenario-andel | ≥ 80 % | 100,0 % | ✅ |
| K05 + K06 + K08 | 10 + 8 + 2 | 10 + 8 + 2 | ✅ |
| Fasit korrekt | 20 | 20 | ✅ |
| Ett riktig svar | 20 | 19 | ⚠️ |
| Ingen intern duplikat | Ja | 2 par | ⚠️ |
| Unngå vekselstrom-dup | Ja | 1 nær overlap | ⚠️ |
| Unngå installasjon-dup | Ja | Ja — kun distraktorer + VV08 meta | ✅ |
| Unngå belysning-dup | Ja | Ja | ✅ |
| Unngå måling-dup | Ja | Ja — VV17 defer korrekt | ✅ |
| Realistiske scenarioer | Ja | 20 / 20 | ✅ |
| Plausible distraktorer | Ja | 20 / 20 | ✅ |
| Spesialfokus dekket | Ja | 9 / 9 tema | ✅ |
| Svarfordeling balansert | 5 per bokstav | 5 / 5 / 5 / 5 | ✅ |

### K05 / K06 / K08 — re-telling (verifisert mot spørsmålstekst)

| Leksjon | K05 | K06 | K08 | Sum |
|---------|:---:|:---:|:---:|:---:|
| L1 | 1 | 2 | 0 | 3 |
| L2 | 4 | 0 | 1 | 5 |
| L3 | 1 | 2 | 0 | 3 |
| L4 | 2 | 2 | 0 | 4 |
| L5 | 2 | 0 | 1 | 3 |
| L6 | 0 | 2 | 0 | 2 |
| **Sum** | **10** | **8** | **2** | **20** |

**Tagg-vurdering (ikke REVIEW per spørsmål):** VV01 (konveksjon/fysikk) er like mye **K05** som K06 · VV09 (avtrekk montasje) er **K05** — korrekt · VV15 (KNX modulgrense) er **K05** — korrekt.

### Fasitnøkkel — verifisert

| Bokstav | Antall | Spørsmål |
|---------|:------:|----------|
| **A** | **5** | VV01, VV05, VV09, VV13, VV17 |
| **B** | **5** | VV02, VV06, VV10, VV14, VV18 |
| **C** | **5** | VV03, VV07, VV11, VV15, VV19 |
| **D** | **5** | VV04, VV08, VV12, VV16, VV20 |

Alle 20 fasit er **faglig korrekte** mot teori v1.0.2. Header og oppsummering i utkast **stemmer**.

---

## 4. REVIEW-spørsmål (3)

### REVIEW VV02 — W vs kWh (ekstern dup vekselstrøm / P1)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — kWh avhenger av tid, ikke merkeplate alene |
| **Problem** | **Tematisk overlap** med `vekselstrom-effekt` L3 (E = P × t) og Phase 1 `effekt-energi` (watt/kWh intro). Teori L1 sier eksplisitt at **kWh-regning eies av vekselstrøm** — denne oppgaven tester **samme skille kvalitativt** |
| **ELE3030** | Klassisk felle — **høy relevans**, men **redundant** for brukere som har P1 + vekselstrøm |
| **Distraktorer** | A/C/D — gode (watt=kWh, P=UI som kWh-løsning) |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K06 — OK |
| **Anbefaling** | Behold som **L1-anker** i kompakt modul **eller** vink om til **varmetap/energiøkonomi uten W/kWh-ord** (f.eks. «vindu åpent + full ovn»). Legg **eksplisitt distraktor** «regn 10 kWh» i alternativ for tydelig modulgrense |

---

### REVIEW VV14 — Termostat ≠ lavere watt (intern cluster VV02)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — termostat styrer tid/temp, ikke merkeplate-watt |
| **Problem** | **Cluster med VV02** — begge tester **energi-misforståelse** (kWh vs W / termostat vs watt). VV02 = enheter, VV14 = termostat — **komplementære**, men **tett** i 20-spørsmåls sett |
| **ELE3030** | Høyfrekvent — **begge** er gyldige eksamensfeller |
| **Distraktorer** | A/C/D — gode |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K06 — OK |
| **Anbefaling** | Behold **VV14** (L4 kjerne) · **VV02** kan endres (se over) — unngå **tre** W/kWh-stems (VV02, VV14, VV12C distraktor) uten differensiering |

---

### REVIEW VV16 — Gulvvarme setpunkt + K08-tagg

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt hovedlinje — rom 22 °C > setpunkt 20 °C → termostat satisfied |
| **Problem** | **Marginal tvetydighet:** «Gulvet er **lunkent**» kan få svake kandidater til å velge **feil føler** (A/C) før de leser setpunkt-logikken. **K08-tagg** er svak — spørsmålet tester **feilsøking/rekkefølge (K05)**, ikke dokumentasjon; K08 nevnes kun i forklaring |
| **ELE3030** | Scenario matcher teori L5 (P1-10 rettet) — **godt** |
| **Distraktorer** | A/B/C — Ib, kabelbrudd, varmepumpe — **gode modulgrense-feller** |
| **Flere riktige** | **Marginal** — ved strict lesning av «lunkent gulv» |
| **K05/K06/K08** | K08 — **bør være K05** |
| **Anbefaling** | Endre tagg til **K05** · vurder å fjerne «lunkent» eller presiser «romføler viser 22 °C» · behold D som fasit |

---

## 5. Ekstern duplikatkontroll

### vs. `vekselstrom-effekt`

| Varme-ventilasjon | Vekselstrøm / P1 | Vurdering |
|-------------------|------------------|-----------|
| VV02 — W vs kWh kvalitativt | VS L3 E = P × t · P1 effekt-energi | ⚠️ **REVIEW VV02** — overlap, men **uten regning** |
| VV12C, VV14D — kWh/W distraktorer | VS kWh-tema | ✅ Kun distraktor |
| VV08 — dimensjonering defer | VS Ib-regning | ✅ **Meta modulgrense** |

### vs. `installasjon`

| Varme-ventilasjon | Vurdering |
|-------------------|-----------|
| VV04A, VV05C, VV16B — «regn Ib» | ✅ Kun distraktor |
| VV08 — «Tåler 10 A kurs 2500 W?» | ✅ Modulgrense-spørsmål — korrekt defer |
| VV04 — panelovn avstand | ✅ K05 brann — ikke B16-dimensionering |

### vs. `belysning`

| Varme-ventilasjon | Vurdering |
|-------------------|-----------|
| Ingen lm/lx/dimmer som lærepunkt | ✅ |
| VV15B — DALI distraktor | ✅ Modulgrense — ikke belysning-eierskap |

### vs. `maaling-feilsoking`

| Varme-ventilasjon | Vurdering |
|-------------------|-----------|
| VV17 — «mål isolasjon → maaling-modul» | ✅ Korrekt defer — fasit peker bort |
| VV18 — «sjekk spenning» uten prosedyre | ✅ Symptom-nivå — ikke CAT/multimeter-dybde |
| VV18A — «m³/h anemometer» | ✅ Distraktor |

**Konklusjon ekstern duplikat:** Ingen **REJECT**-overlap. **Én REVIEW** (VV02 vs. vekselstrøm/P1). Installasjon/belysning/måling brukes **korrekt som distraktor eller meta**.

---

## 6. Spesialfokus-audit

| Tema | Spørsmål | Dekning | Vurdering |
|------|----------|---------|-----------|
| **Panelovn** | VV01, VV03, VV04, VV08 | Konveksjon, avstand, modulgrense | ✅ Sterk |
| **Varmekabel** | VV05, VV06 | Skjøting, frost vs rom | ✅ Sterk |
| **Gulvvarme** | VV03, VV07, VV12, VV16, VV19B, VV20 | System, føler, feilsøk, integrert | ✅ Sterk (bevisst repetisjon i kompakt modul) |
| **Termostat** | VV06, VV13, VV14, VV16 | Frost, program, watt-felle, setpunkt | ✅ Sterk |
| **Romføler** | VV12 | vs gulvføler — utilstrekkelig alene | ✅ OK (1 dedikert) |
| **Gulvføler** | VV07, VV12, VV19B, VV20 | Systemkrav, feil, eksamen | ✅ Sterk |
| **Ventilasjon** | VV09, VV10, VV18, VV19D, VV20 | Avtrekk, balansert, vifte-feil, modulgrense | ✅ Sterk — prinsippnivå |
| **Varmegjenvinning** | VV10, VV11, VV19A | Prinsipp, vs varmepumpe | ✅ OK |
| **Energiøkonomi** | VV01, VV02, VV13, VV14, VV20 | Varmetap, W/kWh, senking, program | ✅ Sterk (VV02 REVIEW) |

**Romføler** har **færrest dedikerte** spørsmål (1 eksplisitt) — **akseptabelt** for 20-spørsmåls kompakt modul; **gulvføler** og **termostat** kompenserer.

---

## 7. Scenario- og distraktorkvalitet

### Scenario-kvalitet

| Aspekt | Vurdering |
|--------|-----------|
| **Realisme** | 20/20 plausible montør/eier-scenarioer |
| **Scenario-andel** | 20/20 (100 %) — alle merket *(scenario)* |
| **ELE3030-nivå** | Kvalitativ vurdering, ingen m³/h/COP/KNX som fasit — i tråd med teori v1.0.2 |
| **L6 integrasjon** | VV19 (feil påstand), VV20 (integrert bad) — **sterke** avslutninger |
| **Svakhet** | VV15 er **tynnere** scenario (ren eksamenspåstand) — akseptabelt for L4/L6-stil |
| **Kompakt modul** | Gulvvarme/gulvføler gjentas **6×** — **bevisst** for eksamensverdi, ikke filler |

### Distraktorkvalitet

| Aspekt | Vurdering |
|--------|-----------|
| **Modulgrense-feller** | Ib (VV04, VV05, VV08, VV16), kWh (VV02, VV12, VV14), COP (VV01, VV09, VV11, …), KNX/DALI (VV04, VV12, VV15, VV20), m³/h (VV09, VV10, VV18, VV19) — **systematisk og korrekt** |
| **Plausible feil** | Frostkabel=romvarme, avtrekk uten tilluft, termostat=lavere watt — **gode ELE3030-feller** |
| **VVS unngått som fasit** | ✅ — kun distraktor |
| **Svakhet** | Mange **gjentatte** COP/KNX/m³/h-distraktorer — **pedagogisk bevisst**, men **monoton** i 20-spørsmål sett |

---

## 8. Intern repetisjon

| Par / cluster | Spørsmål | Vurdering |
|---------------|----------|-----------|
| W / kWh / termostat-watt | VV02, VV14 | ⚠️ **REVIEW cluster** — se §4 |
| Gulvvarme + gulvføler | VV07, VV12, VV16, VV19B, VV20 | ✅ **Bevisst forsterkning** — ulike vinkler (system, årsak, feilsøk, eksamen, K06) |
| Varmegjenvinning | VV11, VV19A | ✅ Prinsipp + integrert sann påstand — OK |
| Modulgrense Ib | VV08, VV16B | ✅ Meta vs distraktor — OK |
| KNX distraktor | VV04, VV12, VV15, VV18, VV20 | ✅ Modulgrep — akseptabel tetthet |

**Konklusjon intern repetisjon:** **2 par/clusters** — kun **VV02/VV14** krever vurdering før seed; gulvvarme-repetisjon er **hensiktsmessig** for kompakt modul.

---

## 9. Sterkeste og svakeste områder

### Sterkeste områder

1. **Modulgrense L2/L6** — VV08 (Ib defer + K08), VV19 (m³/h feil), VV20 (KNX/kanal/COP distraktorer) er **modulens styrke**
2. **L2 elektrisk oppvarming** — panelovn, varmekabel, frost, gulvvarme **uten overlap som eget lærepunkt**
3. **Gulvføler vs romføler** — VV12 er **kjerne-ELE3030** med entydig fasit
4. **100 % scenario** · **5/5/5/5 fasit** · **20/20 korrekt fasit**
5. **Ventilasjon på prinsippnivå** — tilluft/avtrekk/balansert uten VVS-dybde

### Svakeste områder

1. **VV02 overlap vekselstrøm/P1** — W vs kWh kvalitativt
2. **VV14/VV02 energi-cluster** — to av 20 spørsmål
3. **VV16** — marginal «lunkent gulv» + feil K08-tagg
4. **Romføler** — kun én eksplisitt oppgave (VV12)
5. **Gjentatte distraktorer** — COP/KNX/m³/h i mange alternativer (bevisst, men monoton)

---

## 10. Per-spørsmål — kort status (20)

| ID | Status | Merknad |
|----|:------:|---------|
| VV01 | PASS | Konveksjon + varmetap vindu |
| VV02 | **REVIEW** | W/kWh — overlap vekselstrøm/P1 |
| VV03 | PASS | Ledning vs konveksjon |
| VV04 | PASS | Panelovn avstand brennbart |
| VV05 | PASS | Varmekabel skjøting |
| VV06 | PASS | Frostkabel ≠ romtermostat |
| VV07 | PASS | Gulvvarme-system |
| VV08 | PASS | Modulgrense Ib + K08 doc |
| VV09 | PASS | Bad avtrekk fukt |
| VV10 | PASS | Balansert definisjon |
| VV11 | PASS | Varmegjenvinner ≠ varmepumpe |
| VV12 | PASS | Gulvføler vs romføler — kjerne |
| VV13 | PASS | Natt/bortesenkning K06 |
| VV14 | **REVIEW** | Termostat≠watt — cluster VV02 |
| VV15 | PASS | KNX/DALI distraktor |
| VV16 | **REVIEW** | Setpunkt OK — tagg + «lunkent» |
| VV17 | PASS | RCD → isolasjon defer |
| VV18 | PASS | Vifte — sikring/spenning først |
| VV19 | PASS | Feil påstand m³/h |
| VV20 | PASS | Integrert bad K06 |

---

## 11. Anbefalt workflow

1. Vurder **VV02** — behold eller vink om (unngå identisk W/kWh-stem med vekselstrøm)
2. Behold **VV14** · differensier fra VV02 ved omskriving
3. **VV16** — endre tagg **K08 → K05** · presiser scenario (fjern «lunkent» eller tydeliggjør romtemp)
4. Publiser **QUIZ_DRAFT_VARME_VENTILASJON v1.0.1**
5. Start **QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md** (kan starte nå — fasit korrekt)
6. Seed etter v1.0.1 + pedagogisk review

---

## 12. Konklusjon

| | |
|---|---|
| **PASS** | **17** |
| **REVIEW** | **3** |
| **REJECT** | **0** |
| **Score** | **8,7 / 10** |
| **Status** | **KLAR FOR FORKLARINGER** |

**Seed/import:** **IMPORTERBAR ETTER REVIEW** — rett 3 funn i v1.0.1 parallelt med forklaringer (primært VV02 overlap, VV16 tagg/scenario).

Quizsettet er **faglig solid** (20/20 korrekt fasit), **100 % scenario**, **balansert fasitfordeling**, **korrekt K05/K06/K08-telling** og **sterk modulgrense** for en **kompakt 20-spørsmåls modul**. REVIEW-funn gjelder **overlap, tagg og marginal tvetydighet** — ikke feil læring. Spesialfokus (panelovn, varmekabel, gulvvarme, termostat/føler, ventilasjon, varmegjenvinning, energiøkonomi) er **dekket**. Sterkeste leksjoner: **L2, L6**. Svakeste: **L1** (VV02 overlap).

---

## Referanser

- [QUIZ_DRAFT_VARME_VENTILASJON.md](./QUIZ_DRAFT_VARME_VENTILASJON.md) v1.0.0
- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2
- [THEORY_VARME_VENTILASJON_REVIEW.md](./THEORY_VARME_VENTILASJON_REVIEW.md)
- [QUIZ_REVIEW_BELYSNING.md](./QUIZ_REVIEW_BELYSNING.md)
- [QUIZ_REVIEW_FEL_GENERELT.md](./QUIZ_REVIEW_FEL_GENERELT.md)
- [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md)
- [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md) — modulgrense kWh
