# El-Teori — Kvalitetsreview utvidet teori (Phase 1, Sprint A)

**Versjon:** 1.1.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-publisering)  
**Kilde:** [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) (v1.1.0)  
**Formål:** Kvalitetssikre 10 utvidede leksjoner før Sprint B og seed-import.

**Scope:** Kun review. Ingen nye leksjoner. Ingen quiz.

---

## 0. Sprint B0 — P0-retting (2026-06-14)

Alle **P0-avvik** er rettet i `THEORY_EXPANDED_PHASE1.md` v1.1.0.

| ID | Leksjon | Status | Rettelse |
|----|---------|--------|----------|
| **P0-1** | `jordfeil-rcd` | ✅ **Rettet** | AC = sinusformet vekselstøm. A = AC + pulserende DC. B = A + glatt DC |
| **P0-2** | `beskyttelse-sjokk` | ✅ **Rettet** | SELV-tabell: generelt 50 V AC / 120 V DC vs. sone 0: 12 V AC / 30 V DC |
| **P0-3** | `kabel-dimensjonering` | ✅ **Rettet** | FEL § 11 (dispensasjon) → **§ 22, § 23, § 27** (verifisert mot Lovdata) |

**Verifisert mot Lovdata (FEL):**

| § | Tittel | Relevans for kabel |
|---|--------|-------------------|
| § 11 | Dispensasjon | ❌ Feilhenvisning (fjernet) |
| § 22 | Skadelige termiske virkninger | ✅ Overoppheting/brann |
| § 23 | Overstrøm | ✅ Vern dimensjonering |
| § 27 | Spenningsfall | ✅ Spenningsfall i forbrukerens anlegg |

**Oppdatert status:** P0 lukket. Seed-import kan vurderes etter valgfri P1-retting. Sprint B (neste 10 leksjoner) kan starte.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Leksjoner reviewet | **10** |
| Gjennomsnitt faglig korrekthet | **7,8 / 10** (etter P0) |
| Gjennomsnitt eksamensverdi | **9,2 / 10** |
| Gjennomsnitt forklaringskvalitet | **8,6 / 10** |
| Kritiske feil funnet | **0** (3 rettet i Sprint B0) |
| Moderate feil / forenklinger | **12** |
| FEL-referanser uten verifisert § | **6** |
| NEK 400-referanser som krever tabell/paragraf-sjekk | **18** |
| FSE-referanser | **0** (ingen — se §3) |
| Regneeksempler matematisk korrekte | **14 / 14** kontrollerte |

### Samlet anbefaling

**Status: P0 LUKKET — klar for Sprint B. P1 forbedringer anbefales før seed-import.**

Teoriutkastet er **sterkt på struktur, eksamensrelevans og regneeksempler**. Sprint B0 rettet **3 kritiske feil**. Gjenstående **P1-forbehold** (Iz-tabeller, FSE, sonefigur) bør adresseres parallelt med Sprint B.

**Anbefalt workflow:**

1. ~~Rett **kritisk feil** (RCD type AC) og **SELV-grenseverdier** umiddelbart~~ ✅ Sprint B0
2. Verifiser alle **FEL §** og **NEK 400**-henvisninger mot Lovdata / NEK 400:2022 (eller gjeldende utgave)
3. Merk **Iz-tabellverdier** og **Zs-grenser** med «sjekk tabell X» i stedet for konkrete tall uten kilde
4. Vurder **FSE-kobling** i internkontroll-leksjonen (P1)
5. Først deretter: importer til seed (`content_version: "2.0.0"`)

---

## 2. Metode

### 2.1 Kildekategorier

| Kategori | Symbol | Betydning |
|----------|--------|-----------|
| **FEL** | `[FEL]` | Forskrift om elektriske lavspenningsanlegg |
| **NEK 400** | `[NEK]` | NEK 400 (lavspenningsanlegg) |
| **FSE** | `[FSE]` | Forskrift om sikkerhet ved arbeid i og drift av elektriske anlegg |
| **Kilde** | `[KILDE]` | Generell påstand som krever offisiell eller normativ kilde |
| **IEC** | `[IEC]` | Internasjonale standarder (60898, 61008, 60449 osv.) |

### 2.2 Scoring

| Score | Faglig korrekthet | Eksamensverdi | Forklaringskvalitet |
|-------|-------------------|---------------|---------------------|
| 9–10 | Faglig solid, få forbehold | Kjerneeksamenstema | Tydelig, komplett, gode eksempler |
| 7–8 | Hovedsakelig korrekt, noen forenklinger | Høy relevans | God struktur, mindre hull |
| 5–6 | Vesentlige forbehold / feil | Middels | For tynt eller uklart |
| 1–4 | Alvorlige feil | Lav | Utilstrekkelig |

