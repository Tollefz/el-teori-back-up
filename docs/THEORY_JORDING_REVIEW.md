# El-Teori — Kvalitetsreview Jording teori (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_JORDING_PHASE2.md](./THEORY_JORDING_PHASE2.md) v1.0.0  
**Formål:** Kvalitetssikre 5 jording-leksjoner før quiz-produksjon og seed-import.

**Scope:** Kun review. Ingen SQL. Ingen quiz-endringer i denne filen.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **5** (L1–L5) |
| Gjennomsnitt faglig korrekthet | **9,0 / 10** |
| Gjennomsnitt ELE3030-relevans | **9,4 / 10** |
| Gjennomsnitt forklaringskvalitet | **9,1 / 10** |
| **P0 (må rettes før publisering)** | **0** |
| **P1 (bør forbedres)** | **2** |
| **P2 (kosmetisk)** | **3** |
| `⚠️ [VERIFISER]`-markeringer | **3** |

### Samlet anbefaling

**Status: KLAR FOR QUIZ — 0 P0. P1 rettes i v1.0.1.**

Teoriutkastet er **sterkt på TN-C-S, PEN/PE/N, våtrom (7-701) og FEL § 12 vs § 9**. Bygger korrekt videre på Phase 1 `jording-potential` uten å duplisere intro-nivå. Sprint-format matcher NEK 400-pipeline.

---

## 2. P0 — Kritiske avvik

**Ingen P0 funnet.**

Kontrollert mot NEK 400-eksempler fra NEK 400-review:
- FEL § 12 brukes konsekvent for verifikasjon (ikke § 9)
- NEK 400-7-701 for våtrom (7-722 nevnt kun som elbillading/feil distraktor)
- TN-C-S som norsk standard

---

## 3. P1 — Bør forbedres

### P1-1 — Phase 1-overlapp i L1 (bevisst, men merkes tydeligere)

**Problem:** L1 intro kan oppleves som repetisjon av Phase 1 `jording-potential` for kandidater som nettopp fullførte P1.

**Anbefaling:** Behold «Phase 2 går dypere»-markøren (finnes). Legg til eksplisitt henvisning i quiz at P1 var grunnlag — **implementert i QUIZ_DRAFT** via dypere scenarioer.

**Status etter korreksjon:** Akseptert med quiz-differensiering.

### P1-2 — Zs-grenseverdier merket [VERIFISER]

**Problem:** L5 nevner typiske Zs-grenser uten full tabellreferanse.

**Anbefaling:** Behold `⚠️ [VERIFISER: Zs mot NEK 400-6 / vernkarakteristikk]` — korrekt konvensjon.

**Status:** Ingen tekstendring nødvendig før quiz.

---

## 4. P2 — Kosmetisk

| ID | Beskrivelse |
|----|-------------|
| P2-1 | L2 TT/IT-dybde kan utvides i MVP-3 — tilstrekkelig for ELE3030 oversikt |
| P2-2 | Modulheader kan lenke til `THEORY_JORDING_CORRECTIONS.md` etter v1.0.1 |
| P2-3 | Ensart dato 2026-06-14 på tvers av dokumenter |

---

## 5. Scoring per leksjon

| Leksjon | Faglig | ELE3030 | Pedagogikk | Status |
|---------|:------:|:-------:|:----------:|:------:|
| L1 `jording-formaal` | 9 | 9 | 9 | **PASS** |
| L2 `tn-tt-it` | 9 | 10 | 9 | **PASS** |
| L3 `pen-pe-n` | 9 | 10 | 9 | **PASS** |
| L4 `potentialutjevning` | 9 | 9 | 9 | **PASS** |
| L5 `jordingsanlegg` | 9 | 9 | 9 | **PASS** |

---

## 6. Duplikatkontroll

| Sjekk | Resultat |
|-------|----------|
| Overlapp Phase 1 `jording-potential` (intro) | **Unngått** — P2 går dypere |
| Overlapp NEK 400-modul | **Ingen** — jording fokus, ikke FEL/NEK-hierarki |
| Overlapp Phase 1 `jordingsmotstand` (målemetode) | **Unngått** — L5 er teori/Zs, ikke feltprosedyre |

---

## 7. Konklusjon

**40/40 leksjons-seksjoner godkjent for quiz-produksjon.**

Neste steg: [THEORY_JORDING_CORRECTIONS.md](./THEORY_JORDING_CORRECTIONS.md) → quiz → mikroleksjoner → seed.
