# Leksjonsreview V2 — Sjekkliste

**Status:** Obligatorisk før publisering av enhver ELE3030-teorileksjon  
**Versjon:** 2.1.0  
**Standard:** [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) · [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md)  
**Resultat:** PASS / FAIL per punkt · **IMPORTKLAR** kun ved 0 FAIL

---

## Slik bruker du sjekklisten

1. Identifiser format: **befaring v3 (standard)** eller **7-blokker legacy**.
2. Gå gjennom **H (mikrolæring)** først — FAIL her stopper review.
3. Gå deretter A–G (legacy) eller **I (befaring)** etter format.
4. Ved **FAIL:** noter retting — ikke godkjenn før re-sjekket.

**Regel:** Ett enkelt FAIL = **IKKE IMPORTKLAR**.

---

## H. Mikrolæring og granularitet (påkrevd — all ny produksjon)

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| H1 | Leksjonen dekker **én distinkt eksamensidé** — gjenfortellbar i én setning | ☐ | ☐ |
| H2 | **1–2 quiz-spørsmål** knyttet (3 kun med dokumentert triplett-unntak) | ☐ | ☐ |
| H3 | **1–2 oppdrag** (3 kun triplett) | ☐ | ☐ |
| H4 | **150–250 ord** (maks **350** ved triplett) | ☐ | ☐ |
| H5 | Estimert lesetid **2–3 min** (maks **4** ved triplett) | ☐ | ☐ |
| H6 | **1 oppdrag ↔ 1 quiz** (primær) — ingen komprimert dobbelt-spørsmål-monolog | ☐ | ☐ |
| H7 | Tittel er **spiss** («Panelovn og brennbart») — ikke emne-bucket alene | ☐ | ☐ |
| H8 | «Ta med deg» handler om **samme idé** — ikke 4 regler fra 4 emner | ☐ | ☐ |
| H9 | Ingen grunn til **split** (flere systemer / scenario-typer / kapittel-følelse) | ☐ | ☐ |
| H10 | Triplett-unntak (3 idéer) **dokumentert** og **koherent idé-familie** — eller N/A | ☐ | ☐ |

**Automatisk FAIL:** H1, H2, H6 eller H9 feiler uten godkjent triplett (H10).

---

## I. Befaring v3 — struktur (påkrevd for `format: "befaring"`)

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| I1 | **Hook** finnes — kort scene-inngang | ☐ | ☐ |
| I2 | Hvert full oppdrag: **Situasjon → (Mange tror) → Tenk et øyeblikk → Montør → På prøven** | ☐ | ☐ |
| I3 | **Tenk et øyeblikk** i hvert full oppdrag (unntak: compact repetisjon — begrunnet) | ☐ | ☐ |
| I4 | **Montøren forklarer** — én idé per monolog | ☐ | ☐ |
| I5 | **På prøven** peker tilbake til scenen — kobler til quiz | ☐ | ☐ |
| I6 | **Ta med deg** — 1–3 punkter, samme idé | ☐ | ☐ |
| I7 | Montørstemme — ikke lærebok (jf. GOLD_STANDARD §4) | ☐ | ☐ |
| I8 | `quiz_ref` / quiz-liste matcher leksjonens **1–2** (eller 3 triplett) spørsmål | ☐ | ☐ |

---

## A. Struktur — 7 blokker (kun legacy V2)

*Hopp over A1–A10 hvis leksjonen er befaring v3 og I1–I8 er PASS.*

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| A1 | Alle **7 blokker** finnes i riktig rekkefølge | ☐ | ☐ |
| A2 | Blokk 1 heter **Hvorfor dette kommer på eksamen** | ☐ | ☐ |
| A3 | Blokk 2 heter **Det viktigste du må kunne** | ☐ | ☐ |
| A4 | Blokk 3 heter **Slik fungerer det** | ☐ | ☐ |
| A5 | Blokk 4 heter **Scenario fra virkeligheten** | ☐ | ☐ |
| A6 | Blokk 5 heter **Vanlig eksamensfelle** | ☐ | ☐ |
| A7 | Blokk 6 heter **Vanlige feil** | ☐ | ☐ |
| A8 | Blokk 7 heter **Husk dette** | ☐ | ☐ |
| A9 | Blank linje mellom hver blokk | ☐ | ☐ |
| A10 | Ingen ekstra seksjoner | ☐ | ☐ |

---

## B. Lengde og lesbarhet

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| B1 | Ord: **150–250** (standard) eller **≤350** (triplett) · legacy: kutt mot mikro | ☐ | ☐ |
| B2 | Ingen enkeltsetning over **20 ord** | ☐ | ☐ |
| B3 | Ingen avsnitt over **4 setninger** uten blank linje | ☐ | ☐ |
| B4 | Estimert lesetid **2–3 min** (standard) · maks **4 min** (triplett) | ☐ | ☐ |
| B5 | **Ett hovedscenario** per mikroleksjon (legacy: minst 1 i blokk 4) | ☐ | ☐ |
| B6 | **1–2 eksamensfeller** (legacy blokk 5) — én felle ofte nok for mikro | ☐ | ☐ |

---