### 2.3 Regneeksempel-verifikasjon

Alle steg-for-steg-beregninger er kontrollert manuelt. Avvik er listet per leksjon.

---

## 3. FSE — dekning og vurdering

**Ingen av de 10 leksjonene refererer til FSE.**

| Leksjon | FSE-relevans | Vurdering |
|---------|--------------|-----------|
| `internkontroll-hms` | **Høy** — FSE kap. 2–3 (plikter, arbeidsrutiner) overlapper internkontroll og spenningsløst arbeid | Bør få `[FSE]`-referanse ved publisering |
| `beskyttelse-sjokk` | Lav — FSE er arbeidsregler, ikke installasjonskrav | Valgfri kryssreferanse |
| `arbeid-ved-spenning` *(Sprint B)* | **Høy** | Ikke i denne reviewen |
| Øvrige 8 leksjoner | Lav–ingen | FSE ikke påkrevd |

**Anbefaling:** Legg til FSE § 9–11 (spenningsløst arbeid) som støttekilde i `internkontroll-hms` — ikke som erstatning for internkontrollforskriften.

---

## 4. Leksjon-for-leksjon

---

### L1 — `installasjon/kabel-dimensjonering`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **8 / 10** |
| **Eksamensverdi** | **10 / 10** |
| **Forklaringskvalitet** | **9 / 10** |

#### Styrker

- Dimensjoneringsprosess Ib → In → Iz → spenningfall er korrekt oppbygget
- **FEL § 22, § 23, § 27 verifisert og korrigert** (Sprint B0)
- Regneeksempler er **matematisk korrekte** (verifisert)
- Eksamensfeller er realistiske og høyfrekvente
- Praktisk bereder-eksempel er typisk eksamensoppgave

#### Regneeksempel — verifikasjon

| Beregning | Resultat | Status |
|-----------|----------|--------|
| Ib = 5500/230 | 23,9 A | ✅ |
| ΔU = 2×25×18×0,0175/4 | 3,94 V (1,7 %) | ✅ |
| Ib = 3000/230 | 13,0 A | ✅ |
| ΔU = 2×16×35×0,0175/2,5 | 7,84 V (3,4 %) | ✅ |

**Merk:** Spenningsfall bruker **In (25 A)** i stedet for **Ib (23,9 A)** — konservativt og akseptabelt på eksamen, men bør nevnes som designvalg.

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «NEK 400 kap. 52» | `[NEK]` | NEK 400:2022 kap. 52 / 525 — bekreft kapittelnummer i gjeldende utgave |
| K2 | «FEL § 11» | `[FEL]` | ❌ **Var feil** — § 11 = dispensasjon. Dimensjonering: **§ 22, § 23, § 27** | ✅ Rettet v1.1.0 |
| K3 | «Iz ≈ 21 A for 3G2,5 i rør» | `[NEK]` | NEK 400 Tabell 52B — avhenger av **referansemetode** (B1/B2/C etc.) |
| K4 | «Iz ≈ 28 A for 3G4 i rør» | `[NEK]` | Samme tabell — må oppgis med metode |
| K5 | «Spenningsfall max 3 % belysning, 5 % andre» | `[NEK]` | NEK 400:525 — verifiser om 3/5 % eller **4 % total** i gjeldende utgave |
| K6 | «ρ = 0,0175 Ω·mm²/m» | `[KILDE]` | Standard kobverdi ved 20 °C — OK for intro |
| K7 | «Komfyr, EV-lader → dedikert kurs» | `[NEK]` `[FEL]` | NEK 400-823 / praksis — korrekt, men trenger paragraf |
| K8 | «C25 eller B25 for bereder» | `[NEK]` | Resistiv last → **B-kurve** normalt tilstrekkelig; C25 er defensivt valg |

#### Faglige forbehold

- **Iz-verdier uten tabellreferanse** — risiko for feil ved eksamen hvis metode avviker
- **FEL § 11** — sannsynlig feil paragrafhenvisning
- Duplisert regnelinje i teksten (redaksjonelt, ikke faglig)

#### Eksamensfeller — vurdering

| Felle | Realistisk? |
|-------|-------------|
| B16 = 16 A overalt | ✅ Svært vanlig |
| 2,5 mm² tåler 25 A | ✅ Vanlig feil |
| Spenningsfall ikke viktig | ✅ Realistisk |
| 3G2,5 = total tverrsnitt | ✅ Klassisk felle |

#### Før publisering

- [x] Rett FEL-paragrafhenvisning — Sprint B0
- [ ] Legg inn «NEK 400 Tabell 52B, metode B2» ved Iz-verdier (P1)
- [ ] Verifiser spenningfallsgrense i gjeldende NEK (P1)
- [ ] Fjern duplisert regnelinje (P1)

