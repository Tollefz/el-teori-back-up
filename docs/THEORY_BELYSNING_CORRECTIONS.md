# El-Teori — Belysning teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_BELYSNING_REVIEW.md](./THEORY_BELYSNING_REVIEW.md)  
**Måldokument:** [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** P1 lukket · relevante P2 lukket. Ingen SQL. Ingen quiz. Ingen mikroleksjoner. Ingen nye leksjoner.

---

## Før / etter

| Kategori | Før (v1.0.0 review) | Etter (v1.0.1) |
|----------|:-------------------:|:--------------:|
| **P0** | 0 | **0** |
| **P1** | 10 | **0** (10 lukket) |
| **P2** | 5 | **0** (5 lukket) |

**Versjon:** `THEORY_BELYSNING_PHASE2.md` oppdatert til **1.0.1**.

**Status etter korreksjon:** **KLAR FOR QUIZ**

---

## P0 — Kritiske rettinger

**Ingen P0 funnet i review — ingen endringer nødvendig.**

---

## P1 — Forbedringer (alle lukket)

### P1-1 — Arkitekturavvik: T14 planla 5 leksjoner / 25 spørsmål + DALI

| | |
|---|---|
| **Problem** | CONTENT_ARCHITECTURE T14 sa 5 leksjoner / 25 spørsmål + DALI. Teori hadde 6 canonical / ~40 uten DALI-dybde. |
| **Rettelse** | **Leksjonsplan v1.0.1 (canonical sprintstruktur)** med eksplisitt sprint-tabell (6 leks, ~40 spørsmål, DALI utenfor scope). T14 referanse korrigert (var feilaktig T09). |
| **Endrede steder** | Modulheader |

---

### P1-2 — Kompetansemål: K05 + K06 + K08

| | |
|---|---|
| **Problem** | Teori sa K05+K06+K08; COMPETENCY_MAPPING listet kun K06 for `belysning`. |
| **Rettelse** | **Autoritativ kompetanse-tabell** i modulheader med rolle per K-kode og leksjoner. Moduloppsummering: L1 får **K06**. Metadata-notat for seed/quiz `competence_refs`. COMPETENCY_MAPPING-sync ved quiz-fase (utenfor denne korreksjonen). |
| **Endrede steder** | Modulheader, moduloppsummering L1 |

---

### P1-3 — Lux-tabell uverifisert

| | |
|---|---|
| **Problem** | Ni romtyper med bastante lx-intervaller uten pensumkilde. |
| **Rettelse** | **Primær tabell: kvalitativ** (lav/middels/høy). **Sekundær tabell:** veiledende lx med **⚠️ [VERIFISER]** per rad og kolonne «Kilde». Pensum-linje: test **«høyere enn generell»**, ikke eksakt lx uten verifisering. L6 quiz-design-tabell: eksakt lx-stems forbudt uten pensum. |
| **Endrede steder** | L3 faglig teori, læringsmål, «Hva kandidaten må kunne», L6 quiz-design |

---

### P1-4 — Lysstoff lm/W: kilde vs. system

| | |
|---|---|
| **Problem** | 80–100 lm/W for T8 beskrev rør alene — system inkl. ballast lavere. |
| **Rettelse** | Tabell: **~80–100 (rør)** · **~70–85 (system)**. Næringsscenario: fjernet bastante T8 lm-tall; peker på **høyere lm per armatur** ⚠️ VERIFISER. |
| **Endrede steder** | L2 tabell, L2 praktisk eksempel |

---

### P1-5 — Halogen lm/W inkonsistens L1 vs. L2

| | |
|---|---|
| **Problem** | L1: ~12 lm/W (600 lm/50 W). L2 tabell: ~15–25 lm/W. |
| **Rettelse** | Harmoniser: **~15–25 lm/W** med note **GU10 ofte ~12–15**. L1 eksempel: **750 lm / 50 W (~15 lm/W)**. LED-erstatning **500 lm / 5 W** — sammenlign **lm/W**, ikke kWh-prosent. |
| **Endrede steder** | L1 praktisk eksempel, L2 tabell, L2 energieffektivitet |

---

### P1-6 — Overlapp `vekselstrom-effekt`

| | |
|---|---|
| **Problem** | lm/W, kWh og «90 % lavere effekt» dupliserte vekselstrøm L3. |
| **Rettelse** | **Modulgrense-blokker** i L1, L2, L4. L1: K06 uten kWh-regning. L2: lm/W-eksempel uten prosent besparelse. L4: kWh → vekselstrøm. **L6 quiz-design-tabell** med eksplisitt ❌ for kWh/Ib-stems i `belysning`. |
| **Endrede steder** | L1 integrasjon, L2 energieffektivitet + modulgrense, L4 integrasjon, L6 quiz-design |

---

### P1-7 — Overlapp installasjon: sum W → Ib

| | |
|---|---|
| **Problem** | L3/L6 scenario med 104 W / 71 W inviterer til Ib-quiz i belysning. |
| **Rettelse** | Scenario omdøpt til **«modulgrense»**-notater. Integrasjonstabell L3: B16-spørsmål = modulgrense. L6 integrert scenario: **peke Ib** — **ikke regn**. Quiz-design: ❌ «B16 for 104 W». |
| **Endrede steder** | L3 integrasjon + praktisk eksempel, L6 integrert scenario + quiz-design |

---

### P1-8 — NEK 400 kapittelhenvisninger

| | |
|---|---|
| **Problem** | NEK 400-5/400-7/400-4-41 uten kapittel; IP-soner uavklart. |
| **Rettelse** | L2: **NEK 400-7-701** (våtrom/soner/IP). L3: **NEK 400-7-715** + NS 8200. Referanser-footer utvidet. Sonenummer fortsatt ⚠️ VERIFISER — quiz skal **ikke** teste sone uten pensum. |
| **Endrede steder** | L2 regelverk, L2 integrasjon, L3 regelverk, referanser |

---

### P1-9 — Phase 1 `belysning` slug usikker

| | |
|---|---|
| **Problem** | «belysning (intro hvis P1 finnes) ⚠️» — ingen P1-modul funnet i repo. |
| **Rettelse** | Forutsetninger: **ingen dedikert P1 `belysning`**. Dekning via `effekt-energi` + `inntak-kurser`. «Relatert Phase 1»-tabell oppdatert uten usikker slug. |
| **Endrede steder** | Modulheader forutsetninger, «Relatert Phase 1» |

---

### P1-10 — Minimum last dimmer produktspesifikt

| | |
|---|---|
| **Problem** | «40 W min» presentert som universell fasit. |
| **Rettelse** | «f.eks. 40–400 W» + **⚠️ [VERIFISER: les merkeplate]** + «produsentavhengig». |
| **Endrede steder** | L5 praktisk eksempel |

---

## P2 — Kosmetisk (alle lukket)

### P2-1 — L3 markdown bold ødelagt

| | |
|---|---|
| **Rettelse** | «**Dimensjonering av antall**» → ren overskrift uten nested bold. |
| **Sted** | L3 |

---

### P2-2 — Moduloppsummering L1 manglet K06

| | |
|---|---|
| **Rettelse** | L1 rad: **K06 ✅** (lm/W i L1). |
| **Sted** | Moduloppsummering |

---

### P2-3 — L4 parallelkoblet bryter

| | |
|---|---|
| **Rettelse** | «parallelkoblet bryter» lagt til med henvisning `kretsskjemaer-symboler`. |
| **Sted** | L4 bryter-seksjon |

---

### P2-4 — Pipeline: CORRECTIONS-dokument

| | |
|---|---|
| **Rettelse** | Dette dokumentet opprettet. |
| **Sted** | — |

---

### P2-5 — L2 CFL-tabell manglet `\|`

| | |
|---|---|
| **Rettelse** | CFL-rad avsluttet korrekt med `\|`. |
| **Sted** | L2 tabell |

---

## Gjenstående ⚠️ [VERIFISER] (bevisst åpne)

Følgende krever **ekstern pensumkilde** før quiz med **eksakte tall**:

| # | Tema | Anbefaling ved quiz |
|---|------|---------------------|
| V1 | NS 8200 utgave/kapittel | Bruk kvalitativ lux til pensum er låst |
| V3 | Ra 80+ minimum | OK som veiledende — bekreft mot pensum |
| V5 | LED levetid L70 | Produsentdata — ikke quiz-fasit |
| V6 | NEK 400-7-701 soner/IP | Ikke test sonenummer uten pensum |
| V7 | Veiledende lx-tabell | Kun etter NS 8200/NEK 400-7-715 sync |
| V11 | Dimmer min-last | «Les merkeplate» — ikke fast watt |

---

## Anbefalt workflow (neste steg)

1. ~~THEORY_BELYSNING_CORRECTIONS.md~~ ✅
2. ~~THEORY_BELYSNING_PHASE2.md v1.0.1~~ ✅
3. Sync **COMPETENCY_MAPPING.md** (`belysning` → K05, K06, K08 delvis) ved quiz-start
4. Sync **CONTENT_ARCHITECTURE.md** T14 (6 leks / ~40 spørsmål) ved seed-fase
5. Start **QUIZ_DRAFT_BELYSNING.md** — følg L6 quiz-design-tabell

---

## Referanser

- [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1
- [THEORY_BELYSNING_REVIEW.md](./THEORY_BELYSNING_REVIEW.md) v1.0.0
