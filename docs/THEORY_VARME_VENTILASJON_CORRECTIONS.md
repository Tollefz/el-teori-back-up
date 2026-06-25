# El-Teori — Varme og ventilasjon teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_VARME_VENTILASJON_REVIEW.md](./THEORY_VARME_VENTILASJON_REVIEW.md)  
**Måldokument:** [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** P1 lukket · relevante P2 lukket. Ingen SQL. Ingen quiz. Ingen mikroleksjoner. Ingen nye leksjoner.

---

## Før / etter

| Kategori | Før (v1.0.0 review) | Etter (v1.0.1) |
|----------|:-------------------:|:--------------:|
| **P0** | 0 | **0** |
| **P1** | 10 | **0** (10 lukket) |
| **P2** | 5 | **0** (5 lukket) |

**Versjon:** `THEORY_VARME_VENTILASJON_PHASE2.md` oppdatert til **1.0.1**.

**Status etter korreksjon:** **KLAR FOR QUIZ**

---

## P0 — Kritiske rettinger

**Ingen P0 funnet i review — ingen endringer nødvendig.**

---

## P1 — Forbedringer (alle lukket)

### P1-1 — Arkitekturavvik: T15 planla 5 leksjoner / 25 spørsmål

| | |
|---|---|
| **Problem** | CONTENT_ARCHITECTURE T15 sa 5 leksjoner / 25 spørsmål med eldre slug-navn. Teori hadde 6 canonical / ~40 uten eksplisitt sprint-tabell. |
| **Rettelse** | **Leksjonsplan v1.0.1 (canonical sprintstruktur)** med sprint-tabell: 6 leksjoner, ~40 spørsmål, sort_order 15, canonical slugs. T15 avvik dokumentert — canonical tabell er autoritativ for sprint. |
| **Endrede steder** | Modulheader, sprint-tabell |

---

### P1-2 — Kompetansemål: K05 + K06 + K08

| | |
|---|---|
| **Problem** | Teori sa K05+K06+K08; COMPETENCY_MAPPING listet kun K06 for `varme-ventilasjon` og eldre slug-navn. |
| **Rettelse** | **Autoritativ kompetanse-tabell** i modulheader med rolle per K-kode og leksjoner. Metadata-notat for seed/quiz `competence_refs`. Moduloppsummering med K05/K06/K08 per leksjon. COMPETENCY_MAPPING-sync ved quiz-fase (utenfor denne korreksjonen). |
| **Endrede steder** | Modulheader, moduloppsummering |

---

### P1-3 — NEK 400-8 og kapittelhenvisninger

| | |
|---|---|
| **Problem** | NEK 400-8 (varme) referert uten verifisering — usikker i NEK 400:2022-struktur. |
| **Rettelse** | **NEK 400-8 fjernet.** Erstattet med **400-7-712** (varmekabel) og **400-7-701** (våtrom). Eksplisitt notat i L2 og referanser. Quiz: **ikke** test «NEK 400-8» som fasit. |
| **Endrede steder** | L1, L2, referanser |

---

### P1-4 — TEK17 uten §-henvisning

| | |
|---|---|
| **Problem** | TEK17 nevnt for luftskifte/energi uten § — risiko for bastante paragrafpåstander i quiz. |
| **Rettelse** | **Prinsippnivå** i L1, L3, L4: «tilfredsstillende luftskifte», «behov for avtrekk i våtrom» — **uten §-nummer i quiz**. Alle TEK17-påstander merket ⚠️ [VERIFISER: pensumutdrag ELE3030]. |
| **Endrede steder** | Modulheader, L1 regelverk, L3 regelverk + scenario, L4 regelverk, referanser |

---

### P1-5 — W/m² og effektintervaller uverifisert

| | |
|---|---|
| **Problem** | Tabell med 80–150 W/m² og effektintervaller uten pensumanker — risiko for feil quiz-fasit. |
| **Rettelse** | Tabellkolonne omdøpt til «Typisk effekt» med **⚠️ [VERIFISER: produsent/såle]** per rad. **Pensum-linje W/m²** etter tabell. L6 quiz-design: ❌ «Eksakt W/m² uten pensum». Quiz tester **systemvalg og føler/termostat**, ikke eksakte tall. |
| **Endrede steder** | L2 tabell, L2 pensum-linje, L6 quiz-design |

---

### P1-6 — Overlapp `vekselstrom-effekt` (kWh / W vs kWh)

| | |
|---|---|
| **Problem** | L1 viste E = P × t og «10 kWh»-eksempel — overlapper vekselstrøm L3 og P1 `effekt-energi`. |
| **Rettelse** | **Modulgrense-blokker** i L1 (vekselstrom, installasjon, P1). **10 kWh-regneeksempel fjernet** — kun kvalitativ W vs kWh. L6 quiz-design: eksplisitt ❌ for kWh-regning og «2000 W × 5 h». |
| **Endrede steder** | L1 faglig teori + integrasjon, L6 quiz-design |

---

### P1-7 — Overlapp installasjon/vekselstrøm: sum W → Ib

| | |
|---|---|
| **Problem** | L2 hytte-scenario og L6 integrert scenario inviterer til Ib-quiz i varme-modul. |
| **Rettelse** | L2 scenario omdøpt til **«modulgrense-eksempel»** — peker dimensjonering, regner ikke. L6 integrert scenario: **Ib/vern deferred**. Quiz-design: ❌ «3× 2000 W → Ib?» / «B16 for 2500 W?». |
| **Endrede steder** | L2 praktisk eksempel, L6 integrert scenario + quiz-design |

---

### P1-8 — Overlapp Phase 1 `effekt-energi` / `inntak-kurser`

| | |
|---|---|
| **Problem** | L1 gjentok W/kWh intro — quiz-risiko for identiske P1-stems. |
| **Rettelse** | **Phase 2 vs. Phase 1**-notat i header. Modulgrense i L1. **Relatert Phase 1**-tabell: P2 tester **varmeoverføring, systemvalg, ventilasjon** — **ikke** «hva er watt» alene. |
| **Endrede steder** | Modulheader, L1, «Relatert Phase 1» |

---

### P1-9 — NS-EN 13779 / 15242 relevans uklar

| | |
|---|---|
| **Problem** | NS-EN referert i L3 — ukjent ELE3030-pensum for montør. |
| **Rettelse** | **NS-EN 13779 / 15242 nedtonet** — eksplisitt «ikke ELE3030 pensum». Behold **TEK17 + prinsipp**. Ingen quiz-stems som krever NS-EN-referanse. |
| **Endrede steder** | L3 regelverk |

---

### P1-10 — Gulvtemp max 27 °C og L5 feilsøksscenario

| | |
|---|---|
| **Problem** | 27 °C maks uverifisert; L5-scenario med gulvføler max 28 °C vs rom 22 °C kunne forveksles med nåværende gulvtemp. |
| **Rettelse** | L4: **gulvbegrensning (max-temp)** med ⚠️ [VERIFISER] — «typisk ca. 27 °C», **ikke universell fasit**. L5 scenario omskrevet: **setpunkt 20 °C, rom 22 °C → termostat satisfied** + alternative årsaker. |
| **Endrede steder** | L4 praktisk eksempel, L5 praktisk eksempel |

---

## P2 — Kosmetisk (alle lukket)

### P2-1 — L2 tabell ⚠️ uten [VERIFISER]-tekst

| | |
|---|---|
| **Rettelse** | Tabellceller får full **⚠️ [VERIFISER: …]** per rad (produsent, såle, NEK). |
| **Sted** | L2 tabell |

---

### P2-2 — Moduloppsummering L1 og inneklima

| | |
|---|---|
| **Rettelse** | L1 rad: **inneklima-oversikt → L3** i K08-kolonne. Kjernebeskrivelse: **W vs kWh (kvalitativt)**. |
| **Sted** | Moduloppsummering |

---

### P2-3 — L3 balansert eksamensfelle formulering

| | |
|---|---|
| **Rettelse** | «Balansert = tilfeldig ubalanse uten styring» → **koordinert tilluft + avtrekk** — ikke bare «mer avtrekk enn tilluft». |
| **Sted** | L3 eksamensfeller |

---

### P2-4 — Pipeline: CORRECTIONS-dokument

| | |
|---|---|
| **Rettelse** | Dette dokumentet opprettet. |
| **Sted** | — |

---

### P2-5 — L5 «affected kurs»

| | |
|---|---|
| **Rettelse** | «affected kurs» → **«berørt kurs»**. |
| **Sted** | L5 feilsøkingsmodell |

---

## Modulgrenser (P1-5+ — samlet)

| Modul | Hva som pekes bort | Hvor |
|-------|-------------------|------|
| `vekselstrom-effekt` | E = P × t, kWh-regning, Ib, cos φ | L1, L6 |
| `installasjon` / `vern-selektivitet` | Sum W → Ib, B16, Iz, kabeldim | L1, L2, L6 |
| `belysning` | lm, lx, dimmer | L1, L6 |
| `maaling-feilsoking` | Måleprosedyre, isolasjon, CAT | L1, L3, L5, L6 |
| **VVS** | m³/h, kanal, trykkfall | L3, L6 |
| **Varmepumpe** | COP, SCOP, kulde | L2, L3, L6 |
| **KNX/DALI** | Bus, smarthus | L4, L6 |

---

## Gjenstående ⚠️ [VERIFISER] (bevisst åpne)

Følgende krever **ekstern pensumkilde** før quiz med **eksakte tall eller normreferanser**:

| # | Tema | Anbefaling ved quiz |
|---|------|---------------------|
| V1 | TEK17 ventilasjon/energi | Prinsipp — **ikke §-nummer** uten pensum |
| V3 | NEK 400-7-712 varmekabel | Kritisk for K05 — bekreft utgave |
| V4 | NEK 400-7-701 våtrom soner/IP | **Ikke** test sonenummer uten pensum |
| V5 | 80–150 W/m² gulvvarme | **Systemvalg** — ikke eksakt W/m² |
| V6 | Panelovn avstand brennbart | Produsent/NEK-linje |
| V8 | Varmegjenvinning %-tall | **Prinsipp** — ikke % |
| V9 | Gulv max 27 °C våtrom | Produsent/pensum — **ikke universell fasit** |
| V11 | Isolasjonsmåling RCD-gulvvarme | Defer til `maaling-feilsoking` |

---

## Beholdt uendret (krav)

| Element | Status |
|---------|--------|
| 6 leksjoner | ✅ canonical slugs uendret |
| ELE3030-nivå | ✅ |
| VVS utenfor scope | ✅ |
| Varmepumper utenfor scope | ✅ |
| KNX/DALI utenfor scope | ✅ |
| Ingen quiz | ✅ — kun teori v1.0.1 |

---

## Anbefalt workflow (neste steg)

1. ~~THEORY_VARME_VENTILASJON_CORRECTIONS.md~~ ✅
2. ~~THEORY_VARME_VENTILASJON_PHASE2.md v1.0.1~~ ✅
3. Sync **COMPETENCY_MAPPING.md** (`varme-ventilasjon` → K05, K06, K08 delvis) ved quiz-start
4. Sync **CONTENT_ARCHITECTURE.md** T15 (6 leks / **20 spørsmål**) ved seed-fase
5. ~~Start **QUIZ_DRAFT_VARME_VENTILASJON.md**~~ ✅ — **20 spørsmål**, KLAR FOR REVIEW

---

## Referanser

- [THEORY_VARME_VENTILASJON_PHASE2.md](./THEORY_VARME_VENTILASJON_PHASE2.md) v1.0.1
- [THEORY_VARME_VENTILASJON_REVIEW.md](./THEORY_VARME_VENTILASJON_REVIEW.md) v1.0.0
- [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md) — mal