---

### L2 — `fel-forskrifter/jordfeil-rcd`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **8 / 10** |
| **Eksamensverdi** | **10 / 10** |
| **Forklaringskvalitet** | **9 / 10** |

#### Styrker

- Differanseprinsippet forklart godt
- 30 mA vs. 300 mA hierarki er eksamensrelevant
- **RCD type AC/A/B-tabell korrigert** (Sprint B0)
- Regneeksempel med 0,5×IΔn er korrekt (IEC 61008)
- Eksamensfeller er treffsikre

#### Regneeksempel — verifikasjon

| Beregning | Status |
|-----------|--------|
| 0,5 × 30 mA = 15 mA → utløsning ved 25 mA | ✅ |
| Utkobling ≤ 300 ms ved 30 mA | ✅ (IEC/NEK standardkrav) |

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «FEL § 22» | `[FEL]` | ✅ Sannsynlig korrekt (beskyttelse mot sjokk) — bekreft Lovdata |
| K2 | «NEK 400 kap. 41» | `[NEK]` | NEK 400-411 / kap. 41 — bekreft nummer i gjeldende utgave |
| K3 | «30 mA utkobling ≤ 300 ms» | `[NEK]` `[IEC]` | IEC 61008-1, NEK 400-411 |
| K4 | «Testknapp minst månedlig (bruker)» | `[KILDE]` | NEK 400 / brukerinfo — **brukerinstruks**, ikke nødvendigvis lovkrav for installatør |
| K5 | «A-type standard i nytt anlegg» | `[NEK]` | NEK 400-531 / krav siden 2018+ — verifiser gjeldende krav |
| K6 | RCD type AC/A/B tabell | `[IEC]` | ✅ Rettet v1.1.0 (var kritisk feil) |
| K7 | «N og PE aldri sammen unntatt hovedfordeling» | `[NEK]` `[FEL]` | TN-system — korrekt, NEK 400-542 |

#### Kritisk feil

| Feil | Tekst i utkast | Korrekt handling | Status |
|------|----------------|------------------|--------|
| **RCD type AC** | «Pulsiverende jordfeil (sinus)» | Type **AC** detekterer **sinusformet vekselstøms-jordfeil**. **Pulserende** jordfeil dekkes av type **A** | ✅ Rettet v1.1.0 |

#### Faglige forbehold

- Type B beskrevet korrekt som spesial (sol/EV)
- «Månedlig test» — presiser at det er **driftsansvar/bruker**, ikke installatørens dokumentasjonsplikt

#### Eksamensfeller — vurdering

| Felle | Realistisk? |
|-------|-------------|
| RCD = overspenningsvern | ✅ Klassisk |
| 16 A sikring mot jordfeil | ✅ Klassisk |
| 30 mA dreper | ✅ Vanlig misforståelse |

#### Før publisering

- [x] **RETT RCD type AC/A beskrivelse** (kritisk) — Sprint B0
- [ ] Verifiser FEL § 21/§ 24 og NEK 400-411 (sjokk-referanser)
- [ ] Presiser testknapp som bruker-/driftsinstruks (P2)

---

### L3 — `fel-forskrifter/beskyttelse-sjokk`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **8 / 10** |
| **Eksamensverdi** | **10 / 10** |
| **Forklaringskvalitet** | **9 / 10** |

#### Styrker

- To-linjer-forsvar-modellen er korrekt og eksamenskjerne
- **SELV generelt vs. sone 0 skilt tydelig** (Sprint B0)
- Direkte/indirekte berøring godt forklart
- Utstyrsklasser I/II/III er riktige
- Eksamensfeller er realistiske

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «FEL § 22» | `[FEL]` | Bekreft Lovdata |
| K2 | «NEK 400 kap. 41» | `[NEK]` | NEK 400-411 |
| K3 | «230 V utkobling ≤ 0,4 s med RCD» | `[NEK]` | NEK 400 Tabell 41.1 — **0,4 s** for TN, U₀=230 V, final circuits |
| K4 | «230 V inntil 5 s uten RCD» | `[NEK]` | ⚠️ Krever **kontekst** — gjelder visse TN-forhold med impedansberegning, ikke generelt «5 s er OK uten RCD» |
| K5 | «SELV typisk ≤ 12 V AC / 30 V DC» | `[NEK]` | ✅ **Rettet v1.1.0** — tabell med generelt 50 V AC / sone 0: 12 V AC |
| K6 | «PELV krever riktig kobling og vern» | `[NEK]` | NEK 400-414 — korrekt |
| K7 | Utstyrsklasse I/II/III | `[IEC]` | IEC 61140 — korrekt |

