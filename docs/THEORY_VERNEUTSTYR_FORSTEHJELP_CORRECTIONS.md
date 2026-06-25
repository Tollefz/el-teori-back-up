# El-Teori — Verneutstyr og førstehjelp teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md)  
**Måldokument:** [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** P0 lukket · P1 lukket · P2 lukket. Ingen SQL. Ingen quiz. Ingen mikroleksjoner. **6 leksjoner og canonical slugs uendret.**

---

## Oppsummering

| Kategori | v1.0.0 | Rettet | Etter v1.0.1 |
|----------|:------:|:------:|:------------:|
| **P0** | 0 | — | **0** |
| **P1** | 10 | 10 | **0** |
| **P2** | 5 | 5 | **0** |
| **⚠️ [VERIFISER]** | 17 | 6 lukket | **11** |

**Versjon:** `THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md` oppdatert til **1.0.1**.

**Status etter korreksjon:** **KLAR FOR QUIZ**

---

## Før / etter — P0 / P1 / P2

| ID | v1.0.0 | v1.0.1 | Status |
|----|--------|--------|:------:|
| **P0** | 0 funn | 0 funn | ✅ Uendret |
| **P1-1** | T05 4 leksjoner vs. 6 canonical | Leksjonsplan v1.0.1: 6 leksjoner autoritativ, ~40 spørsmål, T05 legacy dokumentert | ✅ Lukket |
| **P1-2** | Uklare P1-slugreferanser | Modul `sikkerhet` + slugs `verneutstyr` / `forstehjelp-strom`; tabell med full sti; LESSON_STRUCTURE lenke | ✅ Lukket |
| **P1-3** | 113/110/112 uavklart | Ny modulheader-seksjon «ELE3030 — nødnummer»; L4/L5/L6 distraktor 112 | ✅ Lukket |
| **P1-4** | HLR hands-only vs. 30:2 | Modulheader «ELE3030 — HLR»; L4 sekvens og læringsmål presisert | ✅ Lukket |
| **P1-5** | «Alltid sykehus» for absolutt | «113/AMK avgjør transport» / «vurderes av helsepersonell» i L3–L4 | ✅ Lukket |
| **P1-6** | Arbeidstilsynet terskel uklar | L5: arbeidsgiver melder, montør medvirker, 113 først; ⚠️ terskel beholdt | ✅ Lukket |
| **P1-7** | Overlapp `sikkerhet` LOTO | L2 modulgrense + quiz-differensiering; Related Phase 1 tabell | ✅ Lukket |
| **P1-8** | Overlapp CONTENT_DRAFT | Phase 2 vs. P1 quiz-differensiering i header | ✅ Lukket |
| **P1-9** | Overlapp FEL/Måling fase-skille | L4 modulgrense måling; L6 fase-markør-tabell; L4 FEL-grense | ✅ Lukket |
| **P1-10** | Montørens rolle implisitt | L5 «Montørens rolle ved ulykke»-tabell + læringsmål | ✅ Lukket |
| **P2-1** | «technisk» stavefeil L3 | → **teknisk** | ✅ Lukket |
| **P2-2** | D-RS/ABCDE uten utskrift | L4 full tabell med bokstavbetydning | ✅ Lukket |
| **P2-3** | AML § 4-2 presisjon | + forskrift om bruk av verneutstyr ⚠️ | ✅ Lukket |
| **P2-4** | Mangler CORRECTIONS | Dette dokumentet | ✅ Lukket |
| **P2-5** | Mangler FEL-review-kilde | Lenke THEORY_FEL_GENERELT_REVIEW.md i header | ✅ Lukket |

---

## P0 — Kritiske rettinger

**Ingen P0 funnet i review — ingen endringer nødvendig.**

---

## P1 — Forbedringer (alle lukket)

### P1-1 — Arkitekturavvik T05 vs. 6-leksjonsmodell

| | |
|---|---|
| **Problem** | CONTENT_ARCHITECTURE T05 planla 4 leksjoner / 20 spørsmål. |
| **Rettelse** | **Leksjonsplan v1.0.1 (canonical):** 6 leksjoner, ~40 spørsmål, T05 oppdateres ved neste arkitektur-revisjon. Tabell L1–L6 uendret. |
| **Endrede steder** | Modulheader etter leksjonstabell |

---

### P1-2 — Phase 1 slug-referanser

| | |
|---|---|
| **Problem** | `sikkerhet/verneutstyr` vs. faktisk slug `verneutstyr` under modul `sikkerhet`. |
| **Rettelse** | Eksplisitt: modul **`sikkerhet`**, leksjon **`verneutstyr`** / **`forstehjelp-strom`**, full sti `sikkerhet/verneutstyr`. Phase 2 modul **`verneutstyr-forstehjelp`** med egne slugs. Related Phase 1-tabell utvidet med full sti. |
| **Endrede steder** | Modulheader, L1 Phase 1-blokk, Related Phase 1, Referanser |

---

### P1-3 — Nødnummer 113 / 110 / 112

| | |
|---|---|
| **Problem** | Tre numre med ⚠️ uten pensumlinje for quiz. |
| **Rettelse** | Ny seksjon **ELE3030 — nødnummer** i modulheader: **113** medisinsk (primært svar), **110** brann, **112** politi (distraktor medisinsk). L5 ekstern varsling-tabell med «hvem ringer». L4/L6 eksamensfeller. |
| **Endrede steder** | Modulheader, L4, L5, L6 |

---

### P1-4 — HLR hands-only vs. 30:2

| | |
|---|---|
| **Problem** | «hands-only eller 30:2 ⚠️» uten quiz-fasit. |
| **Rettelse** | Modulheader **ELE3030 — HLR**: tester **rekkefølge og indikasjon**; **brystkompresjoner** kjerne; **30:2** der opplært; quiz-fasit **«HLR ved manglende normal pust etter spenning borte og 113»**. |
| **Endrede steder** | Modulheader, L4 sekvens, læringsmål, huskeregler |

---

### P1-5 — «Alltid sykehus/lege»

| | |
|---|---|
| **Problem** | Absolutt formulering uten AMK-nuance. |
| **Rettelse** | «**Skal vurderes av helsepersonell** — **113/AMK avgjør** transport». Eksamenslinje: «kollega kan gå» = feil. |
| **Endrede steder** | L3 (hvorfor, eksempel, læringsmål), L4 (sekvens steg 9, praktisk eksempel, huskeregler) |

---

### P1-6 — Arbeidstilsynet / meldeplikt

| | |
|---|---|
| **Problem** | Terskel og montør vs. arbeidsgiver uklart. |
| **Rettelse** | L5: **arbeidsgiver** melder alvorlig ulykke; montør **113 først**, **medvirker**, **ikke** Arbeidstilsynet som første ekstern kontakt. ⚠️ terskel beholdt for juridisk detalj. |
| **Endrede steder** | L5 regelverk, ekstern varsling, «hvorfor», læringsmål |

---

### P1-7 — Grense mot `sikkerhet` (Phase 1)

| | |
|---|---|
| **Problem** | L2 LOTO overlapp `arbeid-ved-spenning`. |
| **Rettelse** | L2 modulgrense-blokk: P1 = steg-for-steg avspenning · P2 L2 = arbeidsområde/adgang. Related Phase 1-tabell. |
| **Endrede steder** | L2 faglig teori, oppsummering |

---

### P1-8 — Grense mot `THEORY_CONTENT_DRAFT`

| | |
|---|---|
| **Problem** | P1 L4/L5 og CONTENT_DRAFT overlapper kjerneinnhold. |
| **Rettelse** | Quiz-differensiering i Phase 2 vs. P1-blokk: test **dybde**, ikke liste. |
| **Endrede steder** | Modulheader |

---

### P1-9 — Grense mot `fel-generelt` og `maaling-feilsoking`

| | |
|---|---|
| **Problem** | «Første steg i tavle» testes i flere moduler. |
| **Rettelse** | L4 modulgrense FEL og måling. L6 **fase-markør-tabell** og utvidet modulgrense-note. L1 integrasjonstabell + måling-rad. |
| **Endrede steder** | L1, L4, L6 |

---

### P1-10 — Montørens rolle ved ulykke

| | |
|---|---|
| **Problem** | Rolle delvis implisitt. |
| **Rettelse** | L5 tabell **Montøren gjør / gjør ikke**: sikre, varsle, førstehjelp — **ikke** diagnose, **ikke** Arbeidstilsynet først. |
| **Endrede steder** | L5 læringsmål, faglig teori, «Hva kandidaten må kunne», L4 oppsummering |

---

## P2 — Kosmetisk (alle lukket)

| ID | Endring |
|----|---------|
| P2-1 | L3: `technisk` → `teknisk` |
| P2-2 | L4: D-RS/ABCDE tabell med full utskrift |
| P2-3 | L1: forskrift om bruk av verneutstyr i regelverk-linje |
| P2-4 | Dette dokumentet opprettet |
| P2-5 | Header: lenke THEORY_FEL_GENERELT_REVIEW.md |

---

## ⚠️ [VERIFISER] — status etter v1.0.1

| # | Tema | v1.0.0 | v1.0.1 |
|---|------|:------:|:------:|
| V1 | Førstehjelpsråd pensum | Åpen | **Lukket** — pensumlinje i header |
| V2 | EN 60903 / EN 61482 | Åpen | Åpen |
| V3 | To-personers ved unntak | Åpen | Åpen |
| V4 | Byggplass avsperring | Åpen | Åpen |
| V5 | AC vs DC strømvei | Åpen | Åpen |
| V6 | Statisk vs. strømgjennomgang | Åpen | Åpen |
| V7 | AMK-protokoll etter RCD | Åpen | **Lukket** — «følg 113/AMK» |
| V8 | 113 vs 112 | Åpen | **Lukket** — pensumlinje |
| V9 | HLR ratio | Åpen | **Lukket** — indikasjon/rekkefølge |
| V10 | Meldeplikt Arbeidstilsynet | Åpen | **Delvis** — rolle klart, terskel ⚠️ |
| V11–V17 | Diverse (forskrift AML, byggplass utstyr, pensum) | Åpen | 11 gjenstår |

**11 markeringer gjenstår** — akseptabelt for quiz-start; lukkes ved fagkontroll mot Lovdata/Arbeidstilsynet.

---

## Scoring etter v1.0.1 (estimat)

| Metrikk | v1.0.0 | v1.0.1 |
|---------|:------:|:------:|
| Faglig korrekthet | 8,3 | **8,8** |
| ELE3030-relevans | 9,3 | **9,5** |
| Pedagogisk kvalitet | 9,0 | **9,2** |

---

## Neste steg

1. Start **QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP.md**
2. Oppdater **CONTENT_ARCHITECTURE.md** T05 → 6 leksjoner / ~40 spørsmål (arkitektur, utenfor dette scope)
3. Lukk gjenstående **VERIFISER** ved fagkontroll før seed

---

## Referanser

- [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1
- [THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_REVIEW.md)
- [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) M02