## C. Forbudt innhold (automatisk FAIL)

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| C1 | **Ingen markdown:** `##`, `**`, tabeller, `>`, kodeblokker | ☐ | ☐ |
| C2 | **Ingen kompetansekoder:** K01–K15, «kompetansemål» | ☐ | ☐ |
| C3 | **Ingen modulgrenser** i brødtekst | ☐ | ☐ |
| C4 | **Ingen slugs** eller backticks rundt modulnavn | ☐ | ☐ |
| C5 | **Ingen versjon/metadata** i brødtekst | ☐ | ☐ |
| C6 | **Ingen arkitektur/repo**-referanser | ☐ | ☐ |
| C7 | **Ingen dokumentasjonsspråk** | ☐ | ☐ |
| C8 | **Ingen §-henvisninger** som hovedinnhold | ☐ | ☐ |

---

## D. Skrivestil og tone

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| D1 | **Erfaren elektriker → lærling** (du-form, felt-språk) | ☐ | ☐ |
| D2 | **Scenario før definisjon** | ☐ | ☐ |
| D3 | **Forståelse før formel** | ☐ | ☐ |
| D4 | **Aktive setninger** | ☐ | ☐ |
| D5 | **Ingen akademisk sjargong** uten felt-oversettelse | ☐ | ☐ |
| D6 | **Konkret** — sted, situasjon, tall der det hjelper | ☐ | ☐ |
| D7 | Lærlingen forstår **hvorfor dette teller på prøven** | ☐ | ☐ |

---

## E. Faglig kvalitet

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| E1 | Fagstoff **korrekt** for ELE3030 | ☐ | ☐ |
| E2 | Ingen **villedende forenklinger** | ☐ | ☐ |
| E3 | Eksamensfelle: **hvorfor distraktoren frister** | ☐ | ☐ |
| E4 | Eksamensfelle: **elimineringstips** | ☐ | ☐ |
| E5 | Scenario har **handling eller tanke** | ☐ | ☐ |
| E6 | Leksjonen dekker **eksamensidéen** quiz tester — ingen hull i *denne* leksjonen | ☐ | ☐ |
| E7 | Ingen **motstrid** mellom deler | ☐ | ☐ |
| E8 | Quiz-spørsmål for denne leksjonen **forberedt** — ikke overraskelse | ☐ | ☐ |

---

## F. Mobil og eksamensverdi

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| F1 | **Fullførbart på mobil-pause** (2–3 min + quiz) | ☐ | ☐ |
| F2 | **Ingen tekstvegg** | ☐ | ☐ |
| F3 | Scenario matcher **typisk prøveoppgave** for *denne* idéen | ☐ | ☐ |
| F4 | Etter én lesing: **(a)** gjenfortell én idé · **(b)** unngå én felle · **(c)** kjenne igjen quiz | ☐ | ☐ |
| F5 | Plain text / befaring-JSON uten lærebok-layout | ☐ | ☐ |

---

## G. Metadata (redaktør)

| # | Kriterium | PASS | FAIL |
|---|-----------|:----:|:----:|
| G1 | `summary` — **maks 25 ord**, mobilvennlig | ☐ | ☐ |
| G2 | `estimated_minutes`: **2–3** (standard) · **4** (triplett) | ☐ | ☐ |
| G3 | Quiz knyttet: **1–2** `lesson_id` (3 triplett) | ☐ | ☐ |
| G4 | Produksjonsmetadata **ikke** i lærlingstekst | ☐ | ☐ |
| G5 | Triplett-unntak **notert i review** hvis H10 | ☐ | ☐ |

---

## Oppsummering

| Seksjon | Punkter | PASS | FAIL |
|---------|:-------:|:----:|:----:|
| **H Mikrolæring** | 10 | | |
| **I Befaring v3** | 8 | | |
| A Legacy struktur | 10 | | |
| B Lengde | 6 | | |
| C Forbudt | 8 | | |
| D Skrivestil | 7 | | |
| E Faglig | 8 | | |
| F Mobil/eksamen | 5 | | |
| G Metadata | 5 | | |

**Ny produksjon (befaring):** H + I + B–G (A hoppes over).  
**Legacy V2:** H + A–G.

---

## Vedtak

| Felt | Verdi |
|------|-------|
| Leksjonstittel | |
| Format | ☐ befaring v3 · ☐ legacy 7-blokker |
| Eksamensidé (én setning) | |
| Quiz knyttet (ID) | |
| Ordtelling | |
| Triplett-unntak | ☐ Ja · ☐ Nei |
| FAIL-antall | |
| **Status** | ☐ **IMPORTKLAR** · ☐ **IKKE IMPORTKLAR** |
| Reviewer | |
| Dato | |

---

## Typiske FAIL og retting

| FAIL | Vanlig årsak | Retting |
|------|--------------|---------|
| H1 | Emne-bucket med 5 idéer | **Splitt** i mikroleksjoner |
| H6 | VV05+VV07 i én montør-monolog | **Splitt** — én idé per leksjon |
| H9 | Stue→bad→kjeller uten idé-sammenheng | Splitt eller dokumenter triplett |
| H4 | Over 250 ord, flere idéer | Splitt — ikke kutt montør til grums |
| I3 | Compact oppdrag uten aktiv læring for ny idé | Full oppdrag eller egen leksjon |
| B1 | Legacy 400+ ord | Kutt mot 250 eller splitt |
| C2 | «K06» i tekst | Fjern — bruk felt-språk |
| F4 | Lærling husker «emnet» ikke idéen | Skriv om — én scene, én poeng |

---

## Referanse

- [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md) — pedagogisk kontrakt
- [MICROLESSON_RESEARCH.md](./MICROLESSON_RESEARCH.md) — beslutningsgrunnlag
- [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) — skriveregler