#### Faglige forbehold

- ~~**SELV 12 V** presenteres som generell SELV-grense~~ — ✅ rettet i v1.1.0
- **5 s utkobling** uten RCD — farlig å generalisere; kan misforstås som «tillatt i bolig» (P1)
- Praktisk eksempel (prikk på vaskemaskin) er realistisk

#### Regneeksempel — verifikasjon

| Påstand | Status |
|---------|--------|
| 300 ms < 400 ms → OK | ✅ Logisk korrekt sammenligning |
| 150 mA utløser 30 mA RCD | ✅ (>> IΔn) |

#### Før publisering

- [x] Skill **SELV generelt (50 V AC)** vs. **SELV sone 0 (12 V AC)** — Sprint B0
- [ ] Presiser **5 s** med henvisning til tabell/forutsetninger — ikke frittstående (P1)
- [ ] Verifiser utkoblingstider mot NEK 400 Tabell 41.1

---

### L4 — `installasjon/jording-potential`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **7 / 10** |
| **Eksamensverdi** | **9 / 10** |
| **Forklaringskvalitet** | **8 / 10** |

#### Styrker

- TN-C-S som norsk standard — korrekt
- PEN-splitt forklart riktig
- PE vs. N adskillelse er eksamenskjerne
- Zs-regneeksempel er pedagogisk nyttig

#### Regneeksempel — verifikasjon

| Beregning | Status | Merknad |
|-----------|--------|---------|
| Ia = 5 × 16 = 80 A | ✅ | Forenklet (B-kurve 3–5×In) |
| Zs max = 230/80 = 2,875 Ω | ✅ | Avrundet 2,88 i teori — OK |
| 1,2 Ω < 2,875 Ω → OK | ✅ | |

**Merk:** NEK 400 Tabell 41.2 gir **maks Zs** direkte — foretrukket fremfor manuell Ia-beregning ved publisering.

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «NEK 400 kap. 54» | `[NEK]` | NEK 400-542 / kap. 54 — bekreft |
| K2 | «FEL § 22» | `[FEL]` | Beskyttelse — sannsynlig OK |
| K3 | «TN-C-S standard Norge» | `[NEK]` | NEK 400-312 — korrekt |
| K4 | «Zs max 2,88 Ω for B16» | `[NEK]` | Tabell 41.2 — verifiser nøyaktig verdi (varierer med tidskrav 0,4s) |
| K5 | «Potentialutjevning våtrom og garasje» | `[NEK]` | NEK 400-722, 705 — verifiser omfang |
| K6 | «Mål Zs ved verifikasjon» | `[NEK]` | NEK 400-612 — korrekt praksis |

#### Faglige forbehold

- Zs-beregning med **5×In** er **forenklet** — NEK bruker tabellverdier og tidskrav
- TT/IT beskrevet korrekt på oversiktsnivå

#### Eksamensfeller — vurdering

| Felle | Realistisk? |
|-------|-------------|
| PE og N er like | ✅ Klassisk |
| TT = TN i Norge | ✅ Vanlig feil |

#### Før publisering

- [ ] Henvis til **NEK 400 Tabell 41.2** for Zs i stedet for egen beregning
- [ ] Verifiser potentialutjevningskrav per romtype

---

### L5 — `fel-forskrifter/overstrom-beskyttelse`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **8 / 10** |
| **Eksamensverdi** | **9 / 10** |
| **Forklaringskvalitet** | **9 / 10** |

#### Styrker

- Overlast vs. kortslutning — korrekt og tydelig
- B/C/D-kurver matcher IEC 60898 (3–5, 5–10, 10–20 × In)
- Regneeksempler korrekte
- Kobling til Iz ≥ In ≥ Ib er riktig

#### Regneeksempel — verifikasjon

| Beregning | Status |
|-----------|--------|
| Ib = 3800/230 = 16,5 A | ✅ |
| Ia = 5 × 16 = 80 A | ✅ |
| 120 A > 80 A → magnetisk utløsning | ✅ |
| 60 A < 80 A → ikke magnetisk | ✅ (med forbehold om tid) |

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «NEK 400 kap. 43» | `[NEK]` | NEK 400-433 / kap. 43 |
| K2 | «FEL § 23» | `[FEL]` | ⚠️ Verifiser — beskyttelse mot overstrøm i FEL |
| K3 | B-kurve 3–5 × In | `[IEC]` | IEC 60898-1 — ✅ |
| K4 | «B16 standard stikkontakt bolig» | `[NEK]` | NEK 400 praksis — korrekt, men normativt via tabell |
| K5 | I²t / kabel tålighet | `[NEK]` | NEK 400-434 — korrekt konsept |

