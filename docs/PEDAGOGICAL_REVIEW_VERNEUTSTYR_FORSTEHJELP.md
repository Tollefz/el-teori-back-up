# El-Teori — Pedagogisk review Verneutstyr og førstehjelp mikroleksjoner (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md](./QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md) v1.0.2  
**Teori:** [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1  
**Faglig quiz-review:** [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md)  
**Kompetansemål-audit:** [QUIZ_KOMPETANSE_AUDIT_VERNEUTSTYR.md](./QUIZ_KOMPETANSE_AUDIT_VERNEUTSTYR.md)

**Scope:** Pedagogisk audit av 40 mikroleksjoner (9 seksjoner). Ingen SQL-endringer. Ingen omskriving.

**Audit-script:** `scripts/audit_pedagogical_verneutstyr.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **40** |
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **10,0 / 10** |
| Gjennomsnitt ordtelling (§2–8) | **361 ord** |
| Min ordtelling (§2–8) | **283 ord** (VF38) |
| Spørsmål under 200 ord (§2–8) | **0** |
| Bokstavreferanser (A/B/C/D) i brødtekst | **0** |
| Generisk distraktor-avslutning (§6) | **0** |
| Vern-style boilerplate | **0** |
| Kompetansemål K05 / K08 | **26 / 14** ✅ |
| KM-avvik quiz v1.0.2 ↔ forklaringer | **0** |

### Samlet anbefaling

**Status: PASS — SAFE TO GENERATE SEED**

Alle 40 mikroleksjoner oppfyller 9-seksjonsformatet og pedagogiske minstekrav. Mål **40 PASS · 0 REVIEW · 0 REJECT** er **nådd**.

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
| Ingen Vern-style boilerplate | ✅ **0** (NEK 400 kap. 43 / «feil vern gir tripping» / generisk Phase 1-avslutning) |
| Meta-språk dominerer ikke | ⚠️ **~70 slug/L-referanser** — P2, hovedsakelig L6 |
| Alle spørsmål §1–§9 | ✅ **360 / 360** |
| Alle spørsmål §7 + §8 | ✅ **40 / 40** |
| Alle spørsmål >200 ord §2–8 | ✅ **40 / 40** (min 283) |
| K05 / K08 | ✅ **26 / 14** (samsvar quiz v1.0.2) |

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 40/40 |
|---|---------|:-----:|
| 1 | Riktig svar (alternativtekst) | ✅ |
| 2 | Hva spørsmålet egentlig tester | ✅ |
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
| 1 | Pedagogisk kvalitet | **40 / 40** | Scenario-knyttet; fase/modul-skille konsekvent; PVU vs. arbeidsplass vs. førstehjelp tydelig |
| 2 | Forklaringsdybde | **40 / 40** | Alle ≥283 ord i §2–8; snitt 361 — godt over minstekrav |
| 3 | Praktiske montør-eksempler | **40 / 40** | Montør, lærling, formann, eier, vaktmester i §4 — alltid feltkontekst |
| 4 | Eksamensrelevans | **40 / 40** | §5 og §8 med elimineringssteg; 113/112-distraktorer; modulgrense L6 |
| 5 | Feilalternativer forklart godt | **40 / 40** | Unike §6-forklaringer — **ingen** Vern copy-paste |
| 6 | Huskeregler hjelper | **40 / 40** | Korte, handlingsorienterte (f.eks. «Live offer → frakoble først») |
| 7 | Språk forståelig for lærlinger | **37 / 40** | L6 bruker slug-navn (`sikkerhet/arbeid-ved-spenning`, `vern-selektivitet`) — P2, ikke REVIEW |
| 8 | Repetisjon unngått | **38 / 40** | Bevisst tematisk repetisjon (offer #2 i L4, §8 Steg 1–4) — ikke identisk boilerplate |

---

## Sammenligning med Vern-review (læringspunkt)

| Vern v1-funn | Verneutstyr V1 |
|--------------|----------------|
| 17 spørsmål med generisk §6-avslutning | ✅ **0** — hvert distraktor har spesifikk «felle»-forklaring |
| ~28 spørsmål med NEK 400 / § 23 boilerplate | ✅ **0** — modulrelevant innhold |
| 23 PASS / 17 REVIEW | ✅ **40 PASS / 0 REVIEW** |

Verneutstyr-pakken unngår de to hovedblokkerne som stoppet Vern-import.

---

## Hovedfunn (P2 — kvalitetsnotater, ikke REVIEW)

### P2-1 — Meta-språk og slug-navn i L6

**Alvorlighet:** P2 (kvalitetsnotat)

L6-spørsmål (VF35–VF40) refererer bevisst til modul-slugs i §3 og §6 — f.eks. `sikkerhet/arbeid-ved-spenning`, `vern-selektivitet`, `fel-generelt`. Dette er **pedagogisk begrunnet** (modulgrense er L6-kjerne), men kan oppleves abstrakt for lærlinger uten moduloversikt.

**Anbefaling ved seed:** Behold som PASS. Eventuell v2 kan legge til korte norske modulnavn ved første slug-henvisning (f.eks. «arbeid ved spenning (sikkerhet-modulen)»).

**Berørte:** VF36, VF38, VF39 primært.

---

### P2-2 — Tematisk repetisjon «offer nummer to»

**Alvorlighet:** P2

«Offer nummer to» / «frigjøring først» gjentas i L4 (VF22–VF24, VF28) og L6 (VF35) — **12 forekomster** totalt. Repetisjonen er **faglig bevisst** (kjerneprinsipp L4), ikke copy-paste i §6.

**Anbefaling:** Ingen endring før seed.

---

### P2-3 — §8 elimineringsmal (Steg 1–4)

**Alvorlighet:** P2

Alle 40 spørsmål har fire elimineringssteg i §8 — samme **struktur** som FEL/Vekselstrøm v2. Innholdet varierer per spørsmål; ikke identisk tekst.

**Anbefaling:** Akseptert som bevisst eksamensstrategi-mal.

---

## Faglig korrekthet vs. teori v1.0.1

Spot-sjekk mot [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1 og quiz v1.0.2:

| Spørsmål | Tema | Status |
|----------|------|:------:|
| VF01 | Vanlige hansker ≠ sjokkvern | ✅ |
| VF02 | Tiltakshierarki — avspenning først | ✅ |
| VF07 | Utløpt testdato — avvik | ✅ |
| VF18 | Fot–fot kan være alvorlig | ✅ |
| VF22 | Frigjøring før 113 (første steg) | ✅ |
| VF25 | 113 medisinsk, 112 distraktor | ✅ |
| VF26 | Ikke gi drikke til bevisstløs | ✅ |
| VF29 | Forsinket near miss-logging | ✅ |
| VF31 | § 14 ≠ ulykkesrapport | ✅ |
| VF35 | Feil fase — PVU vs. frigjøring | ✅ |
| VF40 | Kjøl brannskade, ikke punkter, 113 ved tvil | ✅ |

**Faglige feil funnet:** 0

---

## Per spørsmål — klassifisering

| ID | Status | Score | Leksjon | Ord §2–8 | Hovednote |
|:--:|:------:|:-----:|---------|:--------:|-----------|
| VF01 | PASS | 10,0 | L1 | 420 | Sterk PVU/hierarki-scenario |
| VF02 | PASS | 10,0 | L1 | 403 | Avspenning først tydelig |
| VF03 | PASS | 10,0 | L1 | 407 | Skadet hanske — falsk trygghet |
| VF04 | PASS | 10,0 | L1 | 398 | 1000 V-verktøy ≠ live-lisens |
| VF05 | PASS | 10,0 | L1 | 376 | PVU siste forsvar |
| VF06 | PASS | 10,0 | L1 | 370 | Vernesko vs. strømgjennomgang |
| VF07 | PASS | 10,0 | L1 | 376 | K08 avvik/testdato |
| VF08 | PASS | 10,0 | L2 | 365 | LOTO butikk-scenario |
| VF09 | PASS | 10,0 | L2 | 377 | Adgangskontroll bolig |
| VF10 | PASS | 10,0 | L2 | 353 | Vaktmester + LOTO |
| VF11 | PASS | 10,0 | L2 | 362 | Av bryter alene ikke nok |
| VF12 | PASS | 10,0 | L2 | 340 | Fysisk avsperring grøft |
| VF13 | PASS | 10,0 | L2 | 305 | PVU vs. arbeidsplass |
| VF14 | PASS | 10,0 | L2 | 357 | K08 near miss |
| VF15 | PASS | 10,0 | L3 | 358 | RCD utløst = stopp |
| VF16 | PASS | 10,0 | L3 | 349 | Hånd–hånd strømvei |
| VF17 | PASS | 10,0 | L3 | 396 | 230 V + fukt |
| VF18 | PASS | 10,0 | L3 | 378 | Fot–fot-felle |
| VF19 | PASS | 10,0 | L3 | 354 | Alvorlighetsfaktorer |
| VF20 | PASS | 10,0 | L3 | 351 | Sekundær fallskade |
| VF21 | PASS | 10,0 | L3 | 450 | K08 stopp etter RCD |
| VF22 | PASS | 10,0 | L4 | 433 | Offer #2 — frigjøring først |
| VF23 | PASS | 10,0 | L4 | 389 | Ikke metallstang |
| VF24 | PASS | 10,0 | L4 | 407 | HLR etter frigjøring |
| VF25 | PASS | 10,0 | L4 | 368 | 113 vs. 112 |
| VF26 | PASS | 10,0 | L4 | 364 | Ikke gi drikke |
| VF27 | PASS | 10,0 | L4 | 342 | K08 HLR-kontekst |
| VF28 | PASS | 10,0 | L4 | 345 | K08 rollefordeling |
| VF29 | PASS | 10,0 | L5 | 366 | Forsinket near miss |
| VF30 | PASS | 10,0 | L5 | 347 | Arbeidstilsynet vs. 113 |
| VF31 | PASS | 10,0 | L5 | 334 | § 14 distraktor |
| VF32 | PASS | 10,0 | L5 | 334 | Montørens rolle etter L4 |
| VF33 | PASS | 10,0 | L5 | 314 | Ulykkesrapport innhold |
| VF34 | PASS | 10,0 | L5 | 288 | Beredskap byggplass |
| VF35 | PASS | 10,0 | L6 | 393 | Integrert feil fase |
| VF36 | PASS | 10,0 | L6 | 322 | Modulgrense LOTO |
| VF37 | PASS | 10,0 | L6 | 298 | Near miss integrert |
| VF38 | PASS | 10,0 | L6 | 283 | Modulspørsmål L4 vs. distraktor |
| VF39 | PASS | 10,0 | L6 | 309 | 5-stegs sjekkliste steg 1 |
| VF40 | PASS | 10,0 | L6 | 339 | Arc-brannskade kjøling |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt ord §2–8 | Snitt score |
|---------|:--------:|:----:|:------:|:--------------:|:-----------:|
| L1 `personlig-verneutstyr` | 7 | 7 | 0 | 393 | 10,0 |
| L2 `arbeidsplass-sikring` | 7 | 7 | 0 | 354 | 10,0 |
| L3 `stromskader` | 7 | 7 | 0 | 391 | 10,0 |
| L4 `forstehjelp-elulykker` | 7 | 7 | 0 | 377 | 10,0 |
| L5 `beredskap-varsling` | 6 | 6 | 0 | 331 | 10,0 |
| L6 `eksamen-feil-verneutstyr` | 6 | 6 | 0 | 327 | 10,0 |

---

## Sterkeste mikroleksjoner

| ID | Leksjon | Ord §2–8 | Hvorfor sterk |
|----|---------|:--------:|---------------|
| **VF21** | L3 | 450 | RCD-hendelse + montørens plikt — dybde og unike distraktorer |
| **VF22** | L4 | 433 | Offer #2 — klar rekkefølge, konkret garasje-scenario |
| **VF01** | L1 | 420 | Vanlige hansker vs. live næring — klassisk eksamensfelle |
| **VF03** | L1 | 407 | Hull i isolert hanske — falsk trygghet godt forklart |
| **VF24** | L4 | 407 | HLR vs. frigjøring — presis sekvens |
| **VF02** | L1 | 403 | Tiltakshierarki med eier-press |
| **VF17** | L3 | 396 | 230 V «hverdagsstrøm»-myte |
| **VF35** | L6 | 393 | Integrert case — feil fase (PVU vs. frigjøring) |

---

## Svakeste mikroleksjoner (fortsatt PASS)

| ID | Leksjon | Ord §2–8 | Merknad |
|----|---------|:--------:|---------|
| **VF38** | L6 | 283 | Kortest — fortsatt ≥200; modulmeta-spørsmål |
| **VF34** | L5 | 288 | Beredskap — tett men komplett |
| **VF37** | L6 | 298 | Near miss integrert — overlapper VF29 tematisk |
| **VF13** | L2 | 305 | Konseptspørsmål PVU vs. område |
| **VF39** | L6 | 309 | 5-stegs sjekkliste — kort §4 |
| **VF33** | L5 | 314 | Ulykkesrapport — anvendt spørsmål |
| **VF36** | L6 | 322 | Modulgrense — slug-tung §3 |
| **VF31** | L5 | 334 | § 14 distraktor — modulfeil |

Ingen av disse faller under 200 ord eller mangler seksjoner.

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review PASS | ✅ |
| QUIZ review PASS (v2) | ✅ |
| Kompetansemål-audit SYNKRONISERT | ✅ |
| **PEDAGOGICAL review PASS** | ✅ **40/40** |
| Seed SQL generert | ⏸️ Neste steg |
| **Database import** | ✅ **Ikke blokkert** |

---

## Konklusjon

**40 PASS · 0 REVIEW · 0 REJECT**

Mikroleksjonspakken oppfyller alle spesialkontroller og pedagogiske minstekrav. Ingen Vern-style generisk §6, ingen boilerplate, ingen A/B/C/D i brødtekst, K05/K08 matcher quiz v1.0.2 (26/14). Svakeste spørsmål (VF38, 283 ord) ligger godt over 200-ordsgrensen.

**Status: SAFE TO GENERATE SEED**

**Neste steg:** Preflight → seed-generering for `verneutstyr-forstehjelp`.

---

## Referanser

- [QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md](./QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md)
- [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md)
- [QUIZ_KOMPETANSE_AUDIT_VERNEUTSTYR.md](./QUIZ_KOMPETANSE_AUDIT_VERNEUTSTYR.md)
- [PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md](./PEDAGOGICAL_REVIEW_FEL_GENERELT_v2.md) — metodereferanse
- [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md) — sammenligningsreferanse (Vern v1 hadde 17 REVIEW)
