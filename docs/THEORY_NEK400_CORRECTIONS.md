# El-Teori — NEK 400 teori: korreksjonslogg

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [THEORY_NEK400_REVIEW.md](./THEORY_NEK400_REVIEW.md)  
**Måldokument:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.0 → **v1.0.1**

**Scope:** P0 lukket · P1 rettet der faglig grunnlag forelå. Ingen SQL, seed eller quiz.

---

## Oppsummering

| Kategori | Antall funn | Rettet | Status |
|----------|:-----------:|:------:|:------:|
| **P0** | 3 | 3 | ✅ Lukket |
| **P1** | 11 | 9 | ✅ Faglige rettet; 2 uten endring (beholdt med begrunnelse) |
| **P2** | 6 | 2 | Delvis (inkludert i P1 der overlapp) |

**Versjon:** `THEORY_NEK400_PHASE2.md` oppdatert til **1.0.1**.

---

## P0 — Kritiske rettinger

### P0-1 — FEL § 9 vs § 12 (verifikasjon)

| | |
|---|---|
| **Problem** | § 9 ble brukt som kilde for verifikasjon/kontroll. § 9 handler om **ansvar** — hvem forskriften retter seg mot. |
| **Rettelse** | Verifikasjon/kontroll/prøving knyttes til **FEL § 12**. § 9 brukes kun der **ansvar** er poenget. |
| **Referanse** | FEL § 9 «Ansvar — Hvem forskriften retter seg mot»; FEL § 12 «Kontroll. Erklæring om samsvar. Dokumentasjon» — Lovdata |

**Endrede steder:**

