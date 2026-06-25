# Phase 2 Status Report — Måling og feilsøking

**Modul:** `maaling-feilsoking`  
**Dato:** 2026-06-14  
**Pipeline:** Teori → review → quiz → mikroleksjoner → seed → preflight

---

## Teori

**Fil:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.0

**Status:**

| | |
|---|---|
| Antall leksjoner | **6** (L1–L6) |
| Kompetansemål | **K05** |
| P0 | **2** |
| P1 | **9** |
| P2 | **5** |
| Faglig status | **IKKE klar for publisering** — gjennomsnitt faglig korrekthet **7,6 / 10** |

**Hovedproblem:** P0-1 (NEK 400-612 i leksjonsheadere, skal være 400-6) og P0-2 (feil TN-tolkning L–N/L–PE i L1). Quiz unngår P0-2; teori i DB vil lære feil uten v1.0.1.

---

## Theory Review

**Fil:** [THEORY_MAALING_REVIEW.md](./THEORY_MAALING_REVIEW.md) v1.0.0

**Status:**

| | |
|---|---|
| PASS / REVIEW / REJECT | **REVIEW** (L1 **FAIL** pga. P0; L2–L6 PASS* med P1-forbehold) |
| Viktigste funn | P0-1 NEK 400-612 · P0-2 spenningstolkning TN · P1-overlapp L4/L5 mot Phase 1 · modul-slug vs. arkitektur (`feilsoking-verifikasjon`) |
| Korrigert? | **Nei** — `THEORY_MAALING_CORRECTIONS.md` / v1.0.1 **mangler** |

---

## Quiz

**Fil:** [QUIZ_DRAFT_MAALING.md](./QUIZ_DRAFT_MAALING.md) v1.0.0

**Status:**

| | |
|---|---|
| Antall spørsmål | **40** |
| Scenario-andel | **70 %** (28/40) |
| Kompetansemål | **K05** (100 %) |
| Duplikater funnet? | **Ja** — 4 P1-nære (M05, M14, M23, M34); ingen hard duplikat mot NEK/jording/vern |

**Merk:** Kompakt fasitnøkkel har **6 avvik** mot spørsmålstekst (R-FASIT); seed bruker korrekt `**Riktig svar:**` per spørsmål.

---

## Quiz Review

**Fil:** [QUIZ_REVIEW_MAALING.md](./QUIZ_REVIEW_MAALING.md) v1.0.0

**Status:**

| | |
|---|---|
| PASS | **36** |
| REVIEW | **4** (M05, M14, M23, M34) |
| REJECT | **0** |
| Samlet score | **8,8 / 10** |

**Modulnivå:** R-FASIT (fasitnøkkel) · R-BIAS (svarfordeling 6/13/11/10). Mål 40 PASS **ikke nådd**.

---

## Mikroleksjoner

**Fil:** [QUIZ_EXPLANATIONS_MAALING_V1.md](./QUIZ_EXPLANATIONS_MAALING_V1.md) v1.0.0

**Status:**

| | |
|---|---|
| Antall mikroleksjoner | **40** |
| Gjennomsnittlig ordtelling | **~336 ord** (§2–8); min **252** |
| Struktur | **9 seksjoner** per spørsmål |
| Pedagogisk nivå | **9,2 / 10** — unike distraktor-forklaringer, 0 A/B/C/D i brødtekst |

---

## Pedagogisk Review

**Fil:** [PEDAGOGICAL_REVIEW_MAALING.md](./PEDAGOGICAL_REVIEW_MAALING.md) v1.0.0

**Status:**

| | |
|---|---|
| PASS | **40** |
| REVIEW | **0** |
| REJECT | **0** |
| Kritiske funn | Ingen blokkerende; P2: meta-språk i 6 spørsmål, kortere §2–4+§6 i L3–L6 |
| Boilerplate funnet? | **Nei** (ingen Vern-style generisk §6) |

---

## Seed-pakke

| Fil | Finnes |
|-----|:------:|
| `supabase/seed/phase2_maaling_lessons_content.sql` | ✅ |
| `supabase/seed/phase2_maaling_questions.sql` | ✅ |
| `supabase/seed/phase2_maaling_explanations_v1.sql` | ✅ |
| `supabase/seed/apply_phase2_maaling.sql` | ✅ |

**Status:** **Komplett? Ja**

**Generatorer:** `scripts/generate_phase2_maaling_seed.mjs` · `scripts/generate_phase2_maaling_preflight.mjs`

---

## Preflight

**Fil:** [PHASE2_MAALING_PREFLIGHT.md](./PHASE2_MAALING_PREFLIGHT.md)

| Kontroll | Resultat |
|----------|:--------:|
| lesson_slug-kollisjoner | **PASS** |
| seed_key-kollisjoner | **PASS** |
| lesson_id-oppslag | **PASS** |
| module_id-oppslag | **PASS** |
| explanation-match | **PASS** (40 INSERT = 40 UPDATE) |
| apply-rekkefølge | **PASS** |
| forventede antall | **PASS** |

**SQL-preflight:** **7/7 PASS — SAFE TO IMPORT** (statisk audit, ingen DB-kjøring)

---

## Importstatus

**Forventede tall etter import:**

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (`maaling-feilsoking`, sort_order 9) |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Alternativer | **160** |

**Status:** **IKKE KLAR** (modulnivå)

| Gate | Status |
|------|:------:|
| Seed SQL komplett + preflight | ✅ SAFE TO IMPORT |
| Teori P0 rettet (v1.0.1) | ❌ |
| Quiz 40 PASS + fasitnøkkel synket | ❌ |
| DB-import utført | ❌ |
| App-testing | ❌ |

*Seed kan teknisk importeres til dev/staging, men teori v1.0.0 inneholder P0-feil og bør ikke eksponeres for brukere før v1.0.1.*

---

## Neste steg

### 1. Før Supabase-import (dev OK, prod nein)

1. `THEORY_MAALING_CORRECTIONS.md` → **THEORY_MAALING_PHASE2.md v1.0.1** (P0-1, P0-2 minimum)
2. Regenerer `phase2_maaling_lessons_content.sql` etter teori v1.0.1
3. Valgfritt: omskriv quiz M05, M14, M23, M34 + synk fasitnøkkel → re-audit quiz
4. Kjør `apply_phase2_maaling.sql` i Supabase SQL Editor (etter `apply_all.sql` + Phase 1)

### 2. Før app-testing

1. Verifiser modul/leksjoner/spørsmål/mikroleksjoner i app (40 quiz + 9-seksjons forklaringer)
2. Stikkprøve L1 TN-tolkning og L3 PE mot teori v1.0.1
3. Sjekk `sort_order` 9 og ingen slug-kollisjon med P1 `maleteknikk/*`

### 3. Før produksjonsklar modul

1. Teori **REVIEW → PASS** (0 P0, P1 adressert eller akseptert)
2. Quiz **40 PASS** + pedagogisk review fortsatt 40/40
3. DB-import verifisert + manuell QA én leksjon per L1–L6
4. Avklar modul-slug vs. `PHASE2_CONTENT_ARCHITECTURE` (P2-04 `feilsoking-verifikasjon`)

---

**Oppsummert:** Pipeline **produsert til seed** med sterk quiz/mikroleksjon/preflight. **Blokkerende gjenstår:** teori P0 (v1.0.1) og quiz REVIEW (4 spørsmål + fasitnøkkel). Seed-pakken er **SQL-klar**; modulen er **ikke produksjonsklar**.
