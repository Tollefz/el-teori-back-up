# El-Teori — Pedagogisk review Varme og ventilasjon mikroleksjoner (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md](./QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2  
**Faglig quiz-review:** [QUIZ_REVIEW_VARME_VENTILASJON_v2.md](./QUIZ_REVIEW_VARME_VENTILASJON_v2.md) v1.0.1

**Scope:** Pedagogisk audit av 20 mikroleksjoner (9 seksjoner). Ingen SQL-endringer. **Ingen omskriving.**

**Audit-script:** `scripts/audit_pedagogical_varme_ventilasjon.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **20** |
| **PASS** | **19** |
| **REVIEW** | **1** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **9,9 / 10** |
| Gjennomsnitt ordtelling (§2–8) | **328 ord** |
| Min ordtelling (§2–8) | **266 ord** (VV18) |
| Max ordtelling (§2–8) | **479 ord** (VV01) |
| Spørsmål under 200 ord (§2–8) | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst §2–8 | **1** (VV19 §8) |
| Generisk distraktor-avslutning (§6) | **0** |
| Vern-style boilerplate | **0** |
| Kompetansemål K05 / K06 / K08 | **10 / 8 / 2** ✅ |
| KM-avvik quiz v1.0.1 ↔ forklaringer | **0** |

### Samlet anbefaling

**Status: REVIEW REQUIRED**

19 av 20 mikroleksjoner oppfyller alle pedagogiske minstekrav. **1 REVIEW** (VV19 §8 «Velg C.») bryter spesialkontrollen «ingen A/B/C/D i brødtekst §2–§8» — samme klassifisering som FEL FG35. Etter én minimal tekstretting i §8 forventes **SAFE TO GENERATE SEED**. Ingen REJECT, ingen faglige feil funnet.

---

## Klassifiseringskriterier

| Status | Betydning |
|--------|-----------|
| **PASS** | Alle 9 seksjoner tilstede, ≥200 ord pedagogisk innhold (§2–8), unike distraktor-forklaringer, montør-eksempel, eksamensrelevant, ingen A/B/C/D i brødtekst |
| **REVIEW** | Strukturelt OK, men én eller flere seksjoner trenger omskriving før seed |
| **REJECT** | Mangler seksjoner, under ordgrense, eller faglig feil som ville villedet lærlinger |

**Ordtelling:** §2–8 som hovedmål (samme pipeline som FEL/Belysning/Verneutstyr).

---

## Spesialkontroll (10 punkter)

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
| 1 | Alle spørsmål §1–§9 | ✅ **180 / 180** | 9 seksjonshoder × 20 spørsmål |
| 2 | Alle spørsmål §7 + §8 | ✅ **20 / 20** | Huskeregel + elimineringsmal |
| 3 | Alle §2–8 > 200 ord | ✅ **20 / 20** | Min 266 (VV18), snitt 328 |
| 4 | Ingen A/B/C/D i brødtekst §2–8 | ⚠️ **1 avvik** | VV19 §8: «Velg C.» |
| 5 | Full alternativtekst i §6 | ✅ **20 / 20** | 4 alternativer × 20, alle med full quiz-tekst + ` — ` forklaring |
| 6 | Unike distraktor-forklaringer | ✅ **0 generiske** | Ingen «Alternativet frister…» / «svarer ikke på det spørsmålet tester» |
| 7 | Ingen Vern-style boilerplate | ✅ **0** | Ingen NEK 400 kap. 43 / vern-tripping / 113-boilerplate |
| 8 | Ingen identiske §6-avslutninger (≥3 like) | ✅ **0** | Ingen Vern F1-mønster |
| 9 | K05 / K06 / K08 samsvarer med quiz | ✅ **10 / 8 / 2** | Matcher quiz v1.0.1 — 0 KM-avvik |
| 10 | §9 peker til korrekt teori-leksjon | ✅ **20 / 20** | Slug + `THEORY_VARME_VENTILASJON_PHASE2.md § L1–L6` korrekt |

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 20/20 |
|---|---------|:-----:|
| 1 | Spørsmål | ✅ |
| 2 | Faglig forklaring | ✅ |
| 3 | Hvorfor riktig svar er riktig | ✅ |
| 4 | Praktisk montørperspektiv | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Forklaring av alle alternativer | ✅ |
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på prøven | ✅ |
| 9 | Kobling til teori | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | **19 / 20** | Scenario-knyttet; varmeoverføring/styring/ventilasjon tydelig; modulgrense konsekvent. VV19 §8 trenger bokstavfri eliminering |
| 2 | Forklaringsdybde | **20 / 20** | Alle ≥266 ord i §2–8; snitt 328 — godt over minstekrav |
| 3 | Praktiske montør-eksempler | **20 / 20** | Montør, lærling, eier, formann i §4 — alltid feltkontekst |
| 4 | Eksamensrelevans | **20 / 20** | §5 og §8 med elimineringssteg; L6 modulgrense og «feil påstand» |
| 5 | Feilalternativer forklart godt | **20 / 20** | Unike §6-forklaringer — **ingen** Vern copy-paste |
| 6 | Huskeregler hjelper | **20 / 20** | Korte, handlingsorienterte (7–16 ord); minnevennlige |
| 7 | Språk forståelig for lærlinger | **18 / 20** | ~49 «modulgrense»-henvisninger — P2, bevisst L2/L6-design |
| 8 | Repetisjon unngått | **19 / 20** | Tematisk repetisjon (COP/KNX/kWh som distraktor) — ikke identisk §6-boilerplate. VV19 §6 gjentar påstandstekst for riktige alternativer (P2) |

---

## REVIEW-spørsmål (1)

### REVIEW VV19 — Bokstavreferanse i §8

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Leksjon** | L6 `eksamen-feil-varme` |
| **Ord §2–8** | 285 |
| **Problem** | §8 Steg 3: «**Velg C.**» — bryter spesialkontroll #4 (ingen A/B/C/D i brødtekst §2–§8). Samme funnstype som FEL FG35 («Velg modulgrense D») |
| **Pedagogisk** | §2–§7 og §6 er korrekte for «hvilken påstand er feil»-format. Problemet er **elimineringssteg**, ikke faglig innhold |
| **Anbefaling** | Erstatt med «Velg påstanden om elektriker og m³/h» eller «Velg alternativet som bryter modulgrense (VVS dimensjonerer luftmengde)» — **én setning, v1.0.1** |

---

## Hovedfunn (P2 — kvalitetsnotater, ikke REVIEW)

### P2-1 — Meta-språk og modulgrense (~49 forekomster)

**Alvorlighet:** P2 (kvalitetsnotat)

Modulen bruker bevisst «modulgrense», «vekselstrøm», «installasjon», «VVS», «KNX/DALI» og «COP» som distraktor-kontekst — særlig L2, L4 og L6. Dette er **pedagogisk begrunnet** (ELE3030-modulgrense er kjerne i L6), men kan oppleves abstrakt for lærlinger uten moduloversikt.

**Anbefaling ved seed:** Behold som PASS etter VV19-fix. Eventuell v1.1 kan erstatte slug med norske modulnavn ved første henvisning.

**Berørte:** VV08, VV15, VV19, VV20 primært.

### P2-2 — §8 elimineringsmal (Steg 1–3/4)

**Alvorlighet:** P2

Alle 20 spørsmål har «Slik eliminerer du feil svar: Steg 1… Steg 2… Steg 3…» i §8 — samme **struktur** som FEL/Belysning/Verneutstyr v1. Innholdet varierer per spørsmål; ikke identisk tekst.

**Anbefaling:** Akseptert som bevisst eksamensstrategi-mal.

### P2-3 — VV19 §6 for «hvilken påstand er feil»

**Alvorlighet:** P2

For VV19 gjentas påstandsteksten i forklaringen for de tre **riktige** påstandene (A, B, D) med kort «ikke feil påstand»-kommentar. Dette er **formatmessig repetitivt**, men faglig korrekt og unikt per alternativ — ikke Vern-style generisk avslutning.

**Anbefaling:** Ingen endring påkrevd utover §8-fix.

### P2-4 — Kompakt modul (20 vs. 40 spørsmål)

**Alvorlighet:** P2 (informativt)

Modulen har 20 mikroleksjoner mot standard 40 i andre Phase 2-moduler. Fordeling 3+5+3+4+3+2 er **autoritativ** ([EXAM_PRIORITY.md](./EXAM_PRIORITY.md)). Pedagogisk kvalitet per spørsmål er på nivå med Verneutstyr/Belysning — lavere total volum, ikke lavere dybde.

---

## Sammenligning med Vern-review (læringspunkt)

| Vern v1-funn | Varme og ventilasjon V1 |
|--------------|-------------------------|
| 17 spørsmål med generisk §6-avslutning | ✅ **0** — hvert alternativ har spesifikk felle-forklaring |
| ~28 spørsmål med NEK 400 / § 23 boilerplate | ✅ **0** — modulrelevant innhold |
| 23 PASS / 17 REVIEW | ✅ **19 PASS / 1 REVIEW** |
| A/B/C/D i brødtekst (Vern v2 = 0) | ⚠️ **1** (VV19 §8) |

Varme-ventilasjon-pakken unngår Verns hovedblokker. Gjenværende funn er **én kosmetisk bokstavreferanse** — samme klasse som FEL FG35.

---

## Boilerplate og repetisjon — rapport

### Generisk copy-paste (Vern P1-nivå)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| «Alternativet frister kandidater som har hørt regelen halvt…» | **0** | ✅ |
| Identisk §6-avslutning (≥3 like) | **0** | ✅ |
| «Alternativet svarer ikke på det spørsmålet tester» | **0** | ✅ |
| NEK 400 kap. 43 / vern-tripping | **0** | ✅ |

### Tematisk repetisjon (bevisst, OK)

| Tema | Mikroleksjoner | Vurdering |
|------|----------------|-----------|
| Modulgrense COP/varmepumpe | VV01–02, VV08–11, VV19–20 | ✅ Bevisst distraktor-design |
| Modulgrense KNX/DALI | VV07–08, VV12–15, VV18, VV20 | ✅ L4/L6 kjerne |
| Modulgrense kWh/Ib | VV02, VV04–05, VV08, VV12–14 | ✅ Peker til vekselstrøm/installasjon |
| Modulgrense m³/h/VVS | VV06, VV09–10, VV17–19 | ✅ L3/L6 rollefordeling |
| Gulvføler vs. romføler | VV07, VV12, VV16, VV20 | ✅ L4/L5 — ulik vinkel per spørsmål |

---

## Faglig korrekthet vs. teori v1.0.2

Spot-sjekk mot [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2 og quiz v1.0.1:

| Spørsmål | Tema | Status |
|----------|------|:------:|
| VV01 | Konveksjon + varmetap ved vindu | ✅ |
| VV02 | Varmetap/atferd uten kWh-regning | ✅ |
| VV03 | Ledning (gulvvarme) vs. konveksjon (panelovn) | ✅ |
| VV04 | Panelovn avstand brennbart — K05 | ✅ |
| VV05 | Varmekabel klipping — NEK 400-7-712 | ✅ |
| VV06 | Frostkabel ≠ romtermostat | ✅ |
| VV07 | Gulvvarme bad — komplett system | ✅ |
| VV08 | Modulgrense dokumentasjon — K08 | ✅ |
| VV09 | Avtrekk + tilluft mot fukt | ✅ |
| VV10 | Balansert ventilasjon — rollefordeling | ✅ |
| VV11 | Varmegjenvinner ≠ varmepumpe | ✅ |
| VV12 | Gulvføler mangler — romføler alene | ✅ |
| VV14 | Natt senking vs. VV02/VV13 | ✅ |
| VV16 | Setpunkt oppnådd — feilsøking før kabel | ✅ |
| VV17 | RCD-trip — dokumenter isolasjonsfeil — K08 | ✅ |
| VV19 | Feil påstand m³/h = VVS | ✅ (§8 trenger bokstavfri fix) |
| VV20 | Integrert bad — tidsprogram + vifte | ✅ |

**Faglige feil funnet:** 0

---

## Per-spørsmål — klassifisering

| ID | Status | Score | Leksjon | Ord §2–8 | KM | Hovednote |
|:--:|:------:|:-----:|---------|:--------:|:--:|-----------|
| VV01 | PASS | 10,0 | L1 | 479 | K06 | Konveksjon + varmetap vindu — sterk |
| VV02 | PASS | 10,0 | L1 | 410 | K06 | Åpen dør + energiøkonomi |
| VV03 | PASS | 10,0 | L1 | 358 | K05 | Ledning vs. konveksjon |
| VV04 | PASS | 10,0 | L2 | 362 | K05 | Panelovn/gardin brannsikkerhet |
| VV05 | PASS | 10,0 | L2 | 340 | K05 | Varmekabel klipping forbudt |
| VV06 | PASS | 10,0 | L2 | 328 | K05 | Frosttermostat vs. romtermostat |
| VV07 | PASS | 10,0 | L2 | 324 | K05 | Gulvvarme bad — komplett system |
| VV08 | PASS | 10,0 | L2 | 305 | K08 | Modulgrense dokumentasjon |
| VV09 | PASS | 10,0 | L3 | 333 | K05 | Avtrekk + fukt bad |
| VV10 | PASS | 10,0 | L3 | 310 | K06 | Balansert ventilasjon definisjon |
| VV11 | PASS | 10,0 | L3 | 332 | K06 | Gjenvinner vs. varmepumpe |
| VV12 | PASS | 10,0 | L4 | 314 | K05 | Gulvføler vs. romføler |
| VV13 | PASS | 10,0 | L4 | 308 | K06 | Hytte bortesenkning |
| VV14 | PASS | 10,0 | L4 | 328 | K06 | Natt senking bolig |
| VV15 | PASS | 10,0 | L4 | 279 | K05 | KNX distraktor — enkel termostat pensum |
| VV16 | PASS | 10,0 | L5 | 305 | K05 | Setpunkt oppnådd — feilsøking |
| VV17 | PASS | 10,0 | L5 | 305 | K08 | RCD + isolasjonsfeil dokumentasjon |
| VV18 | PASS | 10,0 | L5 | 266 | K05 | Stille vifte — spenning først |
| VV19 | **REVIEW** | 8,5 | L6 | 285 | K06 | §8 «Velg C.» — bokstav i brødtekst |
| VV20 | PASS | 10,0 | L6 | 280 | K06 | Integrert bad-scenario |

> **Merk:** VV04, VV05, VV11 og VV15 ble av script flagget for «kort §6-tekst» pga. quiz-alternativer som starter med «Ja —» / «Feil —» / «Regn **Ib**». Manuell kontroll bekrefter **full alternativtekst** i alle fire — reklassifisert til PASS.

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt ord §2–8 | Snitt score |
|---------|:--------:|:----:|:------:|:--------------:|:-----------:|
| L1 `varmeprinsipper` | 3 | 3 | 0 | 416 | 10,0 |
| L2 `elektrisk-oppvarming` | 5 | 5 | 0 | 332 | 10,0 |
| L3 `ventilasjon-grunnlag` | 3 | 3 | 0 | 325 | 10,0 |
| L4 `styring-og-regulering` | 4 | 4 | 0 | 307 | 10,0 |
| L5 `feilsoking-varme-ventilasjon` | 3 | 3 | 0 | 292 | 10,0 |
| L6 `eksamen-feil-varme` | 2 | 1 | 1 | 283 | 9,3 |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **VV01** | L1 | 479 | Konveksjon + varmetap vindu — dybde, unike distraktorer, klassisk ELE3030 |
| **VV02** | L1 | 410 | Åpen dør-scenario — K06 uten kWh-regning, tydelig skilt fra VV14 |
| **VV04** | L2 | 362 | Panelovn/gardin — brannsikkerhet før Ib/KNX |
| **VV03** | L1 | 358 | Ledning vs. konveksjon — felt-eksempler |
| **VV09** | L3 | 333 | Fukt/mugg bad — avtrekk + tilluft elektriker-tiltak |
| **VV11** | L3 | 332 | Gjenvinner vs. varmepumpe — modulgrense presis |
| **VV05** | L2 | 340 | Varmekabel klipping — NEK 400-7-712 tydelig |
| **VV14** | L4 | 328 | Natt senking — skilt fra VV02 og VV13 |

---

## Svakeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Status | Merknad |
|----|---------|:--------:|:------:|---------|
| **VV18** | L5 | 266 | PASS | Kortest — fortsatt ≥200; systematisk feilsøking vifte |
| **VV20** | L6 | 280 | PASS | Integrert bad — kompakt men komplett |
| **VV15** | L4 | 279 | PASS | KNX distraktor — kort men tydelig |
| **VV19** | L6 | 285 | **REVIEW** | §8 bokstav — innhold ellers sterk |
| **VV08** | L2 | 305 | PASS | Modulgrense K08 — god L2-eksempel |
| **VV16** | L5 | 305 | PASS | Feilsøking setpunkt — L5 kjerne |
| **VV17** | L5 | 305 | PASS | RCD + K08 dokumentasjon |
| **VV13** | L4 | 308 | PASS | Hytte bortemodus |

Ingen faller under 200 ord eller mangler seksjoner.

---

## Spesialfokus-dekning (pedagogisk)

| Tema | Mikroleksjoner | Pedagogisk vurdering |
|------|----------------|---------------------|
| Panelovn | VV01–02, VV04, VV08, VV13–14 | ✅ Plassering, brann, styring |
| Varmekabel | VV05–07, VV17 | ✅ Klipping, frost, bad |
| Gulvvarme | VV03, VV07, VV12, VV16–17, VV20 | ✅ System, føler, feilsøking |
| Termostat | VV02, VV13–15, VV20 | ✅ Natt/borte, programmerbar |
| Romføler | VV12, VV16 | ✅ vs. gulvføler, setpunkt |
| Gulvføler | VV07, VV12, VV20 | ✅ Begrensning, bad |
| Ventilasjon | VV09–10, VV18–20 | ✅ Avtrekk, balansert, vifte |
| Varmegjenvinning | VV10–11, VV19 | ✅ Prinsipp uten COP-regning |
| Inneklima | VV09, VV20 | ✅ Fukt, integrert bad |
| Energiøkonomi | VV02, VV13–14, VV20 | ✅ K06 uten kWh-regning |

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review PASS | ✅ v1.0.2 |
| QUIZ review PASS (v2) | ✅ 20/20 |
| Kompetansemål synkronisert | ✅ 10/8/2 |
| **PEDAGOGICAL review** | ⚠️ **19 PASS / 1 REVIEW** |
| Seed SQL generert | ⏸️ Neste steg |
| **Database import** | ⚠️ **Blokkert til VV19 §8-fix** |

---

## Konklusjon

| | |
|---|---|
| **PASS** | **19** |
| **REVIEW** | **1** (VV19 §8 bokstav) |
| **REJECT** | **0** |
| **Score** | **9,9 / 10** |
| **Status** | **REVIEW REQUIRED** |

Mikroleksjonspakken oppfyller 9 av 10 spesialkontroller fullt ut. Ingen Vern-style generisk §6, ingen boilerplate, K05/K06/K08 matcher quiz v1.0.1 (10/8/2), alle §2–§8 ≥266 ord, §9 kobler korrekt til L1–L6. Eneste blokkerende funn er **VV19 §8 «Velg C.»** — én setnings retting gir forventet **SAFE TO GENERATE SEED**.

**Neste steg:** Minimal fix VV19 §8 → re-audit → preflight → seed (`phase2_varme_ventilasjon_*.sql`).

---

## Referanser

- [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md)
- [QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md](./QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md)
- [QUIZ_REVIEW_VARME_VENTILASJON_v2.md](./QUIZ_REVIEW_VARME_VENTILASJON_v2.md)
- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.2
- [PEDAGOGICAL_REVIEW_BELYSNING.md](./PEDAGOGICAL_REVIEW_BELYSNING.md) — metodereferanse
- [PEDAGOGICAL_REVIEW_FEL_GENERELT.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT.md) — bokstavfunn-referanse (FG35)
- [PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md) — metodereferanse
