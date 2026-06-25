# El-Teori — Kvalitetsreview NEK 400 teori (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) (v1.0.0)  
**Formål:** Kvalitetssikre 6 NEK 400-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen SQL. Ingen quiz. Ingen endringer i kildedokumentet.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **6** (L1–L6) |
| Gjennomsnitt faglig korrekthet | **6,8 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,3 / 10** |
| Gjennomsnitt forklaringskvalitet | **8,7 / 10** |
| **P0 (må rettes før publisering)** | **3** |
| **P1 (bør forbedres)** | **11** |
| **P2 (kosmetisk)** | **6** |
| Regneeksempler matematisk korrekte | **5 / 5** kontrollerte |
| `⚠️ [VERIFISER]`-markeringer i kilden | **4** (+ 1 modulreferanse) |

### Samlet anbefaling

**Status: IKKE klar for publisering — 3 P0-avvik må rettes først.**

Teoriutkastet er **sterkt på pedagogikk, ELE3030-struktur og regneeksempler**. Sprint G-formatet (hva må kandidaten kunne → teori → eksempler → feller → huskeregler) er konsistent og godt egnet for appen. **Faglig hovedproblem:** dokumentet bruker **utdatert NEK 400-nummerering** og **feil FEL-paragraf for verifikasjon** — begge deler er høyfrekvente eksamenstema og vil lære feil hvis de publiseres uendret.

**Anbefalt workflow:**

1. Rett **P0-1** (FEL § 9 → § 12 for verifikasjon) i alle leksjoner og tabeller
2. Rett **P0-2** (NEK 400-61 → NEK 400-6) og oppdater verifikasjonstekst
3. Rett **P0-3** (NEK 400-722 våtrom → NEK 400-7-701 for gjeldende utgave)
4. Adresser **P1** (NEK 700-referanser, delnormnummer, § 13 vs § 12) parallelt med quiz-skriving
5. Verifiser **Iz-tabell** og **grupperingsfaktorer** mot Tillegg 52B / 52C før seed

---

## 2. Metode

### 2.1 Verifikasjonskilder

| Kilde | Brukt til |
|-------|-----------|
| **FEL** (Lovdata, gjeldende) | § 9, § 10, § 12, § 13, § 21–23, § 27 |
| **NEK 400:2022** (Preview PDF, nek.no) | Delstruktur 400-1…400-8, kap. 512/522, Tillegg 52B, 7-701 vs 7-722 |
| **Phase 1-teori** | Konsistens mot `kabel-dimensjonering`, `fel-innledning` |
| **PHASE2_CONTENT_ARCHITECTURE** | Læringsmål, K01/K02, ELE3030-vekt |

### 2.2 Prioritering

| Nivå | Betydning |
|------|-----------|
| **P0** | Faglig feil eller utdatert referanse som lærer kandidaten feil svar på ELE3030 |
| **P1** | Forenkling, utdatert nummerering, eller uklar kilde — bør rettes før seed |
| **P2** | Formulering, kosmetikk, pedagogisk presisjon |

### 2.3 Scoring per leksjon

| Score | Faglig korrekthet | ELE3030-relevans | Forklaringskvalitet |
|-------|-------------------|------------------|---------------------|
| 9–10 | Solid, få forbehold | Kjerneeksamenstema | Tydelig, komplett |
| 7–8 | Hovedsakelig korrekt | Høy relevans | God struktur |
| 5–6 | Vesentlige forbehold | Middels | Hull eller uklarhet |
| 1–4 | Alvorlige feil | Lav | Utilstrekkelig |

---

## 3. P0 — Må rettes før publisering

### P0-1 — FEL § 9 brukes feilaktig som «verifikasjon»

**Alvorlighet:** Kritisk — feil paragraf i 8+ steder.

**Fakta (Lovdata):**

| § | Tittel | Innhold |
|---|--------|---------|
| **§ 9** | Ansvar — hvem forskriften retter seg mot | Eier/bruker vedlikehold; prosjekterende/utførende ansvar; melding § 14 |
| **§ 12** | Kontroll. Erklæring om samsvar. Dokumentasjon | *«Før nytt anlegg tas i bruk og etter hver endring skal … sørge for at det er **kontrollert og prøvet** …»* |

**Berørte steder i THEORY_NEK400_PHASE2.md:**