#### Faglige forbehold

- **60 A < 80 A** — vernet kan fortsatt utløse **termisk** etter tid; teksten sier «ikke magnetisk» som er korrekt presisert
- Minimal forskjell fra L1/L4 — akseptabel overlap

#### Før publisering

- [ ] Verifiser FEL § 23 mot Lovdata
- [ ] Eventuelt presiser at under 3×In kan **termisk** utløsning skje over tid

---

### L6 — `sikkerhet/internkontroll-hms`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **8 / 10** |
| **Eksamensverdi** | **7 / 10** |
| **Forklaringskvalitet** | **8 / 10** |

#### Styrker

- FEL vs. internkontroll-skillet er korrekt og viktig
- Arbeidsgiver/arbeidstaker-plikter er riktige
- Praktisk lærling-case er realistisk og pedagogisk
- Eksamensfeller er relevante for K01

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «Internkontrollforskriften» | `[KILDE]` | Forskrift om systematisk HMS (Internkontrollforskriften) — ✅ |
| K2 | «Arbeidsmiljøloven» | `[KILDE]` | AML kap. 3–4 — ✅ |
| K3 | «FEL» (generelt) | `[FEL]` | Korrekt skille, men ingen spesifikke § |
| K4 | «Internkontroll lovkrav alle arbeidsgivere» | `[KILDE]` | Internkontrollforskriften — ✅ |
| K5 | «Skriftlige rutiner kreves» | `[KILDE]` | Internkontrollforskriften § 5 — verifiser |
| K6 | «5-stegs spenningsløst arbeid» | `[FSE]` | ⚠️ **FSE § 11** — bør refereres eksplisitt |
| K7 | «Samsvarserklæring ved ferdig anlegg» | `[FEL]` | FEL § 12 — verifiser paragraf |

#### FSE-gap

Leksjonen omtaler spenningsløst arbeid og rutiner, men **refererer ikke FSE**. For elektrofag er **FSE** sentral sammen med internkontroll.

**Anbefaling:** Legg til:
- `[FSE]` § 9–11 (kvalifikasjon, spenningsløst arbeid)
- Klargjør: **FSE** = arbeidssikkerhet · **Internkontrollforskriften** = HMS-system · **FEL** = anleggskrav

#### Eksamensfeller — vurdering

| Felle | Realistisk? |
|-------|-------------|
| Internkontroll = FEL | ✅ Svært vanlig |
| Bare arbeidsgiver har ansvar | ✅ Realistisk |

#### Før publisering

- [ ] Legg til **FSE**-referanser
- [ ] Verifiser FEL § for samsvarserklæring
- [ ] Vurder kort avsnitt om **Elvirksomhetsregisteret** (FEL)

---

### L7 — `installasjon/vern-selektivitet`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **7 / 10** |
| **Eksamensverdi** | **8 / 10** |
| **Forklaringskvalitet** | **8 / 10** |

#### Styrker

- Selektivitetsprinsipp korrekt forklart
- 30/300 mA hierarki er eksamensrelevant
- Skille selektivitet vs. overbelastning — viktig og godt
- Praktisk feilsøking «hele huset vs. ett rom» er realistisk

#### Regneeksempel — verifikasion

| Påstand | Status |
|---------|--------|
| 40 mA > 30 mA → gruppe-RCD utløser | ✅ |
| 40 mA < 300 mA → hoved-RCD står | ✅ |
| 350 mA → begge kan utløse | ✅ |

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «NEK 400 kap. 53» | `[NEK]` | ⚠️ NEK 400:2022 bruker **533** (selektivitet) — verifiser kapittelnummer |
| K2 | «Koordinering er krav» | `[NEK]` | NEK 400-533 — korrekt |
| K3 | «Hoved-RCD 300 mA, gruppe 30 mA» | `[NEK]` | NEK 400 praksis — korrekt for bolig |
| K4 | «Hoved-RCD tidsforsinkelse 500 ms» | `[NEK]` `[IEC]` | ⚠️ Verifiser — selektive RCD-typer varierer (S-type etc.) |
| K5 | «Hovedvern 63 A» i eksempel | `[KILDE]` | Illustrativt — OK som eksempel |

#### Faglige forbehold

- MCB-selektivitet er **mer kompleks** enn presentert — full koordinering krever produsentdata/verifikasjon
- 500 ms forsinkelse — bør merkes som **eksempel på selektiv type**, ikke generell regel

#### Eksamensfeller — vurdering

| Felle | Realistisk? |
|-------|-------------|
| 300 mA erstatter 30 mA | ✅ Vanlig |
| Overbelastning = selektivitetsfeil | ✅ God distinksjon |

