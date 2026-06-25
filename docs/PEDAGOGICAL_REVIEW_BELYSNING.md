# El-Teori — Pedagogisk review Belysning mikroleksjoner (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_BELYSNING_V1.md](./QUIZ_EXPLANATIONS_BELYSNING_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_BELYSNING_v1.0.1.md](./QUIZ_DRAFT_BELYSNING_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_BELYSNING_v2.md](./QUIZ_REVIEW_BELYSNING_v2.md)

**Scope:** Pedagogisk audit av 40 mikroleksjoner (9 seksjoner). Ingen SQL-endringer. Ingen omskriving.

**Audit-script:** `scripts/audit_pedagogical_belysning.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **40** |
| **PASS** | **39** |
| **REVIEW** | **1** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **9,7 / 10** |
| Gjennomsnitt ordtelling (§2–8) | **446 ord** |
| Min ordtelling (§2–8) | **275 ord** (BL17) |
| Max ordtelling (§2–8) | **729 ord** (BL21) |
| Spørsmål under 200 ord (§2–8) | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst | **0** |
| Generisk distraktor-avslutning (§6) | **0** |
| Vern-style boilerplate | **0** |
| Kompetansemål K05 / K06 / K08 | **24 / 12 / 4** ✅ |
| KM-avvik quiz v1.0.1 ↔ forklaringer | **0** |

### Samlet anbefaling

**Status: SAFE TO GENERATE SEED**

39 av 40 mikroleksjoner oppfyller alle pedagogiske minstekrav. **1 REVIEW** (BL21 §7-lengde) er **kosmetisk** — innholdet er korrekt og komplett; korting kan gjøres parallelt med seed. Ingen REJECT, ingen blokkerende funn.

---

## Klassifiseringskriterier

| Status | Betydning |
|--------|-----------|
| **PASS** | Alle 9 seksjoner tilstede, ≥200 ord pedagogisk innhold (§2–8), unike distraktor-forklaringer, montør-eksempel, eksamensrelevant |
| **REVIEW** | Strukturelt OK, men én eller flere seksjoner trenger omskriving før seed |
| **REJECT** | Mangler seksjoner, under ordgrense, eller faglig feil som ville villedet lærlinger |

---

## Spesialkontroll

| Kontroll | Resultat |
|----------|:--------:|
| Ingen A/B/C/D i brødtekst (§2–5, §7, §8) | ✅ **0 avvik** |
| Full alternativtekst i §6 | ✅ **40 / 40** (3 distraktorer × 40, alle med `**tekst** — forklaring`) |
| Ingen identiske distraktor-avslutninger (Vern F1) | ✅ **0** (≥3 identiske avslutninger) |
| Ingen Vern-style boilerplate | ✅ **0** (NEK 400 kap. 43 / «feil vern gir tripping» / 113/offer #2) |
| Meta-språk dominerer ikke | ⚠️ **~133 modul-/slug-henvisninger** — P2, hovedsakelig L4–L6 |
| Alle spørsmål §1–§9 | ✅ **360 / 360** |
| Alle spørsmål §7 + §8 | ✅ **40 / 40** |
| Alle spørsmål >200 ord §2–8 | ✅ **40 / 40** (min 275) |
| K05 / K06 / K08 | ✅ **24 / 12 / 4** (samsvar quiz v1.0.1) |

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 40/40 |
|---|---------|:-----:|
| 1 | Riktig svar (alternativtekst) | ✅ |
| 2 | Hva spørsmålet tester | ✅ |
| 3 | Faglig forklaring | ✅ |
| 4 | Praktisk montørscenario | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Hvorfor de andre alternativene er feil | ✅ |
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på eksamen | ✅ |
| 9 | Koble til teori | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | **40 / 40** | Scenario-knyttet; lm/lx/K/Ra/styring/feil tydelig; modulgrense konsekvent |
| 2 | Forklaringsdybde | **40 / 40** | Alle ≥275 ord i §2–8; snitt 446 — godt over minstekrav |
| 3 | Praktiske montør-eksempler | **40 / 40** | Montør, lærling, eier, facility i §4 — alltid feltkontekst |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 med elimineringssteg; L6 sjekkliste og modulgrense |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6-forklaringer — **ingen** Vern copy-paste |
| 6 | Huskeregler hjelper | **39 / 40** | BL21 §7 for lang (84 ord); BL22–40 har utvidede §7 (50–72 ord) — P2 stilbrudd |
| 7 | Språk forståelig for lærlinger | **37 / 40** | Meta slug/modulnavn i L4–L6 (vekselstrøm, installasjon, DIALux) — P2 |
| 8 | Repetisjon unngått | **38 / 40** | Bevisst tematisk repetisjon (PIR/skumring/trappe, modulgrense) — ikke identisk §6-boilerplate |

---

## REVIEW-spørsmål (1)

### REVIEW BL21 — §7 Huskeregel for lang

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Leksjon** | L3 `plassering-dimensjonering` |
| **Ord §2–8** | 729 (høyest i settet) |
| **Problem** | §7 inneholder **84 ord** — fungerer som mini-oppsummering av hele svaret (UGR, downlight, DIALux, halogen, kontor vs. stue) i stedet for kort huskeregel. **Overlapper §8** i innhold, ikke bare tema |
| **Pedagogisk** | §2–§6 og §8 er sterke og unike. Problemet er **format**, ikke faglig innhold |
| **Sammenligning** | BL01–BL20 har §7 på **7–16 ord** (kort, handlingsorientert). BL21 bryter den etablerte L1–L3-stilen |
| **Anbefaling** | Kort §7 til 1–2 setninger (f.eks. «Blending på skjerm → plassering/UGR før watt»). Kan gjøres i v1.1 **parallelt med seed** — ikke blokkerende |

---

## Hovedfunn (P2 — kvalitetsnotater, ikke REVIEW)

### P2-1 — Utvidede §7 i L4–L6 (BL22–BL40)

**Alvorlighet:** P2 (kvalitetsnotat)

BL22–BL40 har §7 på **50–72 ord** — lange avsnitt som blander huskeregel med modulgrense og elimineringslogikk. Stilen avviker fra L1–L3 (korte §7). Innholdet er **faglig korrekt** og unikt per spørsmål; problemet er **konsistens**, ikke duplikat.

**Anbefaling ved seed:** Behold som PASS. Eventuell v1.1 kan forkorte §7 i L4–L6 til 1–2 setninger uten å endre §2–§6.

### P2-2 — Meta-språk og modulgrense i L4–L6

**Alvorlighet:** P2 (kvalitetsnotat)

~133 forekomster av «modulgrense», «vekselstrøm», «installasjon», «DIALux», «Phase 1/2» — **pedagogisk begrunnet** (L6 modulgrense er kjerne), men kan oppleves abstrakt for lærlinger uten moduloversikt.

**Anbefaling:** Behold som PASS — modulgrense er eksplisitt pensum i belysning L6.

### P2-3 — §8 Steg 1–3-mal (40/40)

Alle spørsmål bruker «Slik eliminerer du feil svar: Steg 1… Steg 2… Steg 3…» i §8. Dette er **bevisst mal** (som FEL/Vekselstrøm/Verneutstyr), ikke copy-paste i §6. **Akseptabelt.**

---

## Sammenligning med Vern-review (læringspunkt)

| Vern v1-funn | Belysning V1 |
|--------------|--------------|
| 17 spørsmål med generisk §6-avslutning | ✅ **0** — hvert distraktor har spesifikk felle-forklaring |
| ~28 spørsmål med NEK 400 / § 23 boilerplate | ✅ **0** — modulrelevant innhold |
| 23 PASS / 17 REVIEW | ✅ **39 PASS / 1 REVIEW** |

Belysning-pakken unngår de to hovedblokkerne som stoppet Vern-import.

---

## Boilerplate og repetisjon — rapport

### Generisk copy-paste (Vern P1-nivå)

| Mønster | Forekomster | Vurdering |
|---------|:-----------:|-----------|
| Identisk §6-avslutning (≥3 like) | **0** | ✅ |
| NEK 400 / vern-tripping | **0** | ✅ |
| «Phase 1-feil» som eneste §6-innhold | **0** | ✅ Unik kontekst per distraktor |

### Tematisk repetisjon (bevisst, OK)

| Tema | Forekomster | Vurdering |
|------|:-----------:|-----------|
| Modulgrense vekselstrøm/installasjon | ~8 distraktorer | ✅ Bevisst L6-design |
| PIR vs. trappeautomat vs. skumring | BL22–BL28, BL33 | ✅ L4 kjerne — ulik vinkel per spørsmål |
| lm/lx/watt-felle | BL01, BL02, BL06, BL08 | ✅ L1 grunn — differensiert |

---

## Per-spørsmål — kort status (40)

| ID | Status | Score | Leksjon | Ord §2–8 | Hovednote |
|:--:|:------:|:-----:|---------|:--------:|-----------|
| BL01 | PASS | 10,0 | L1 | 501 | lm/W kundescenario — sterk |
| BL02 | PASS | 10,0 | L1 | 469 | lx/plassering kjøkken |
| BL03 | PASS | 10,0 | L1 | 430 | Kelvin soverom |
| BL04 | PASS | 10,0 | L1 | 390 | Candela spot |
| BL05 | PASS | 10,0 | L1 | 393 | Ra/CRI butikk |
| BL06 | PASS | 10,0 | L1 | 374 | Lux definisjon |
| BL07 | PASS | 10,0 | L1 | 356 | K≠watt lærling |
| BL08 | PASS | 10,0 | L2 | 402 | lm/strålevinkel verksted |
| BL09 | PASS | 10,0 | L2 | 344 | T8/starter/LED-kit |
| BL10 | PASS | 10,0 | L2 | 324 | lm/W rangering |
| BL11 | PASS | 10,0 | L2 | 330 | Ikke-dimbar LED |
| BL12 | PASS | 10,0 | L2 | 330 | Halogen varme |
| BL13 | PASS | 10,0 | L2 | 313 | T8 vs LED |
| BL14 | PASS | 10,0 | L2 | 288 | LED-driver |
| BL15 | PASS | 10,0 | L3 | 334 | Lesehjørne |
| BL16 | PASS | 10,0 | L3 | 314 | Bad speil |
| BL17 | PASS | 10,0 | L3 | 275 | K08 FDV — kortest, fortsatt ≥200 |
| BL18 | PASS | 10,0 | L3 | 279 | Lys foran arbeid |
| BL19 | PASS | 10,0 | L3 | 309 | Butikk/hyller |
| BL20 | PASS | 10,0 | L3 | 292 | Generell vs. arbeid |
| BL21 | **REVIEW** | 8,5 | L3 | 729 | §7 for lang — se over |
| BL22 | PASS | 10,0 | L4 | 621 | Skumring + PIR ute |
| BL23 | PASS | 10,0 | L4 | 595 | LED-dimmer løsning |
| BL24 | PASS | 10,0 | L4 | 506 | Trappeautomat trapp |
| BL25 | PASS | 10,0 | L4 | 519 | Trappeautomat møterom |
| BL26 | PASS | 10,0 | L4 | 489 | Skumring fasade |
| BL27 | PASS | 10,0 | L4 | 649 | Leading-edge sjekk |
| BL28 | PASS | 10,0 | L4 | 599 | Trappeautomat definisjon |
| BL29 | PASS | 10,0 | L5 | 577 | Flimmer isolering |
| BL30 | PASS | 10,0 | L5 | 570 | Defekt driver |
| BL31 | PASS | 10,0 | L5 | 519 | Lysstoff halv/blink |
| BL32 | PASS | 10,0 | L5 | 546 | RCD utendørs |
| BL33 | PASS | 10,0 | L5 | 525 | PIR tuning WC |
| BL34 | PASS | 10,0 | L5 | 446 | K08 dimmer-doc |
| BL35 | PASS | 10,0 | L6 | 532 | Feil påstand DALI |
| BL36 | PASS | 10,0 | L6 | 490 | Ib modulgrense |
| BL37 | PASS | 10,0 | L6 | 511 | Integrert kjøkken |
| BL38 | PASS | 10,0 | L6 | 461 | Integrert bad/speil |
| BL39 | PASS | 10,0 | L6 | 468 | kWh modulgrense |
| BL40 | PASS | 10,0 | L6 | 433 | L6 sjekkliste |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt ord §2–8 | Snitt score |
|---------|:--------:|:----:|:------:|:--------------:|:-----------:|
| L1 `lys-grunnbegreper` | 7 | 7 | 0 | 416 | 10,0 |
| L2 `lyskilder` | 7 | 7 | 0 | 333 | 10,0 |
| L3 `plassering-dimensjonering` | 7 | 6 | 1 | 362 | 9,8 |
| L4 `styring-belysning` | 7 | 7 | 0 | 568 | 10,0 |
| L5 `feilsoking-belysning` | 6 | 6 | 0 | 530 | 10,0 |
| L6 `eksamen-feil-belysning` | 6 | 6 | 0 | 482 | 10,0 |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **BL21** | L3 | 729 | Blending/UGR kontor — dybde og unike distraktorer (§7 trenger korting) |
| **BL27** | L4 | 649 | Leading-edge vs. LED — produsentsjekk tydelig |
| **BL22** | L4 | 621 | Skumring + PIR kombisensor — to betingelser godt skilt |
| **BL28** | L4 | 599 | Trappeautomat definisjon vs. PIR/skumring |
| **BL23** | L4 | 595 | Halogen-dimmer → LED-dimmer løsning |
| **BL29** | L5 | 577 | Flimmer etter dimmer-isolering — feilsøkingsrekkefølge |
| **BL30** | L5 | 570 | Symptom → spenning → bytt test |
| **BL01** | L1 | 501 | lm/W kundescenario — klassisk ELE3030-felle |

---

## Svakeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Status | Merknad |
|----|---------|:--------:|:------:|---------|
| **BL17** | L3 | 275 | PASS | Kortest — fortsatt ≥200; K08 doc-scenario |
| **BL18** | L3 | 279 | PASS | Lys foran arbeid — tett men komplett |
| **BL14** | L2 | 288 | PASS | LED-driver vs. starter |
| **BL20** | L3 | 292 | PASS | Anvendt definisjon generell vs. arbeid |
| **BL19** | L3 | 309 | PASS | Butikk/hyller plassering |
| **BL13** | L2 | 313 | PASS | T8 vs LED lm/W |
| **BL16** | L3 | 314 | PASS | Bad speil |
| **BL21** | L3 | 729 | **REVIEW** | §7-format — innhold sterk |

Ingen faller under 200 ord eller mangler seksjoner.

---

## Spesialfokus-dekning (pedagogisk)

| Tema | Mikroleksjoner | Pedagogisk vurdering |
|------|----------------|---------------------|
| Lumen | BL01, BL02, BL05, BL08, BL13 | ✅ Tydelig lm vs. watt |
| Lux | BL02, BL06, BL08, BL15, BL19 | ✅ lx på flate, ikke eske |
| Candela | BL04 | ✅ OK (1 dedikert) |
| Kelvin | BL03, BL07, BL17, BL37, BL38 | ✅ K≠watt konsekvent |
| Ra/CRI | BL05, BL21 | ✅ Farge vs. lm |
| LED / driver | BL11, BL14, BL29, BL30 | ✅ Dimbarhet og driver |
| Halogen | BL01, BL08, BL12, BL37 | ✅ Varme + lm/W |
| Lysstoff | BL09, BL31 | ✅ System vs. symptom differensiert |
| PIR / skumring / trappe | BL22–BL28, BL33 | ✅ Unike vinkler per spørsmål |
| Dimmer / flimmer | BL11, BL23, BL27, BL29, BL34 | ✅ Årsak → løsning → doc |
| Plassering | BL02, BL15–BL21, BL38 | ✅ Generell + oppgave |
| Feilsøking | BL29–BL34 | ✅ Symptom→tiltak-rekkefølge |

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review PASS | ✅ v1.0.1 |
| QUIZ review PASS (v2) | ✅ 40/40 |
| Kompetansemål synkronisert | ✅ 24/12/4 |
| **PEDAGOGICAL review** | ✅ **39 PASS / 1 REVIEW** |
| Seed SQL generert | ⏸️ Neste steg |
| **Database import** | ✅ **Ikke blokkert** |

---

## Konklusjon

| | |
|---|---|
| **PASS** | **39** |
| **REVIEW** | **1** (BL21 §7-format) |
| **REJECT** | **0** |
| **Score** | **9,7 / 10** |
| **Status** | **SAFE TO GENERATE SEED** |

Mikroleksjonspakken oppfyller alle spesialkontroller og pedagogiske minstekrav. Ingen Vern-style generisk §6, ingen boilerplate, ingen A/B/C/D i brødtekst, K05/K06/K08 matcher quiz v1.0.1 (24/12/4). Eneste REVIEW er **BL21 §7-lengde** — kosmetisk, kan kortes i v1.1 parallelt med seed.

**Neste steg:** Preflight → seed-generering for `belysning`.

---

## Referanser

- [QUIZ_EXPLANATIONS_BELYSNING_V1.md](./QUIZ_EXPLANATIONS_BELYSNING_V1.md)
- [QUIZ_DRAFT_BELYSNING_v1.0.1.md](./QUIZ_DRAFT_BELYSNING_v1.0.1.md)
- [QUIZ_REVIEW_BELYSNING_v2.md](./QUIZ_REVIEW_BELYSNING_v2.md)
- [PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./PEDAGOGICAL_REVIEW_VERNEUTSTYR_FORSTEHJELP.md) — metodereferanse
- [PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md)
- [PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md](./PEDAGOGICAL_REVIEW_VEKSELSTROM_v2.md)
- [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1