| Linje (ca.) | Sted | Feil | Rett |
|-------------|------|------|------|
| 244 | L2 eksamensfeller | Verifikasjon = NEK 400-61 + **FEL § 9** | **FEL § 12** + NEK 400-6 |
| 275 | L3 header | **FEL § 9 (verifikasjon)** | **FEL § 12** (kontroll/verifikasjon); § 9 = ansvar |
| 307 | L3 tabell | Verifikasjon \| **FEL § 9** | **FEL § 12** |
| 317 | L3 brødtekst | **Verifikasjon (FEL § 9)** | **Verifikasjon (FEL § 12)** |
| 360 | L3 eksamensfeller | **påkrevd (FEL § 9)** | **påkrevd (FEL § 12)** |
| 716 | L6 type 5 | **FEL § 9, § 12** | **FEL § 12** (§ 9 kun hvis ansvar er tema) |
| 771 | L6 topp 10 | **FEL § 9** | **FEL § 12** |

**Anbefaling:** Behold § 9 der **ansvar** er poenget (hvem skal sørge for at krav oppfylles). Bruk **§ 12** konsekvent for kontroll, måling, prøving og samsvarserklæring. L1 header (§ 12 for samsvarserklæring) er allerede korrekt — L3 må harmoniseres.

**ELE3030-konsekvens:** Eksamen tester ofte «hva skal gjøres ved ferdigstillelse?» — feil § gir feil svaralternativ.

---

### P0-2 — NEK 400-61 er utdatert; gjeldende er NEK 400-6

**Alvorlighet:** Kritisk — feil delnorm i NEK 400:2022.

**Fakta:** NEK 400:2022 har **NEK 400-6 Verifikasjon** (side 327 i preview). Betegnelsen **NEK 400-61** tilhører eldre IEC 60364-6-61-struktur (2010/2018).

**Berørte steder:**

| Linje (ca.) | Sted |
|-------------|------|
| 176 | L2 hoveddeler-tabell: «Kontroll \| NEK 400-61» |
| 244 | L2 eksamensfeller |
| 275 | L3 header |
| 307, 317 | L3 tabell og brødtekst |

**Anbefaling:** Erstatt **NEK 400-61** med **NEK 400-6** (ev. «kap. 61» kun som historisk fotnote — ikke anbefalt for ELE3030). Phase 1 Batch 2 bruker **NEK 400-612** — også utdatert; harmoniser modulen mot **400-6** ved P0-retting.

**⚠️ [VERIFISER]:** Konkrete målekrav (isolasjon, R_PE, RCD) bør ikke angis med tall uten tabellhenvisning til NEK 400-6 — L3 er korrekt på prinsipper, men paragrafnummer må oppdateres.

---

### P0-3 — NEK 400-722 for våtrom er feil i NEK 400:2022

**Alvorlighet:** Kritisk — kandidat pekes til feil delstandard.

**Fakta (NEK 400:2022 preview):**

| Delnorm | Tema |
|---------|------|
| **NEK 400-7-701** | Områder som inneholder badekar og/eller dusj |
| **NEK 400-7-722** | Forsyning av elektriske kjøretøy (lading) |