#### Før publisering

- [ ] Verifiser NEK 400 kapittelnummer (53 vs. 533)
- [ ] Merk 500 ms-eksempel som **type-spesifikt**
- [ ] Presiser at MCB-selektivitet intro-nivå (Phase 2 utdyper)

---

### L8 — `grunnleggende-elektrisitet/ohms-lov`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **9 / 10** |
| **Eksamensverdi** | **10 / 10** |
| **Forklaringskvalitet** | **9 / 10** |

#### Styrker

- Alle **4 regneeksempler matematisk korrekte**
- Gyldighetsområde (lineære motstander) godt presisert
- Motor-unntak i eksempel 3 — god faglig ærlighet
- Feilsøkingskobling er sterk
- Eksamensfeller er klassiske

#### Regneeksempel — verifikasjon

| Beregning | Status |
|-----------|--------|
| I = 2000/230 = 8,7 A | ✅ |
| R = 230/8,7 = 26,4 Ω | ✅ |
| I = 230/46 = 5 A | ✅ |
| R = 230/0,5 = 460 Ω | ✅ |
| U = 8×10 = 80 V | ✅ |
| I = 230/0,01 = 23 000 A | ✅ |

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | Ohms lov U = I × R | `[KILDE]` | Grunnleggende fysikk — universal |
| K2 | «Glødlamper tilnærmet lineære» | `[KILDE]` | ⚠️ Forenklet — glødlampe R varierer med temperatur |
| K3 | «Kortslutning R ≈ 0 → vern utløser» | `[NEK]` | NEK 400-433 — korrekt prinsipp |

#### Faglige forbehold

- Minimal — **beste leksjon faglig** i Sprint A
- Glødlampe som lineær — akseptabelt intro med forbehold

#### Før publisering

- [ ] Ingen kritiske endringer — klar etter redaksjonell korrektur

---

### L9 — `grunnleggende-elektrisitet/effekt-energi`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **8 / 10** |
| **Eksamensverdi** | **10 / 10** |
| **Forklaringskvalitet** | **9 / 10** |

#### Styrker

- Alle regneeksempler **korrekte**
- Effekt vs. energi distinksjon er klar
- Kursbelastning-eksempel er svært eksamensrelevant
- Eksamensfeller er realistiske

#### Regneeksempel — verifikasjon

| Beregning | Status |
|-----------|--------|
| Ib = 2550/230 = 11,1 A | ✅ |
| Ib = 3550/230 = 15,4 A | ✅ |
| Ib = 4000/230 = 17,4 A | ✅ |
| P = 230×6 = 1380 W | ✅ |
| E = 2×3 = 6 kWh | ✅ |
| E = 6×30 = 180 kWh | ✅ |
| Ib = 7360/230 = 32 A | ✅ |

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | P = U × I, P = I²R, P = U²/R | `[KILDE]` | Grunnleggende — ✅ |
| K2 | «2300 W = 10 A → B13 eller B16» | `[NEK]` | B13 finnes sjelden i Norge — **B16** er standard |
| K3 | «Komfyr 7360 W, 230 V 1-fase» | `[KILDE]` | ⚠️ **Urealistisk** — norske komfyrer er typisk **400 V 3-fase**. Matematikk OK, scenario bør merkes tydeligere |
| K4 | «minst 6 mm² for 32 A» | `[NEK]` | Tabell 52B — riktig retning, verifiser metode |

#### Faglige forbehold

- **Komfyr 1-fase 7360 W** — pedagogisk OK med «forenklet», men bør ha advarsel om 3-fase i praksis
- **B13** — sjelden vern i norske installasjoner; bruk B16 som eksempel

#### Før publisering

- [ ] Juster «B13 eller B16» → «B16» (eller B20 avhengig av Ib)
- [ ] Utvid fotnote om **3-fase komfyr** i praksis

---

### L10 — `fel-forskrifter/rom-soner-ip`

| Score | Verdi |
|-------|-------|
| **Faglig korrekthet** | **7 / 10** |
| **Eksamensverdi** | **9 / 10** |
| **Forklaringskvalitet** | **8 / 10** |

#### Styrker

- IP-tolkning (to siffer) er korrekt
- Sone 0 = ingen 230 V — korrekt og eksamenskjerne
- Eksamensfeller er realistiske
- Utendørs IP-anbefaling er praktisk korrekt

#### Påstander som krever kilde

