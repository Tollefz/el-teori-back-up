# El-Teori — Kretsskjemaer teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_KRETSSKJEMA_REVIEW.md](./THEORY_KRETSSKJEMA_REVIEW.md)  
**Måldokument:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** P0 lukket · P1 lukket. Ingen SQL. Ingen quiz. Ingen mikroleksjoner.

---

## Oppsummering

| Kategori | Antall funn | Rettet | Status |
|----------|:-----------:|:------:|:------:|
| **P0** | 0 | — | ✅ Ingen funn |
| **P1** | 9 | 9 | ✅ Lukket |
| **P2** | 5 | 4 | Delvis (P2-5 lukket via dette dokumentet) |

**Versjon:** `THEORY_KRETSSKJEMA_PHASE2.md` oppdatert til **1.0.1**.

**Status etter korreksjon:** **KLAR FOR QUIZ**

---

## P0 — Kritiske rettinger

**Ingen P0 funnet i review — ingen endringer nødvendig.**

---

## P1 — Forbedringer (alle lukket)

### P1-1 — L1 praktisk eksempel: vern «står ut» vs. «slå av riktig vern»

| | |
|---|---|
| **Problem** | Scenario: tre gruppevern **står ut**, men steg 3 sa «**Slå av** riktig vern». Vern som allerede står ut er avspente — montøren skal **identifisere** og **bekrefte**, ikke slå av på nytt. |
| **Rettelse** | Steg 3 endret til «**Identifiser riktig vern/kurs** (K4 / B20) — **bekreft** at dette vernet står ut». |
| **Endrede steder** | L1 praktisk eksempel (steg 3) |

---

### P1-2 — Leksjonsplan avviker fra PHASE2_CONTENT_ARCHITECTURE

| | |
|---|---|
| **Problem** | Arkitektur P2-06 planlegger 5 leksjoner med andre slugs; teori har 6 leksjoner (`kursfortegnelse-dokumentasjon`, `styrestromsskjema`, `feilsoking-skjema`, `tegning-eksamen` m.fl.). |
| **Rettelse** | **Bevisst valg dokumentert** i modulheader: 6-leksjonsplan er **canonical** for Phase 2-sprinten. Seed/quiz skal følge teori-slugene. CONTENT_ARCHITECTURE oppdateres ved seed-fase — utenfor denne korreksjonen. |
| **Endrede steder** | Modulheader (tabell + «Leksjonsplan v1.0.1 (canonical)») |

---

### P1-3 — Phase 1-overlapp: `kretsskjema-grunnlag` (Q17–20)

| | |
|---|---|
| **Problem** | L1/L3/L6 repeterer P1-kjernepoeng uten tydelig «P1 intro — P2 dybde»-markør. Risiko for identiske quiz-stems. |
| **Rettelse** | Eksplisitt markør i L1 faglig teori: P1 Q17–20 dekket intro; Phase 2 tester **vernhierarki, kursidentitet og dokumentvalg** — ikke «hva er et kretsskjema generelt». |
| **Endrede steder** | L1 faglig teori (Phase 1/2-blokk) |

---

### P1-4 — Overlapp NEK 400-modul (dokumentasjon)

| | |
|---|---|
| **Problem** | L2 overlapper NEK L3 (samsvar vs. kursfortegnelse vs. internkontroll). |
| **Rettelse** | **Modulgrense-blokk** i L2: NEK = FEL-hierarki · Kretsskjema = tegningstyper og praktisk pakke. Quiz-differensiering dokumentert. |
| **Endrede steder** | L2 faglig teori (innledning) |

---

### P1-5 — Overlapp Måling-modul (feilsøking)

| | |
|---|---|
| **Problem** | L5 eliminasjonslogikk overlapper Måling L5 symptom→målevalg. |
| **Rettelse** | **Modulgrense-blokk** i L5: skjemaførst (dokument → vern → avspenning); Måling eier instrument/målepunkt. Quiz: enlinje/kursfortegnelse først, deretter henvisning til måling — ikke full megger-prosedyre. |
| **Endrede steder** | L5 faglig teori (innledning) |

---

### P1-6 — L4: «Garageport / motor» vs. modulscope

| | |
|---|---|
| **Problem** | Tabell nevnte «motor **startimpuls**» i bolig-scenario — modulheader sier **ikke motorstyring**. |
| **Rettelse** | Erstattet med **«Dørklokke / ringespole»** og **«Portåpner (symbol)»** — kontaktor/spole som symbol, **ikke** motor-dybde. |
| **Endrede steder** | L4 faglig teori (anvendelsestabell) |

---

### P1-7 — L5: RCD utløst — imprecis «gruppevern står ut»

| | |
|---|---|
| **Problem** | «RCD 1 og B12 og B16 **står ut**». Ved RCD-tripping står MCB ofte **inne** — kurser er spenningsløse uten at gruppevern har løst ut. |
| **Rettelse** | Scenario: «**RCD 1 står ut** · B12/B16 **spenningsløse** (vern kan stå inne)». Selektiv utløsning-seksjon og «Hva må kandidaten kunne» presisert. |
| **Endrede steder** | L5 praktisk eksempel, selektiv utløsning, læringsmål |

---

### P1-8 — NEK 400 dokumentasjon: mangler kapittelhenvisning

