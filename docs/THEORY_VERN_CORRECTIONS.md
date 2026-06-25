# El-Teori — Vern teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_VERN_REVIEW.md](./THEORY_VERN_REVIEW.md)  
**Måldokument:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** Alle P1 lukket. Ingen SQL. Ingen quiz.

---

## Oppsummering

| Kategori | Antall funn | Rettet | Status |
|----------|:-----------:|:------:|:------:|
| **P0** | 0 | — | ✅ Ingen |
| **P1** | 5 | 5 | ✅ Lukket |
| **P2** | 4 | 1 | Delvis (P2-1 skrivefeil) |

**Versjon:** `THEORY_VERN_PHASE2.md` oppdatert til **1.0.1**.

---

## P1 — Rettinger

### P1-1 — Ik → Im (magnetisk utløsning)

| | |
|---|---|
| **Problem** | L1 tabell brukte **Ik** om magnetisk utløsningsområde — forveksles med kortslutningsstrøm **Ik** i anlegget |
| **Rettelse** | Tabell endret til **Im**. Lagt til symbolskille: **Im** = vernets magnetiske terskel · **Ik** = kortslutningsstrøm i anlegget |
| **Referanse** | IEC 60898; NEK 400-4-43 |
| **Endrede steder** | L1 tabell + ny forklaring under tabell; L3 presisert Ik/Im; L5 eksamensfelle (Ik, Im, tid, In) |

---

### P1-2 — L6 B20-regneeksempel

| | |
|---|---|
| **Problem** | «B20 max (fortsatt > Iz!)» var feil — B20 oppfyller 21 ≥ 20 ≥ 18 |
| **Rettelse** | Analyse skiller hovedfeil (In > Iz) fra løsning: B20 **teknisk OK**, B16 **anbefalt margin**, B25/C25 fortsatt uforsvarlig |
| **Endrede steder** | L6 praktisk eksempel — Eksamensscenario |

**Før:**
> Nedgrader In til B20 max (fortsatt > Iz!) → faktisk B16

**Etter:**
> Velg In ≤ Iz. B20 oppfyller 21 ≥ 20 ≥ 18. B16 gir mer margin. B25/C25 er fortsatt uforsvarlig.

---

### P1-3 — L5 Icn vs Ik min

| | |
|---|---|
| **Problem** | Hovedvern «tåler kortslutning» ble knyttet til **Ik min** — feil begrep (Ik min/Ia gjelder Zs-betinget rask utkobling på kurs) |
| **Rettelse** | Hovedvern: **Icn** (bryteevne) dimensjonert for forventet **Ik** i tavle. Zs/Ia skilt ut → jording-modul |
| **Endrede steder** | L5 hovedvern-funksjoner; L6 oppslagstabell (Zs/Ia) |

---

### P1-4 — NEK 400:2022 kap. 531/536 og RCD-selektivitet

| | |
|---|---|
| **Problem** | Kapittelnummer uten 2022-kontekst — usikkerhet om 531 vs 411 |
| **Verifikasjon** | NEK 400:2022 Preview + NEK endringsnotat 2022: **531** og **536** er gyldige i **NEK 400-5-53**. Kap. **411** (automatisk utkobling) ligger i **NEK 400-4-41**. Kap. **536** = koordinering/selektivitet mellom vern |
| **Rettelse** | L4 header: NEK 400-4-41 (kap. 411) + NEK 400-5-53 (kap. 531, 536). L5 header: NEK 400-4-43 + NEK 400-5-53 (kap. 536). L4 brødtekst forklarer 411 vs 531/536 |
| **Endrede steder** | L4 header + faglig teori; L5 header |

**NEK 400:2022 mapping (verifisert):**

| Delstandard | Kapittel | Innhold |
|-------------|----------|---------|
| NEK 400-4-41 | 411 | Automatisk utkobling (funksjonelle krav) |
| NEK 400-5-53 | 531 | Utstyr for beskyttelse mot elektrisk sjokk (RCD) |
| NEK 400-5-53 | 536 | Koordinering av vern — selektivitet |
| NEK 400-4-43 | 43 | Beskyttelse mot overstrøm |

---

### P1-5 — B vs C-karakteristikk presisert

| | |
|---|---|
| **Problem** | «C gir dårligere beskyttelse» var for absolutt |
| **Rettelse** | C har høyere **Im** → ved samme In og If utløser C **senere** magnetisk enn B. C er riktig ved innrush — feil på ren boliglast uten behov |
| **Endrede steder** | L1 karakteristikk C |

---

## P2 — Kosmetikk

| ID | Beskrivelse | Status |
|----|-------------|:------:|
| P2-1 | «u brukelig» → «ubrukelig» (L2) | ✅ Rettet |
| P2-2 | Irn introdusert uten senere bruk | ⏸ Beholdt — nyttig i L1-tabell |
| P2-3 | IEC 60947-2 uten kobling (L3) | ⏸ Beholdt — industri-hint |
| P2-4 | Kun ett fullt regneeksempel | ⏸ Beholdt — quiz kan utvide |

---

## Verifikasjon etter korreksjon

| Sjekk | Resultat |
|-------|----------|
| P0 gjenstår | **0** |
| P1 gjenstår | **0** |
| Im/Ik symbolskille | ✅ |
| L6 B20 matematikk | ✅ 21 ≥ 20 ≥ 18 |
| Icn vs Ik min | ✅ |
| NEK 400:2022 531/536 | ✅ Verifisert |
| FEL § 12 / § 21 / § 23 | ✅ Uendret korrekt |
| B/C presisering | ✅ |

---

## Post-korreksjon vurdering

| Nivå | Antall | Status |
|------|:------:|:------:|
| **P0** | **0** | ✅ |
| **P1** | **0** | ✅ |
| **P2** | **3** | Kosmetisk — ikke blokkerende |

### Status

**KLAR FOR QUIZ**

**Godkjent for videre produksjon:** 2026-06-14

**Neste steg:** [QUIZ_DRAFT_VERN.md](./QUIZ_DRAFT_VERN.md) (40 spørsmål, K05, ≥50 % scenario)