| # | Påstand | Kategori | Verifiser mot |
|---|---------|----------|---------------|
| K1 | «NEK 400-722» | `[NEK]` | ✅ Korrekt normdel for våtrom |
| K2 | «NEK 700-514» | `[NEK]` | ⚠️ Verifiser — ytre påvirkninger er **NEK 700-514** i eldre struktur; NEK 400:2022 bruker **700-51x** |
| K3 | «Sone 0: SELV ≤ 12 V AC» | `[NEK]` | NEK 400-722 / 414 — ✅ for sone 0 |
| K4 | «Sone 2: 60 cm horisontalt» | `[NEK]` | NEK 400-722 Figur/ tabell — verifiser nøyaktig dimensjon |
| K5 | «Sone 1: vertikal over kar» | `[NEK]` | NEK 400-722 — verifiser høyde (2,25 m regel) |
| K6 | «IP44 i sone 2» | `[NEK]` | NEK 400-722 — verifiser minimum IP |
| K7 | «30 mA RCD i våtrom» | `[NEK]` `[FEL]` | NEK 400-722 — korrekt |
| K8 | «Stikkontakt minst 25 cm over gulv» | `[NEK]` | ⚠️ **Verifiser** — NEK har krav til **høyde og avstand**, 25 cm er forenklet |
| K9 | «Utendørs minst IP44» | `[NEK]` | NEK 400-512 — korrekt som minimum |

#### Faglige forbehold

- **Sonegeometri** er forenklet — NEK 400-722 har detaljerte figurer (sone 1 høyde, sone 2 radius)
- **25 cm høyde** for stikk — usikker uten paragraf; kan være misvisende
- **IPX4+ i sone 1** — korrekt retning

#### Regneeksempel — vurdering

Sone-eksemplet (80 cm vs. 60 cm) er **logisk korrekt** som forenklet modell, men **må verifiseres** mot faktisk sonegeometri (sone 2 måles fra sone 1-grense, ikke bare «dusjvegg»).

#### Eksamensfeller — vurdering

| Felle | Realistisk? |
|-------|-------------|
| IP44 = vanntett | ✅ Klassisk |
| 230 V OK i badekar | ✅ Klassisk |

#### Før publisering

- [ ] Verifiser sonefigur mot NEK 400-722 (2022)
- [ ] Fjern eller dokumenter «25 cm over gulv» med paragraf
- [ ] Oppdater NEK 700-referanse til gjeldende struktur

---

## 5. Samlet scoreboard

| # | Leksjon | Faglig | Eksamen | Forklaring | Publiseringsstatus |
|---|---------|--------|---------|------------|-------------------|
| 1 | `kabel-dimensjonering` | 8 | 10 | 9 | ✅ P0 rettet — P1: Iz-tabell |
| 2 | `jordfeil-rcd` | 8 | 10 | 9 | ✅ P0 rettet |
| 3 | `beskyttelse-sjokk` | 8 | 10 | 9 | ✅ P0 rettet — P1: 5 s-kontekst |
| 4 | `jording-potential` | 7 | 9 | 8 | ⚠️ Henvis til Tabell 41.2 |
| 5 | `overstrom-beskyttelse` | 8 | 9 | 9 | ✅ Nesten klar |
| 6 | `internkontroll-hms` | 8 | 7 | 8 | ⚠️ Legg til FSE |
| 7 | `vern-selektivitet` | 7 | 8 | 8 | ⚠️ Verifiser kap. 53/533 |
| 8 | `ohms-lov` | 9 | 10 | 9 | ✅ Klar |
| 9 | `effekt-energi` | 8 | 10 | 9 | ⚠️ Juster komfyr/B13 |
| 10 | `rom-soner-ip` | 7 | 9 | 8 | ⚠️ Verifiser sonefigur |
| | **Snitt** | **7,8** | **9,2** | **8,6** | |

---

## 6. Kritisk og høyprioritert korreksjonsliste

### P0 — Må rettes før publisering

| ID | Leksjon | Problem | Korrekt handling | Status |
|----|---------|---------|------------------|--------|
| P0-1 | `jordfeil-rcd` | Type AC beskrevet som «pulsiverende sinus» | AC = sinusformet vekselstrøm. Pulsiverende = type A | ✅ **Rettet** v1.1.0 |
| P0-2 | `beskyttelse-sjokk` | SELV «typisk ≤ 12 V AC» generelt | 12 V = sone 0. Generell SELV opptil 50 V AC (NEK 400-414) | ✅ **Rettet** v1.1.0 |
| P0-3 | `kabel-dimensjonering` | FEL § 11 usikkert | § 11 = dispensasjon. Bruk **§ 22, § 23, § 27** | ✅ **Rettet** v1.1.0 |

### P1 — Bør rettes før publisering