| | |
|---|---|
| **Problem** | L1/L2 refererte «NEK 400 (dokumentasjon)» uten kapittel. |
| **Rettelse** | L1/L2 headere: **NEK 400-5 / NEK 400-8** med ⚠️ [VERIFISER: gjeldende kapittel]. Pek til NEK-modulen for FEL-hierarki (L2 modulgrense). |
| **Endrede steder** | L1 header, L2 header |

---

### P1-9 — Symboler: én leksjon vs. arkitektur to (grunnlag + vern)

| | |
|---|---|
| **Problem** | L3 samler alle symboler; arkitektur skiller `symboler-grunnlag` og `symboler-vern`. |
| **Rettelse** | **Bevisst valg** dokumentert i L3: grunnlag + vern/RCD i én leksjon (6-leksjonsmodell). Quiz kan vekte vern-symboler uten egen leksjon. |
| **Endrede steder** | L3 (leksjonsstruktur-blokk), modulheader P1-2/P1-9 |

---

## P2 — Kosmetisk

| ID | Problem | Rettelse | Status |
|----|---------|----------|:------:|
| P2-1 | L5 «Skjema ** erstatter» — ekstra mellomrom | «Skjema **erstatter**» | ✅ |
| P2-2 | L6 «konkrret» | «konkret» | ✅ |
| P2-3 | Modulheader manglet jording-kilde | Lenke til `THEORY_JORDING_PHASE2.md` (PEN/N/PE i L1) | ✅ |
| P2-4 | L4 dobbel negasjon «valgfri … alltid» | «valgfri dokumentasjon **overalt**» | ✅ |
| P2-5 | CORRECTIONS-dokument manglet | Dette dokumentet | ✅ |

---

## Re-vurdering etter v1.0.1

| Metrikk | v1.0.0 (review) | v1.0.1 (etter korreksjon) |
|---------|:---------------:|:-------------------------:|
| **P0** | 0 | **0** |
| **P1** | 9 | **0** |
| **P2** | 5 | **0** (alle adressert eller lukket) |
| Faglig korrekthet (snitt) | 8,6 | **9,2** |
| Scenario-logikk | P1-1, P1-7 | **Lukket** |
| Modulgrenser (NEK/Måling/P1) | P1-3–5 | **Dokumentert i teori** |
| Leksjonsplan vs. arkitektur | P1-2, P1-9 | **Canonical 6-leksjon dokumentert** |

### Kontrollområde 1–8 (re-vurdert)

| # | Kontrollområde | v1.0.0 | v1.0.1 |
|---|----------------|:------:|:------:|
| 1 | Faglig korrekthet | PASS* | **PASS** |
| 2 | FEL-referanser | PASS | **PASS** |
| 3 | Dokumentasjonskrav | PASS* | **PASS*** |
| 4 | IEC/NEK-symboler | PASS* | **PASS** |
| 5 | ELE3030-relevans | PASS | **PASS** |
| 6 | Duplikater Phase 1 | PASS* | **PASS** |
| 7 | Duplikater NEK/Måling | PASS* | **PASS** |
| 8 | Pedagogikk + eksamensrelevans | PASS | **PASS** |

\* Kontrollområde 3: 12× `⚠️ [VERIFISER]` gjenstår før app-publisering — **blokkerer ikke quiz-produksjon** (samme mønster som Måling/Vern).

### Leksjonsscore (re-vurdert)

| Leksjon | Faglig | ELE3030 | Forklaring | v1.0.1 |
|---------|:------:|:-------:|:----------:|:------:|
| L1 Enlinjeskjema | 9 | 10 | 9 | **PASS** |
| L2 Kursfortegnelse | 9 | 10 | 9 | **PASS** |
| L3 Symboler | 9 | 10 | 9 | **PASS** |
| L4 Styrestrøm | 9 | 10 | 9 | **PASS** |
| L5 Feilsøking | 9 | 10 | 9 | **PASS** |
| L6 Eksamen | 9 | 10 | 9 | **PASS** |

**Status:** **KLAR FOR QUIZ** — teori v1.0.1 kan brukes som grunnlag for quiz-produksjon. Quiz-design skal følge modulgrense-notater (P1-3–5). Seed og CONTENT_ARCHITECTURE-sync er **separate steg**.

**Godkjent for videre produksjon:** 2026-06-14

---

## Endringsoversikt (fil)

| Område | Endring |
|--------|---------|
| Modulheader | v1.0.1, CORRECTIONS-lenke, jording-kilde, 6-leksjonsplan canonical |
| L1 | Phase 1/2-markør, NEK 400-5/8, praktisk eksempel steg 3 |
| L2 | NEK 400-5/8, modulgrense NEK |
| L3 | Leksjonsstruktur grunnlag+vern |
| L4 | Dørklokke/portåpner (ikke motor), typisk feil formulering |
| L5 | Modulgrense Måling, RCD-scenario, selektiv utløsning, skrivefeil |
| L6 | «konkret» |
| Modulfooter | Status KLAR FOR QUIZ |

---

## Referanser

- [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) v1.0.1
- [THEORY_KRETSSKJEMA_REVIEW.md](./THEORY_KRETSSKJEMA_REVIEW.md)
- [THEORY_MAALING_CORRECTIONS.md](./THEORY_MAALING_CORRECTIONS.md) (mal)
- [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) (modulgrense L2)
- [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) (modulgrense L5)