| Leksjon | Endring |
|---------|---------|
| L2 | Eksamensfelle: «Verifikasjon = NEK 400-6 + **FEL § 12**» (var § 9) |
| L3 | Header, tabell, brødtekst, eksamensfeller, oppsummering — § 12 for kontroll; § 9 for ansvar |
| L6 | Type 5, topp 10 (#6), huskeregler — **FEL § 12** |

**Ny tekst (L3):** Skiller eksplisitt § 12 (hva skal kontrolleres) og § 9 (hvem er ansvarlig).

---

### P0-2 — NEK 400-61 → NEK 400-6

| | |
|---|---|
| **Problem** | **NEK 400-61** tilhører eldre IEC 60364-6-struktur (2010/2018). |
| **Rettelse** | Alle referanser til verifikasjonsdelen endret til **NEK 400-6**. |
| **Referanse** | NEK 400:2022 Preview — «NEK 400-6 Verifikasjon» (nek.no) |

**Endrede steder:**

| Leksjon | Endring |
|---------|---------|
| L2 | Hoveddeler-tabell, eksamensfeller |
| L3 | Header, tabell, brødtekst |
| L6 | Type 5 (NEK 400-6) |

---

### P0-3 — NEK 400-722 våtrom → NEK 400-7-701

| | |
|---|---|
| **Problem** | I **NEK 400:2022** er **7-722 = elbillading**, ikke våtrom. Våtrom ligger i **NEK 400-7-701**. |
| **Rettelse** | Primærreferanse våtrom: **7-701**. **7-722** beholdt kun for elbillading + migrasjonsnote om eldre utgaver. |
| **Referanse** | NEK 400:2022 Preview — NEK 400-7-701 «Områder som inneholder badekar og/eller dusj»; NEK 400-7-722 «Forsyning av elektriske kjøretøy» |

**Endrede steder:**

| Leksjon | Endring |
|---------|---------|
| L2 | Spesialdeler-tabell, FEL↔NEK, navigasjon, eksempler, feller, huskeregler, oppsummering |
| L6 | Type 2, topp 10 (#4), huskeregler |
| Modul | Oppsummeringstabell: **701** erstatter **722** for våtrom |

**Lagt til:** Merknad om at våtrom het **722** i eldre utgaver — for montører med gammel bok, ikke som ELE3030-svar.

---

## P1 — Forbedringer (faglig rettet)

### P1-1 — NEK 700-514 / NEK 700-512 → NEK 400-5

| | |
|---|---|
| **Problem** | NEK 700-serien er utdatert for ytre påvirkninger i 2022-strukturen. |
| **Rettelse** | **NEK 400-5 kap. 512 / 522** (ytre påvirkninger, IP). L5 header: Tillegg 52B/56D + kap. 522. |
| **Referanse** | NEK 400:2022 Preview — kap. 512 «Driftsforhold og ytre påvirkninger», kap. 522 «Valg og montasje … ut fra ytre påvirkninger» |

**Endrede steder:** L2 (spesialdeler, terrasseeksempel, typiske feil), L5 (header).

---

### P1-2 — «600-serien» → NEK 400-1 … 400-8

| | |
|---|---|
| **Problem** | «600-serien» er IEC 60364-begrep, ikke NEK 400:2022 delnavn. |
| **Rettelse** | L2 omskrevet med **NEK 400-1 … 400-8**-struktur; kap. 41/43/52/54 beholdt som faglig navigasjon. |
| **Referanse** | NEK 400:2022 Preview; nek.no produktside (delstruktur 400-1 … 400-8) |

**Endrede steder:** L2 (hele struktur-seksjonen).

---

### P1-3 — FEL § 13 vs § 12 (dokumentasjon)

| | |
|---|---|
| **Problem** | § 13 ble brukt for overlevering til eier; § 13 regulerer **oppbevaring**. |
| **Rettelse** | Overlevering → **§ 12**; eiers oppbevaringsplikt → **§ 13** (egen tabellrad). |
| **Referanse** | FEL § 12 (overlevering); FEL § 13 (oppbevaring) — Lovdata |

**Endrede steder:** L3 tabell «Hva er obligatorisk».

---

### P1-4 — FEL § 20–21 og kap. 41

| | |
|---|---|
| **Problem** | Kun § 21 var listet; direkte berøring (§ 20) utelatt. |
| **Rettelse** | Tabellrad: **§ 20–21** Beskyttelse mot sjokk → Kap. 41. |
| **Referanse** | FEL kap. V; NEK 400-4 kap. 41 — Lovdata / NEK 400:2022 |

**Endrede steder:** L2 FEL ↔ NEK-tabell.

---

### P1-5 — Tabeller i kap. 43 (L1)

| | |
|---|---|
| **Problem** | L1 sa at kap. 41–43 inkluderer «tabeller» — tabeller ligger i **kap. 52 / Tillegg 52B**. |
| **Rettelse** | Skilt vern (41–43) og tabeller (52 / 52B). |
| **Referanse** | NEK 400:2022 Tillegg 52B «Strømføringsevner» |

**Endrede steder:** L1 faglig teori.

---

### P1-6 — Referansemetoder A/B/C

| | |
|---|---|
| **Vurdering** | Forenkling **beholdt** — pedagogisk akseptabel for intro. Ingen endring. |
| **Referanse** | THEORY_NEK400_REVIEW.md — «behold» |

---

### P1-7 — Iz-tabellverdier

| | |
|---|---|
| **Problem** | 1,5 mm² ~15 A kan være lavt for ref. B; metode ikke spesifisert. |
| **Rettelse** | Tabell merket **referansemetode B1/B2**; 1,5 mm² endret til **~15–18 A**; VERIFISER peker til **Tillegg 52B**. |
| **Referanse** | NEK 400:2022 Tillegg 52B; IEC 60364-5-52 |

**Endrede steder:** L4 tabell og VERIFISER-linje.

---

### P1-8 — Grupperingsfaktor 0,65

| | |
|---|---|
| **Problem** | Manglet tabellkilde. |
| **Rettelse** | Henvisning til **Tillegg 52B/52C**; 0,65 for 4 kurser **beholdt** (standard reduksjonsfaktor). |
| **Referanse** | IEC 60364-5-52 / NEK 400:2022 Tillegg 52B/52C grupperingstabell |

**Endrede steder:** L5 gruppering og praktisk eksempel.

---

### P1-9 — L6 scenario B10→B20

| | |
|---|---|
| **Problem** | Kunne leses som «B20 alltid feil på 2,5 mm²» selv om Iz ≥ In kan være oppfylt. |
| **Rettelse** | Analyse presisert: hovedfeil = **In hevet uten årsakssøk**, ikke nødvendigvis brudd på Iz ≥ In. |
| **Referanse** | FEL § 23; THEORY_NEK400_REVIEW.md P1-9 |

**Endrede steder:** L6 eksamensscenario-tabell.

---

### P1-10 — NEK 405 / elkontroll

| | |
|---|---|
| **Problem** | Skill ferdigstillelse vs periodisk kontroll manglet. |
| **Rettelse** | Ny avsnitt i L3: **FEL § 12 + NEK 400-6** (ferdigstillelse) vs **NEK 405** (periodisk elkontroll). |
| **Referanse** | NEK 400:2022; NEK 405-serien (elkontroll) — nek.no |

**Endrede steder:** L3 faglig teori.

---

### P1-11 — «80 % av NEK-spørsmål»

| | |
|---|---|
| **Problem** | Uspesifisert mål uten kilde. |
| **Rettelse** | «**De fleste** NEK-relaterte spørsmål» + knytning til modulens 40 planlagte spørsmål. |
| **Referanse** | PHASE2_CONTENT_ARCHITECTURE.md |

**Endrede steder:** L6 «Hva kandidaten må kunne».

---

## P2 — Inkludert der relevant

| ID | Endring |
|----|---------|
| P2-2 | L1: «vern mot overstrøm» → «beskyttelse mot overstrøm» (FEL § 23) |
| P2-4 | L3/L6: presisert at FEL § 12 krever kontroll også ved **endring** — ikke generelt unntak for små jobber |
| P2-5 | Versjon bump 1.0.0 → **1.0.1** |
| P2-6 | Referanser: eksplisitt **NEK 400:2022** og link til review |

---

## Ikke endret (bevisst)

| Element | Begrunnelse |
|---------|-------------|
| P1-6 referansemetoder | Pedagogisk forenkling — review anbefaler behold |
| Konkrete Iz-tall (2,5 = 21 A osv.) | Konsistent med Phase 1; VERIFISER-markering beholdt |
| Phase 1-dokumenter | Utenfor scope — harmonisering av THEORY_EXPANDED_PHASE1 anbefales separat |

---

## Verifikasjon etter retting

| Sjekk | Resultat |
|-------|:--------:|
| Ingen «FEL § 9» som verifikasjonskilde | ✅ |
| Ingen «NEK 400-61» | ✅ |
| Våtrom → 7-701 (722 kun elbil + historikk) | ✅ |
| Ingen NEK 700-514/512 | ✅ |
| § 12 / § 13 dokumentasjon korrekt | ✅ |
| Versjon 1.0.1 | ✅ |

---

## Referanser

- [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1
- [THEORY_NEK400_REVIEW.md](./THEORY_NEK400_REVIEW.md)
- FEL — Lovdata: § 9, § 12, § 13, § 20–23, § 27
- NEK 400:2022 Preview — https://www.nek.no/wp-content/uploads/2022/05/Preview_NEK-4002022.pdf