| ID | Leksjon | Problem | Korrekt handling |
|----|---------|---------|------------------|
| P1-1 | `kabel-dimensjonering` | Iz uten tabellreferanse | «NEK 400 Tabell 52B, metode B2» + eksakt verdi |
| P1-2 | `jording-potential` | Zs egenberegning | Henvis til NEK 400 Tabell 41.2 |
| P1-3 | `internkontroll-hms` | Mangler FSE | Legg til FSE § 9–11 |
| P1-4 | `effekt-energi` | Komfyr 1-fase 7360 W | Merk som forenklet; vis 3-fase alternativ |
| P1-5 | `rom-soner-ip` | 25 cm stikk-høyde | Verifiser eller fjern |
| P1-6 | `beskyttelse-sjokk` | «5 s uten RCD» | Presiser kontekst/tabell |

### P2 — Forbedring (kan gjøres i Sprint B)

| ID | Leksjon | Problem |
|----|---------|---------|
| P2-1 | Alle FEL/NEK | Legg inn Lovdata/NEK-paragraf i fotnoter |
| P2-2 | `jordfeil-rcd` | Presiser testknapp = brukerinstruks |
| P2-3 | `vern-selektivitet` | Merk 500 ms som type-spesifikt |
| P2-4 | Alle | Legg til « sist verifisert mot NEK 400:2022 » |

---

## 7. Regelverksreferanser — verifikasjonsmatrise

| Referanse i utkast | Status | Merknad |
|--------------------|--------|---------|
| FEL § 11 | ✅ Rettet | Var feil (dispensasjon) — fjernet fra kabel-leksjon |
| FEL § 20 | ✅ | Beskyttelse mot støt ved **normal** bruk |
| FEL § 21 | ✅ | Beskyttelse mot støt ved **feil** (indirekte berøring) |
| FEL § 22 | ✅ | **Termiske virkninger** — ikke sjokk (review v1.0 hadde feil merknad) |
| FEL § 23 | ✅ | Beskyttelse mot overstrøm |
| FEL § 27 | ✅ | Spenningsfall — lagt til kabel-leksjon v1.1.0 |
| NEK 400 kap. 41 | ✅ | Beskyttelse mot sjokk |
| NEK 400 kap. 43 | ✅ | Overstrøm |
| NEK 400 kap. 52 | ✅ | Ledningssystemer |
| NEK 400 kap. 53 / 533 | ⚠️ | Selektivitet — sjekk 2022-nummer |
| NEK 400 kap. 54 | ✅ | Jording |
| NEK 400-722 | ✅ | Våtrom |
| NEK 700-514 | ⚠️ | Ytre påvirkninger — sjekk 2022-struktur |
| FSE | ❌ Mangler | [Lovdata FSE](https://lovdata.no/dokument/SF/forskrift/2006-04-26-482) |
| Internkontrollforskriften | ✅ Implisitt | Systematisk HMS |
| IEC 60898 (B/C/D) | ✅ | Kurvekarakteristikker |
| IEC 61008 (RCD) | ✅ | Utløsestrøm og tid |

---

## 8. Eksamensfeller — totalvurdering

Alle **50 eksamensfeller** (5 per leksjon × 10) er vurdert som **realistiske** og **representative** for norske teoriprøver. Ingen felle er identifisert som villedende eller feil.

**Spesielt sterke:**
- Kabel: B16-misforståelsen
- RCD: RCD vs. overspenningsvern
- Sjokk: Klasse II og PE
- Effekt: kW vs. kWh

**Ingen fjerning anbefalt.**

---

## 9. Konklusjon for Sprint B

### Go / No-go

| Beslutning | Betingelse |
|------------|------------|
| **Sprint B kan starte** | ✅ Ja |
| **Seed-import av Sprint A** | ⚠️ Mulig etter P0 — **P1 anbefales** før import |
| **Faglig review av menneske** | ⚠️ Anbefalt for gjenværende FEL/NEK § |

### Anbefalt rekkefølge

```
1. ~~Rett P0 (3 kritiske feil)~~           ✅ Sprint B0
2. Start Sprint B (neste 10 leksjoner)     ← nå
3. Rett P1 parallelt (6 forbedringer)
4. Verifiser FEL/NEK mot Lovdata           ← fagperson
5. Faglig sign-off
6. Importer til seed v2.0.0
```

---

## Referanser

- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) (v1.1.0)
- [THEORY_GAP_ANALYSIS.md](./THEORY_GAP_ANALYSIS.md)
- [Lovdata — FEL](https://lovdata.no/dokument/SF/forskrift/1998-11-06-1060) (§ 11, § 22, § 23, § 27 verifisert 2026-06-14)
- [Lovdata — FSE](https://lovdata.no/dokument/SF/forskrift/2006-04-26-482)
- NEK 400:2022 (lavspenningsanlegg) — tabellverifikasjon krever tilgang til norm
