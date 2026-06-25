# El-Teori — Quiz-review Kretsskjemaer og dokumentasjon (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-import)  
**Kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md) v1.0.0  
**Teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) v1.0.1 · [THEORY_KRETSSKJEMA_CORRECTIONS.md](./THEORY_KRETSSKJEMA_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit og forklaring stemmer med teori v1.0.1, FEL § 12 (praktisk) og ELE3030-nivå |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Duplikat** | Unngår Phase 1 Q17–20-stems, NEK FEL-hierarki, jording Zs, vern In/Iz, måling instrument/prosedyre |
| **Scenario-realisme** | Montør-/dokument-/feilsøkings-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer |
| **K05 / K08** | Dokumentasjon, tegning, skjemabasert arbeid — korrekt tagget |
| **ELE3030** | Autentisk teoriprøveformat — «tenk som elektriker» |
| **Modulgrenser** | Skjema/dokument/symbol/styre — ikke motor, PLS, Zs, megger-dybde |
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
| **PASS** | **40 (100 %)** |
| **REVIEW** | **0 (0 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **9,2 / 10** |
| Scenario-spørsmål | 28 (70 %) — over 50 % krav ✅ |
| K05 + K08 | 20 + 20 = 40 ✅ |
| Fasit i spørsmålstekst korrekt | 40 / 40 ✅ |
| Fasitnøkkel vs. brødtekst | 40 / 40 ✅ |
| Modulnivå REVIEW | 1 (R-BIAS — header) |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `enlinjeskjema` (7) | 7 | 0 | 0 | 9,3 |
| L2 `kursfortegnelse-dokumentasjon` (7) | 7 | 0 | 0 | 9,1 |
| L3 `elektriske-symboler` (7) | 7 | 0 | 0 | 9,0 |
| L4 `styrestromsskjema` (7) | 7 | 0 | 0 | 9,2 |
| L5 `feilsoking-skjema` (6) | 6 | 0 | 0 | 9,2 |
| L6 `tegning-eksamen` (6) | 6 | 0 | 0 | 9,3 |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER — 40 PASS · 0 REVIEW · 0 REJECT.**

**Mål 40 PASS: nådd (40/40).**

Quizsettet er **sterkt på kursidentifikasjon**, **dokumentvalg**, **RCD-hierarki på enlinje**, **kraft vs. styre**, **modulgrense-distraktorer** (L6) og **skjemaførst-feilsøking** (L5). Modulgrenser mot Phase 1, NEK, Måling, Vern og Jording er **bevisst håndtert** i teori v1.0.1 og gjennomført i quiz. Eneste modulnivå-funn: **header oppgir feil fasitfordeling** (kosmetisk — blokkerer ikke import).

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 7+7+7+7+6+6 | 7+7+7+7+6+6 | ✅ |
| Scenario-andel | ≥ 50 % | 70 % | ✅ |
| K05 + K08 | Ja | 20 + 20 | ✅ |
| Fasit korrekt (spørsmålstekst) | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Unngå P1-duplikat (Q17–20) | Ja | 0 direkte duplikat | ✅ |
| Unngå NEK 400-duplikat | Ja | Ja — praktisk pakke, ikke § 12-hierarki | ✅ |
| Unngå Jording-duplikat | Ja | Zs kun distraktor (K13, K14, K36, K40) | ✅ |
| Unngå Vern-duplikat | Ja | In/Iz/B/C/D kun distraktor (K14, K27, K38) | ✅ |
| Unngå Måling-duplikat | Ja | Skjemaførst; instrument etterpå (L5) | ✅ |
| Realistiske scenarioer | Ja | 40 / 40 | ✅ |
| Plausible distraktorer | Ja | 40 / 40 | ✅ |
| ELE3030-relevans | Høy | 40 / 40 | ✅ |
| Modulgrenser | Ja | Motor/PLS avvist i K20, K25 | ✅ |
| Svarfordeling balansert | ~10 per bokstav | 10 / 11 / 9 / 10 | ⚠️ |

---

## 4. Modulnivå — REVIEW (R-BIAS)

### R-BIAS — Header vs. faktisk fasitfordeling

| Bokstav | Header (linje 24, 859) | Faktisk i spørsmålstekst | Fasitnøkkel (vedlegg) |
|---------|:------------------------:|:-------------------------:|:---------------------:|
| **A** | 10 | **10** | 10 ✅ |
| **B** | 10 | **11** | 11 ✅ |
| **C** | 10 | **9** | 9 ✅ |
| **D** | 10 | **10** | 10 ✅ |

**Problem:** Header sier **10 / 10 / 10 / 10** — faktisk fordeling er **10 / 11 / 9 / 10**. Kompakt fasitnøkkel **stemmer med brødtekst** (ingen avvik som i Måling R-FASIT).

**Konsekvens:** Kosmetisk — påvirker ikke faglig kvalitet eller import hvis seed leser `**Riktig svar:**` per spørsmål.

**Anbefaling:** Oppdater header ved neste quiz-versjon (ev. permuter 1–2 svaralternativer for nøyaktig 10/10/10/10). **Blokkerer ikke 40 PASS.**

---

## 5. REVIEW-spørsmål (0)

Ingen spørsmål krever omskriving før import.

---

## 6. REJECT-spørsmål (0)

Ingen spørsmål har **feil fasit** i spørsmålstekst eller **ufixbar tvetydighet**.

---

## 7. Duplikatkontroll

### Phase 1 (`kretsskjema-grunnlag` Q17–20)

| P1-spørsmål | Phase 2-vinkel | Status |
|-------------|----------------|:------:|
| Q17 «Enlinjeskjema viser oversikt» | K02/K07 — **dokumentvalg og supplering**, ikke definisjon | ✅ |
| Q18 «L via last til N» | K17 — **lesing av åpen bryter på tegning**, ikke strømvei-definisjon | ✅ |
| Q19 «Bryter i L» | K17 — **konsekvens av åpen bryter**, ikke plasseringsregel | ✅ |
| Q20 «Skjema ≠ romplassering» | K03/K37 — **hierarki/feil dokumentvalg**, ikke generell påstand | ✅ |

**Konklusjon:** Ingen direkte stem-duplikat. Phase 2 tester **dybde** (vern/kurs, dokumentpakke, feilsøking) som spesifisert i teori v1.0.1 P1-3.

### NEK 400-modulen

| NEK-tema | Kretsskjema-unngåelse | Status |
|----------|----------------------|:------:|
| FEL § 12 vs § 10 vs internkontroll | K08/K13 — **praktisk pakke til eier**, ikke normhierarki-quiz | ✅ |
| Samsvar vs. kursfortegnelse (dybde) | K08/K35 — **scenario/feil påstand**, ikke NEK tabell | ✅ |
| Verifikasjonsprosedyre | K12 — **dokumentrolle**, ikke målemetode | ✅ |

### Jording-modulen

| Jording-tema | Kretsskjema-håndtering | Status |
|--------------|------------------------|:------:|
| Zs-beregning | Distraktor K13-D, K14-C, K22-D, K27-C, K36-C, K40-D | ✅ |
| PE-kontinuitet/motstand | K19 — **symbol → klemme**, ikke måleverdi | ✅ |
| TN/TT-dybde | Ikke testet | ✅ |

### Vern-modulen

| Vern-tema | Kretsskjema-håndtering | Status |
|-----------|------------------------|:------:|
| In/Iz/B/C/D-valg | Distraktor K14-D, K27-D, K38-B | ✅ |
| Selektivitetsberegning | Distraktor K30-D | ✅ |
| MCB vs RCD funksjon | K15/K18 — **symbolnivå**, ikke dimensjonering | ✅ |

### Måling-modulen

| Måling-tema | Kretsskjema-håndtering | Status |
|-------------|------------------------|:------:|
| Multimeter/megger-prosedyre | K06-C, K29-D, K33 — **avvist som første steg** | ✅ |
| RCD + vaskemaskin eliminasjon | K34 — **etter** skjema/kursfortegnelse; neste = dokumenter + henvisning måling | ✅ |
| Symptom → målevalg | K22 — **måleresultat gitt**; spør **dokument**, ikke instrument | ✅ |
| FSE spenningsprøver | K33 — **skjema erstatter ikke** FSE/måling | ✅ |

**L5 spesialkontroll:** K29/K34 overlapper **eliminasjonslogikk** med Måling L5, men quiz vinkler er **skjemaførst** (enlinje/kursfortegnelse → eliminer → deretter måling-modul). **Ingen REVIEW** — i tråd med THEORY_KRETSSKJEMA_CORRECTIONS P1-5.

### Intern repetisjon (modul)

| Mønster | Spørsmål | Vurdering |
|---------|----------|-----------|
| Enlinje vs. plantegning | K02, K37 | ✅ L1 intro + L6 integrasjon |
| Samsvar ≠ teknisk tegning | K08, K35 | ✅ Scenario + feil-påstand-type |
| RCD-gruppe lesing | K05, K29 | ✅ Konklusjon vs. første steg |
| Trappelys + styre | K22, K40 | ✅ Dokumentvalg (L4) vs. sammensatt (L6) |
| MCB/RCD symbol | K15, K18 | ✅ Eldre tegning vs. feltfeil |

---

## 8. Spesialkontroll

### L3 — Symbolspørsmål (K15–K21)

| ID | Faglig | Modulgrense | Status |
|----|--------|-------------|:------:|
| K15 | RCD via merking «30 mA» — korrekt | Ikke verndimensjonering | **PASS** |
| K16 | Nodeprikk/kryss — korrekt | Tegningslesing, ikke P1 strømvei-def | **PASS** |
| K17 | Serie bryter–lampe — korrekt | Leser diagram; P1 Q19 = plassering i L | **PASS** |
| K18 | MCB/RCD forveksling — korrekt | Symbol, ikke Ib/Zs | **PASS** |
| K19 | PE formål — korrekt | Symbol→klemme; ikke Zs-dybde | **PASS** |
| K20 | Avvis motor/PLS — korrekt | Modulscope L3/L6 | **PASS** |
| K21 | Parallell stikk — korrekt | Enlinje-gren, ikke serie-parallell P1-regel | **PASS** |

**Konklusjon L3:** Alle 7 **PASS**. Grunnlag + vern-symboler kombinert (P1-9) uten egen leksjon — quiz dekker begge via K15/K18.

### L4 — Styrestrøm (K22–K28)

| ID | Faglig | Modulgrense | Status |
|----|--------|-------------|:------:|
| K22 | Vern inne + 230 V + ingen lys → styreskjema | Måling kun som gitt fakta | **PASS** |
| K23 | Dørklokke — styre, ikke motor | Ingen star-delta/motorstrøm | **PASS** |
| K24 | Trappbrytere → styreskjema | Kraft vs. styre | **PASS** |
| K25 | Avvis VFD i trapp-scenario | Motor/PLS distraktor | **PASS** |
| K26 | Enlinje for kursoversikt | Dokumentvalg-tabell L4 | **PASS** |
| K27 | Fotocelle/kontaktor → styreskjema | Symbolnivå, ikke dimensjonering | **PASS** |
| K28 | 230 V styre i bolig — korrekt | Motvirker «alt styre er 24 V»-myte | **PASS** |

**Konklusjon L4:** Alle 7 **PASS**. Ingen motorstyring, PLS eller industridybde.

### L5 — Måling-overlapp (K29–K34)

| ID | Skjemaførst? | Måling-modul unngått? | Status |
|----|:------------:|:---------------------:|:------:|
| K29 | ✅ Les enlinje først | Megger hele huset = distraktor D | **PASS** |
| K30 | ✅ Hierarki øverst | Selektivitet = vern-modul D | **PASS** |
| K31 | ✅ Separate kurser på enlinje | Ikke måleprosedyre | **PASS** |
| K32 | ✅ Skjema før vern-bytte | Skjema erstatter ikke FSE (C) | **PASS** |
| K33 | ✅ Skjema + måling supplerer | Eksplisitt modulgrense | **PASS** |
| K34 | ✅ Kursfortegnelse eliminasjon | «Måling/reparasjon» som **neste** — ikke prosedyre | **PASS** |

**Konklusjon L5:** Alle 6 **PASS**. Skille mot Måling M30 (RCD vaskemaskin **første målehandling**) opprettholdt — K34 er **neste steg etter** eliminasjon via skjema.

---

## 9. Per kriterium (aggregert)

| Kriterium | Resultat | Merknad |
|-----------|:--------:|---------|
| 1. Fasit korrekt | **40 / 40** | Verifisert mot teori v1.0.1 og brødtekst |
| 2. Ett riktig svar | **40 / 40** | Ingen tvetydighet funnet |
| 3. Ingen tvetydighet | **40 / 40** | K02/K36 — distraktorer fra riktig modul |
| 4. Ingen duplikat | **40 / 40** | P1/NEK/Måling/Vern/Jording-grenser OK |
| 5. Plausible distraktorer | **40 / 40** | Plantegning, vern-bytte, Zs, motor — konsistent |
| 6. ELE3030-relevans | **40 / 40** | Montør-scenarioer, dokument under tidspress |
| 7. Scenario-kvalitet | **40 / 40** | 70 % scenario; K01/K29/K40 feltrealistiske |
| 8. Modulgrenser | **40 / 40** | L6 eliminerer feil modul systematisk |
| 9. Svarfordeling | **⚠️** | 10/11/9/10 — header feil, nøkkel OK |

---

## 10. Re-audit — alle 40 spørsmål

| ID | Leksjon | Type | Fasit | K | Status | Merknad |
|----|---------|------|:-----:|---|:------:|---------|
| K01 | L1 | scenario | B | K05 | **PASS** | Kursidentitet — tre vern ut (teori P1-1) |
| K02 | L1 | scenario | A | K08 | **PASS** | Enlinje primær kursoversikt |
| K03 | L1 | scenario | C | K05 | **PASS** | Fysisk vs. elektrisk rekkefølge |
| K04 | L1 | anvendt | D | K08 | **PASS** | Koblingsskjema for klemmer |
| K05 | L1 | scenario | B | K05 | **PASS** | RCD-gruppe lesing |
| K06 | L1 | scenario | A | K05 | **PASS** | Garasje — kursnavn → vern |
| K07 | L1 | anvendt | C | K08 | **PASS** | Enlinje + kursfortegnelse supplerer |
| K08 | L2 | scenario | D | K05 | **PASS** | Samsvar ≠ teknisk pakke |
| K09 | L2 | scenario | B | K05 | **PASS** | Merking vs. dokumentasjon |
| K10 | L2 | anvendt | A | K08 | **PASS** | Kursfortegnelse = tabell |
| K11 | L2 | scenario | C | K05 | **PASS** | Oppdatert dokumentasjon ved endring |
| K12 | L2 | anvendt | D | K08 | **PASS** | Målerapport rolle |
| K13 | L2 | scenario | B | K05 | **PASS** | Intern HMS ≠ eier-pakke |
| K14 | L2 | scenario | A | K08 | **PASS** | Plantegning vs. vern-identitet |
| K15 | L3 | scenario | C | K08 | **PASS** | RCD eldre symbol + merking |
| K16 | L3 | anvendt | D | K08 | **PASS** | Nodeprikk / kryss |
| K17 | L3 | scenario | A | K08 | **PASS** | Åpen bryter — serie |
| K18 | L3 | scenario | B | K05 | **PASS** | MCB/RCD forveksling |
| K19 | L3 | anvendt | C | K05 | **PASS** | PE symbol → klemme |
| K20 | L3 | scenario | D | K08 | **PASS** | Avvis motor/PLS distraktor |
| K21 | L3 | anvendt | A | K08 | **PASS** | Parallell stikk på kurs |
| K22 | L4 | scenario | B | K05 | **PASS** | Trappelys → styreskjema |
| K23 | L4 | scenario | D | K05 | **PASS** | Dørklokke — styre |
| K24 | L4 | anvendt | A | K08 | **PASS** | Trappbrytere — styreskjema |
| K25 | L4 | scenario | D | K08 | **PASS** | Avvis VFD i trapp |
| K26 | L4 | anvendt | D | K08 | **PASS** | Enlinje for kursoversikt |
| K27 | L4 | scenario | B | K05 | **PASS** | Fotocelle — styreskjema |
| K28 | L4 | anvendt | A | K08 | **PASS** | 230 V styre i bolig |
| K29 | L5 | scenario | C | K05 | **PASS** | RCD ut — les enlinje først |
| K30 | L5 | scenario | B | K05 | **PASS** | Hele hus — start hoved |
| K31 | L5 | scenario | C | K05 | **PASS** | Lys OK, stikk død — to kurser |
| K32 | L5 | scenario | A | K05 | **PASS** | Skjema før vern-bytte |
| K33 | L5 | anvendt | B | K05 | **PASS** | Skjema + måling modulgrense |
| K34 | L5 | scenario | B | K05 | **PASS** | Eliminasjon via kursfortegnelse |
| K35 | L6 | scenario | D | K08 | **PASS** | Feil påstand — samsvar |
| K36 | L6 | scenario | C | K08 | **PASS** | Eliminer Zs distraktor |
| K37 | L6 | scenario | C | K08 | **PASS** | Plantegning-feil |
| K38 | L6 | anvendt | B | K08 | **PASS** | Vern-modul distraktor |
| K39 | L6 | scenario | D | K05 | **PASS** | Dokumenter etter reparasjon |
| K40 | L6 | scenario | A | K08 | **PASS** | Sammensatt trapp + styre |

---

## 11. Fasit verifikasjon

Kompakt fasitnøkkel (vedlegg linje 816–857) validert mot `**Riktig svar:**` i hvert spørsmål — **0 avvik**.

| Faktisk fordeling | A | B | C | D |
|-----------------|:--:|:-:|:-:|:-:|
| Spørsmålstekst | **10** | **11** | **9** | **10** |
| Header (feil) | 10 | 10 | 10 | 10 |

---

## 12. Anbefalt workflow

1. **Valgfritt:** Oppdater header fasitfordeling til **10 / 11 / 9 / 10** (R-BIAS kosmetikk)
2. [QUIZ_EXPLANATIONS_KRETSSKJEMA_V1.md](./QUIZ_EXPLANATIONS_KRETSSKJEMA_V1.md) — forklaringer (§2–8)
3. Pedagogisk audit → seed for `kretsskjemaer-symboler`

---

## 13. Konklusjon

| | |
|---|---|
| **PASS** | **40 / 40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Mål 40 PASS** | **Nådd** |
| **Sterkeste områder** | K01/K05 RCD-hierarki, L2 dokumentpakke, L5 skjemaførst, L6 modulgrense |
| **Svakeste områder** | Header fasitfordeling (kosmetisk); ellers ingen |

**Anbefaling: KLAR FOR FORKLARINGER** — quizsettet oppfyller alle audit-kriterier. Modulgrenser mot Phase 1, NEK, Jording, Vern og Måling er verifisert. Spesialkontroll L3 (symboler), L4 (styrestrøm) og L5 (måling-overlapp): **ingen REVIEW**.

**Godkjent for videre produksjon:** 2026-06-14

---

## Referanser

- [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md) v1.0.0
- [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) v1.0.1
- [THEORY_KRETSSKJEMA_CORRECTIONS.md](./THEORY_KRETSSKJEMA_CORRECTIONS.md)
- [QUIZ_REVIEW_MAALING.md](./QUIZ_REVIEW_MAALING.md) (metode)
- [QUIZ_REVIEW_VERN.md](./QUIZ_REVIEW_VERN.md) (metode)