**Berørte steder (722 som våtrom):** L2 tabell (177), praktisk eksempel (189), huskeregler (250–253), L6 type 2, topp 10 (#4), moduloppsummering (810).

**Kontekst:** I eldre NEK-utgaver ble **722** brukt om våtrom i norsk praksis. I **2022-utgaven** er nummeret **omdisponert** til elbil-lading. Dokumentet sier «gjeldende NEK 400» og krever VERIFISER — men bruker 722 konsekvent uten migrasjonsnote.

**Anbefaling:**

- Primærreferanse våtrom: **NEK 400-7-701**
- Legg inn én kort note: «I eldre utgaver: 722 = våtrom» — kun for montører med gammel bok, ikke som eksamenssvar
- Oppdater alle huskeregler «722 = våtrom» → **701 = våtrom**

**ELE3030-konsekvens:** Kapittelplassering er en av de seks oppgavetypene i L6 — feil nummer er direkte eksamensfelle i revers.

---

## 4. P1 — Bør forbedres

### P1-1 — NEK 700-514 / NEK 700-512 (utdatert serie)

**Steder:** L2 (185, 217), L5 header (549).

**Problem:** **NEK 700-514** (ytre påvirkninger) tilhører eldre NEK 700-serie. I **NEK 400:2022** ligger ytre påvirkninger i **NEK 400-5**:

- **Kap. 512** — Driftsforhold og ytre påvirkninger (utstyr)
- **Kap. 522** — Valg og montasje av ledningssystemer ut fra ytre påvirkninger

**Anbefaling:** Erstatt NEK 700-514 med **NEK 400-5 kap. 512 / 522** (eller «NEK 400-5-51»). L5 header siterer **NEK 700-512** — samme problem; skal være **400-5 kap. 512** eller **Tillegg 52B/56D** for installasjonsmetoder.

**Phase 1-konsistens:** Samme feil i `THEORY_EXPANDED_PHASE1.md` (flagget i THEORY_REVIEW_PHASE1.md K2) — rett begge ved harmonisering.

---

### P1-2 — «600-serien» og delnorm-tabell (NEK 400:2022-struktur)

**Sted:** L2 (154, 164–177).

**Problem:** «600-serien» refererer til **IEC 60364**-nummerering, ikke NEK 400:2022 delnavn. Tabellen lister **NEK 400-41, 400-42** osv. — i 2022 er korrekt form **NEK 400-4-41**, **NEK 400-5-52** (eller kapittelnummer 411, 521).

**Anbefaling:** Introducer **NEK 400-1 … 400-8** som hovedstruktur; behold kap. 41/43/52/54 som **kapittelnummer** (elektrikere kjenner disse), men merk at de ligger i del 4 og 5.

---

### P1-3 — FEL § 13 vs § 12 for dokumentasjon til eier

**Sted:** L3 tabell (309): «Dokumentasjon til eier | **FEL § 13**».

**Fakta:** **§ 12** krever at erklæring og dokumentasjon **overleveres eier**. **§ 13** regulerer **oppbevaring** (eiers plikt).

**Anbefaling:** «Overlevering til eier» → **§ 12**; «Oppbevaring» → **§ 13**.

---

### P1-4 — FEL ↔ NEK-kobling: § 21 og kap. 41

**Sted:** L2 tabell (197).

**Vurdering:** **Korrekt i prinsipp** — § 21 (beskyttelse mot støt ved feil) ↔ NEK 400-4 beskyttelse (411 ff.). Presiser at **direkte berøring** (§ 20) og **indirekte/feil** (§ 21) begge hører under NEK 400-4 kap. 41 — ikke bare § 21.

---

### P1-5 — L1: «NEK 400 kap. 41–43 … tabeller»

**Sted:** L1 linje 67.

**Problem:** Tabeller for strømføring ligger i **kap. 52 / Tillegg 52B**, ikke kap. 43 (overstrøm).

**Anbefaling:** «kap. 43 = vern · kap. 52 = tabeller».

---

### P1-6 — Referansemetoder A/B/C (forenklet)

**Sted:** L5 (567–574).

**Vurdering:** Forenklingen er **pedagogisk akseptabel** for intro, men:

- **Metode A** i NEK = innebygd i isolert vegg — korrekt som «lavest Iz»
- **Metode B** = rør — OK for bolig
- **Metode C** = fri luft — i NEK ofte **klamret på vegg** (C) vs **bæres av kabel** — nyanser utelatt

**Risiko:** «Rør i isolert vegg kan være A» (L5 linje 634) er **riktig** — god P1-tekst, behold.

---

### P1-7 — Iz-tabellverdier (⚠️ [VERIFISER])

**Sted:** L4 linje 441–450.

**Kontroll mot IEC 60364-5-52 / typisk Tillegg 52B (ref. metode B, kobber PVC):**

| Tverrsnitt | Dokument | Typisk 52B ref. B | Vurdering |
|------------|:--------:|:-----------------:|-----------|
| 1,5 mm² | ~15 A | 17–18 A (B1) / lavere ved A | **~15 A** kan være lavt for ref. B — mulig metode A |
| 2,5 mm² | ~21 A | ~21–24 A | **OK** for ref. B |
| 4 mm² | ~28 A | ~28–32 A | **OK** |
| 6 mm² | ~36 A | ~36–46 A | **OK** (avhenger av metode) |

**Anbefaling:** Behold VERIFISER-markering. Oppgave på eksamen gir ofte tabell — ikke endre tall uten 52B-oppslag. Merk eksplisitt **installasjonsmetode B1/B2** ved publisering.

**Konsistens Phase 1:** Samme ~21 A for 2,5 mm² i `kabel-dimensjonering` — modulen er intern konsistent.

---

### P1-8 — Grupperingsfaktor 0,65 (⚠️ [VERIFISER])

**Sted:** L5 linje 587, 611.

**Kontroll:** For **4 belastede kurser** i samme føring er **0,65** standard IEC/NEK reduksjonsfaktor (tabell for gruppering) — **sannsynlig korrekt**.

**Anbefaling:** Behold som veiledende; legg til «jf. NEK 400 Tillegg 52B/52C, tabell gruppering» ved verifisering. Eksempelet (21 × 0,65 ≈ 13,7 A < B16) er **matematisk og faglig konsistent**.

---

### P1-9 — L6 scenario B10→B20: pedagogikk vs. presisjon

**Sted:** L6 linje 735–747.

**Vurdering:** Iz ≈ 21 A, In = 20 A → **Iz ≥ In oppfylt**. Dokumentet sier «marginelt OK» og peker på **årsakssøk** og **FEL § 23** — **god ELE3030-pedagogikk** (maskering av overlast).

**P1-forbedring:** Presiser at hovedfeilen er **In hevet uten å løse Ib/årsak**, ikke nødvendigvis brudd på Iz ≥ In alene. Unngå at kandidat tror B20 alltid er feil på 2,5 mm².

---

### P1-10 — Manglende kryssreferanse NEK 405 / elkontroll

**Sted:** Modulen generelt.

**Vurdering:** L3 nevner verifikasjon ved ferdigstillelse (§ 12) — korrekt. **Periodisk kontroll** (NEK 405) er utenfor modulscope, men én setning om skill **ferdigstillelse (400-6)** vs **periodisk elkontroll (405)** ville styrket K01.

---

### P1-11 — L6 «80 % av NEK-spørsmål»

**Sted:** L6 linje 793.

**Problem:** Uspesifisert mål — ikke direkte feil, men vanskelig å verifisere.

**Anbefaling:** Formuler som «de fleste» eller knytt til modulens 40 planlagte spørsmål.

---

## 5. P2 — Kosmetisk

| ID | Sted | Merknad |
|----|------|---------|
| P2-1 | L2 | «NEK 400-712 solceller» — korrekt i 2022; OK |
| P2-2 | L1 | «FEL § 23 krever vern» — presiser «beskyttelse mot overstrøm» |
| P2-3 | L4 | «Lang kurs → spenningfall» — henvis til Phase 1 `kabel-dimensjonering` for formel |
| P2-4 | L3 | «Små jobber unntatt» som felle — FEL krever kontroll også ved endring; presiser «ingen generelt unntak for små endringer» |
| P2-5 | Modul | Versjon 1.0.0 — etter P0-retting: bump til 1.0.1 |
| P2-6 | Referanser | Linje 826 — generisk VERIFISER; legg til «NEK 400:2022» eksplisitt |

---

## 6. ⚠️ [VERIFISER] — status per markering

| # | Sted | Påstand | Status | Anbefaling |
|---|------|---------|--------|------------|
| V1 | L4:441 | Iz-tabellverdier | **Delvis** | 2,5/4/6 mm² OK for ref. B; 1,5 mm² — sjekk metode. Behold disclaimer |
| V2 | L5:587 | Gruppering/temperaturfaktorer | **Sannsynlig OK** | 0,65 for 4 kurser stemmer med standard tabell |
| V3 | L5:611 | «f.eks. 0,65» | **Sannsynlig OK** | Merk tabellkilde ved publisering |
| V4 | Ref:826 | Gjeldende NEK-utgave | **Avklart** | Skal være **NEK 400:2022** — P0-2 og P0-3 følger av dette |
| V5 | (konvensjon L14) | Alle VERIFISER-påstander | — | Utvid review til **FEL §** etter P0-1 retting |

---

## 7. Regneeksempler — verifikasjon

| Leksjon | Eksempel | Beregning | Resultat |
|---------|----------|-----------|:--------:|
| L4 | Stue 3000 W | Ib = 3000/230 = 13,0 A | ✅ |
| L4 | Veggovn 4000 W | Ib = 4000/230 = 17,4 A | ✅ |
| L4 | B16 vs Ib | 17,4 > 16 → vern for lite | ✅ |
| L4 | Bereder 5500 W | Ib = 23,9 A; Iz 21 < In 25 → oppgrader 4 mm² | ✅ |
| L5 | Gruppering 4×2,5 | 21 × 0,65 = 13,65 ≈ 13,7 A < 16 A | ✅ |

**Ingen matematiske feil funnet.**

---

## 8. FEL ↔ NEK-sammenheng — moduloversikt

| FEL | Dokument bruker | NEK 400 (anbefalt 2022) | Status |
|-----|-----------------|-------------------------|:------:|
| § 10 | L1 — metode | NEK 400 generelt | ✅ |
| § 9 | L3 — feilaktig «verifikasjon» | Ansvar | ❌ P0-1 |
| § 12 | L1 header, L3 delvis | NEK 400-6 | ⚠️ § 9 konflikt |
| § 13 | L3 tabell — dokumentasjon | Oppbevaring | ⚠️ P1-3 |
| § 21 | L2 | NEK 400-4-41 | ✅ |
| § 22 | L2, L4 | NEK 400-4-42 / kap. 52 | ✅ |
| § 23 | L2, L4, L6 | NEK 400-4-43 | ✅ |
| § 27 | L2, L4, L6 | NEK 400-5 kap. 525 / 52F | ✅ |

**Sterk side:** L1 hierarki FEL → NEK → internkontroll er **eksamensmessig korrekt** og matcher Phase 1 `fel-innledning`.

**Svak side:** Verifikasjonskoblingen (L3, L6) undergraver ellers god FEL ↔ NEK-modell.

---

## 9. ELE3030-relevans

| Kriterium | Score | Kommentar |
|-----------|:-----:|-----------|
| Dekker planlagte læringsmål (arkitektur) | 10/10 | Alle 6 leksjoner matcher PHASE2_CONTENT_ARCHITECTURE |
| K01 planlegging/dokumentasjon | 9/10 | L3 sterk etter P0-retting |
| K02 risiko/beskyttelse | 9/10 | L4–L5 Iz/forlegning kjerneeksamen |
| Oppgavetyper L6 | 10/10 | Seks typer dekker typisk ELE3030 NEK-andel (8–12 %) |
| Eksamensfeller | 9/10 | Topp 10-tabell verdifull — etter P0-oppdatering |
| Phase 1-kobling | 8/10 | Forutsetninger nevnt; mangler eksplisitt lenke til §8 eksamensstrategi i brødtekst (nevnt L679) |

**Konklusjon:** Høy eksamensrelevans — innholdet treffer ELE3030 godt når P0 er rettet.

---

## 10. Eksamensfeller — kvalitet

| Leksjon | Antall feller | Vurdering |
|---------|:-------------:|-----------|
| L1 | 5 | ✅ Klassiske FEL/NEK/internkontroll |
| L2 | 5 | ⚠️ #5 (verifikasjon) — P0 |
| L3 | 5 | ⚠️ #1 (§ 9) — P0 |
| L4 | 5 | ✅ Sterke Iz/vern-feller |
| L5 | 5 | ✅ Gruppering/temperatur |
| L6 | 10 | ⚠️ #4 (722), #6 (§ 9) — P0 |

**Unngå dobbeltelling:** Etter retting vil L6 #4 og L2 «våtrom»-felle gi **701** som riktig svar — styrker modulen.

---

## 11. Praktiske elektriker-eksempler

| Leksjon | Eksempel | Realisme | Faglig |
|---------|----------|:--------:|:------:|
| L1 | Garasjekurs 2,5 mm² «alltid» | ✅ | ✅ |
| L2 | Utendørs stikk terrasse | ✅ | ⚠️ NEK 700-514 → P1-1 |
| L3 | Nytt bad ferdigstilles | ✅ | ⚠️ § 9 → P0-1 |
| L4 | Stuekurs + veggovn | ✅ | ✅ |
| L5 | Fire kurser i stålrør | ✅ | ✅ |
| L6 | B10→B20 vaskemaskin | ✅ | ✅ (P1-9 presisering) |

**Samlet:** Eksemplene er **typiske montørscenarioer** — godt egnet for målgruppen.

---

## 12. Leksjon-for-leksjon

### L1 — `fel-nek-forhold`

| Score | Verdi |
|-------|-------|
| Faglig korrekthet | **8 / 10** |
| ELE3030-relevans | **10 / 10** |
| Forklaringskvalitet | **9 / 10** |

**Styrker:** Hierarki-diagram, § 10 korrekt, internkontroll-skille, garasjeeksempel.

**Avvik:** P1-5 (tabeller i kap. 43).

---

### L2 — `nek-struktur`

| Score | Verdi |
|-------|-------|
| Faglig korrekthet | **5 / 10** |
| ELE3030-relevans | **10 / 10** |
| Forklaringskvalitet | **8 / 10** |

**Styrker:** Navigasjonslogikk, FEL ↔ NEK-tabell, huskeregler 41/43/52/54.

**Avvik:** P0-2, P0-3, P1-1, P1-2.

---

### L3 — `normkrav-praksis`

| Score | Verdi |
|-------|-------|
| Faglig korrekthet | **5 / 10** |
| ELE3030-relevans | **9 / 10** |
| Forklaringskvalitet | **9 / 10** |

**Styrker:** Skal/bør/kan, bad-ferdigstillelse, rekkefølge verifiser→dokumenter→erklær.

**Avvik:** P0-1, P0-2, P1-3.

---

### L4 — `tabelloppslag-iz`

| Score | Verdi |
|-------|-------|
| Faglig korrekthet | **8 / 10** |
| ELE3030-relevans | **10 / 10** |
| Forklaringskvalitet | **9 / 10** |

**Styrker:** Iz ≥ In ≥ Ib-prosess, bereder-regneeksempel, konsistens Phase 1.

**Avvik:** P1-7 (VERIFISER tall).

---

### L5 — `forlegning-faktorer`

| Score | Verdi |
|-------|-------|
| Faglig korrekthet | **7 / 10** |
| ELE3030-relevans | **9 / 10** |
| Forklaringskvalitet | **8 / 10** |

**Styrker:** 5-trinns prosess, næringsbygg-gruppering, varmt loft.

**Avvik:** P1-1 (700-512 header), P1-8 (VERIFISER).

---

### L6 — `nek-eksamen`

| Score | Verdi |
|-------|-------|
| Faglig korrekthet | **6 / 10** |
| ELE3030-relevans | **10 / 10** |
| Forklaringskvalitet | **9 / 10** |

**Styrker:** Seks oppgavetyper, topp 10, eksamensdag-huskeregler, syntese.

**Avvik:** P0-1, P0-3, P1-9, P1-11.

---

## 13. Rettingssjekkliste (for THEORY_NEK400_PHASE2.md)

```
[ ] P0-1: Erstatt «FEL § 9 (verifikasjon)» med «FEL § 12» — 7 steder
[ ] P0-2: Erstatt «NEK 400-61» med «NEK 400-6» — 5 steder
[ ] P0-3: Erstatt «NEK 400-722 (våtrom)» med «NEK 400-7-701» — 8+ steder
[ ] P1-1: NEK 700-514/512 → NEK 400-5 kap. 512/522
[ ] P1-2: Oppdater struktur-tabell til 400-1…400-8
[ ] P1-3: Dokumentasjon til eier → FEL § 12 (oppbevaring § 13)
[ ] P1-5: L1 — tabeller i kap. 52, ikke 43
[ ] P1-7: Verifiser 1,5 mm² mot Tillegg 52B
[ ] Bump versjon til 1.0.1 etter retting
```

---

## 14. Konklusjon

`THEORY_NEK400_PHASE2.md` er **pedagogisk moden** og **høyt relevant for ELE3030**, med **solide regneeksempler** og **god modulstruktur**. Publisering uten retting vil imidlertid lære kandidater **feil FEL-paragraf for verifikasjon** og **feil NEK-del for våtrom** — to temaer som går igjen på teoriprøven.

**Anbefaling:** Gjennomfør P0-retting i kildedokumentet, deretter P1-harmonisering med Phase 1 (700-serie, 400-6). Quiz-produksjon (40 spørsmål) kan starte parallelt når P0 er lukket.

---

## Referanser

- [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md)
- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md)
- [THEORY_REVIEW_PHASE1.md](./THEORY_REVIEW_PHASE1.md)
- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md)
- FEL — Lovdata (verifisert 2026-06-14): § 9, § 10, § 12, § 21–23, § 27
- NEK 400:2022 Preview — nek.no (delstruktur, 7-701 vs 7-722, NEK 400-6)
