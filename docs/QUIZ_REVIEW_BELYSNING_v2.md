# El-Teori — Quiz-review Belysning (Phase 2)

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (post-korreksjon)  
**Kilde:** [QUIZ_DRAFT_BELYSNING_v1.0.1.md](./QUIZ_DRAFT_BELYSNING_v1.0.1.md) v1.0.1  
**Forrige review:** [QUIZ_REVIEW_BELYSNING.md](./QUIZ_REVIEW_BELYSNING.md) v1.0.0  
**Teori:** [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1 · [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md)

**Scope:** Kun review. Ingen omskriving. Ingen SQL/seed.

---

## 1. Audit-kriterier

| Kriterium | Beskrivelse |
|-----------|-------------|
| **Faglig korrekthet** | Fasit stemmer med teori v1.0.1, ELE3030-nivå og modulscope |
| **Ett riktig svar** | Ingen tvetydighet der flere alternativer kan forsvares |
| **Intern duplikat** | Unngår repetisjon av samme lærepunkt uten ny vinkel |
| **Ekstern duplikat** | Unngår `vekselstrom-effekt`, `installasjon`, `kretsskjema`, `maaling-feilsoking` som eget lærepunkt |
| **Scenario-realisme** | Montør-/eier-/eksamensscenarioer er plausible |
| **Distraktorer** | Minst 2 plausible feilalternativer; modulgrense som bevisste feller |
| **K05 / K06 / K08** | K05 = begrep/plassering/feilsøking · K06 = lm/W, lyskildetype, energi kvalitativt · K08 = dokumentering/modulgrense |
| **Modulgrense** | Ingen DALI/KNX, lux-memorering, Ib-regning, kWh-regning, luxmeter-prosedyre, kretsskjema-symboler |
| **Spesialfokus** | lumen · lux · candela · kelvin · Ra/CRI · LED · halogen · lysstoff · PIR · skumring · trappeautomat · dimmer · flimmer · LED-driver |

| Status | Betydning |
|--------|-----------|
| **PASS** | Klar for forklaringer/seed |
| **REVIEW** | Krever omskriving/presisering før seed |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | v1.0.0 | v1.0.1 |
|---------|:------:|:------:|
| **Totalt spørsmål** | 40 | 40 |
| **PASS** | 32 (80 %) | **40 (100 %)** |
| **REVIEW** | 8 (20 %) | **0 (0 %)** |
| **REJECT** | 0 | **0** |
| **Samlet score** | 8,6 / 10 | **9,3 / 10** |
| Scenario-spørsmål | 90 % | **90 %** ✅ |
| K05 + K06 + K08 | 22+13+5 (header feil) | **24 + 12 + 4** ✅ |
| Fasit korrekt | 40 / 40 | **40 / 40** ✅ |
| Fasitfordeling A/B/C/D | 9 / 9 / 10 / 10 | **10 / 10 / 10 / 10** ✅ |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `lys-grunnbegreper` (7) | 7 | 0 | 0 | 9,2 |
| L2 `lyskilder` (7) | 7 | 0 | 0 | 9,3 |
| L3 `plassering-dimensjonering` (7) | 7 | 0 | 0 | 9,2 |
| L4 `styring-belysning` (7) | 7 | 0 | 0 | 9,3 |
| L5 `feilsoking-belysning` (6) | 6 | 0 | 0 | 9,2 |
| L6 `eksamen-feil-belysning` (6) | 6 | 0 | 0 | 9,5 |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER** — alle 8 REVIEW-funn fra v1.0.0 er lukket. 0 REJECT. Alle fasit korrekte. Metadata synkronisert. Klar for **QUIZ_EXPLANATIONS_BELYSNING_v1.md** og seed.

---

## 3. Lukking av v1.0.0 REVIEW-funn

| ID | v1.0.0 problem | v1.0.1 løsning | Status |
|----|----------------|----------------|:------:|
| **BL08** | lm/W-valg, overlap vekselstrøm K06 | Verksted: **lm + strålevinkel** ved erstatning — kWh som distraktor | ✅ PASS |
| **BL09** | Dup BL31 (halvmørk lysstoff) | **T8 + starter** — LED-kit/driver før bestilling (L2 identifikasjon) | ✅ PASS |
| **BL11** | Dup BL23/BL27 (halogen-dimmer flimmer) | **Ikke-dimbar LED-panel** på dimmer — ustabilitet ved lav steg | ✅ PASS |
| **BL15** | Dup BL02 (kjøkkenbenk mørk) | **Lesehjørne** — generell + lokal oppgavebelyst sone | ✅ PASS |
| **BL19** | PIR i L3 (overlap L4) | **Butikk/hyller** — plassering/dimensjonering uten styring | ✅ PASS |
| **BL25** | Dup BL33 (PIR stille bruker) | **Trappeautomat i møterom** — feil produktvalg for romtype | ✅ PASS |
| **BL31** | Dup BL09 + markdown-feil | Beholdt halv/blink L5 — skilt fra BL09 · alternativ D rettet | ✅ PASS |
| **BL38** | Dup BL01 (watt≠lm recall) | **Integrert bad/speil** — plassering + K + dimmer (L6) | ✅ PASS |

**Tilleggskorreksjoner:** BL12 ⚠️ fjernet · BL20 tagg K05 · BL35 tagg K05 · fasit 10/10/10/10 · header K05/K06/K08 synkronisert.

---

## 4. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 7+7+7+7+6+6 | 7+7+7+7+6+6 | ✅ |
| Scenario-andel | ≥ 70 % | 90,0 % | ✅ |
| K05 + K06 + K08 | Synkronisert | 24 + 12 + 4 | ✅ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Ingen intern duplikat | Ja | Ja | ✅ |
| Unngå vekselstrøm-dup | Ja | Ja | ✅ |
| Unngå installasjon-dup | Ja | Ja | ✅ |
| Unngå kretsskjema-dup | Ja | Ja | ✅ |
| Unngå måling-dup | Ja | Ja | ✅ |
| Realistiske scenarioer | Ja | 40 / 40 | ✅ |
| Plausible distraktorer | Ja | 40 / 40 | ✅ |
| Spesialfokus dekket | Ja | 14 / 14 tema | ✅ |
| Svarfordeling balansert | 10 per bokstav | 10 / 10 / 10 / 10 | ✅ |

### K05 / K06 / K08 — verifisert

| Leksjon | K05 | K06 | K08 | Sum |
|---------|:---:|:---:|:---:|:---:|
| L1 | 5 | 2 | 0 | 7 |
| L2 | 1 | 6 | 0 | 7 |
| L3 | 6 | 0 | 1 | 7 |
| L4 | 5 | 2 | 0 | 7 |
| L5 | 4 | 1 | 1 | 6 |
| L6 | 3 | 1 | 2 | 6 |
| **Sum** | **24** | **12** | **4** | **40** |

### Fasitnøkkel — verifisert

| Bokstav | Antall | Spørsmål |
|---------|:------:|----------|
| **A** | **10** | BL03, BL04, BL07, BL10, BL13, BL18, BL21, BL22, BL29, BL38 |
| **B** | **10** | BL05, BL09, BL16, BL20, BL23, BL25, BL26, BL28, BL30, BL34 |
| **C** | **10** | BL06, BL11, BL12, BL15, BL17, BL19, BL24, BL32, BL36, BL40 |
| **D** | **10** | BL01, BL02, BL08, BL14, BL27, BL31, BL33, BL35, BL37, BL39 |

---

## 5. Ekstern duplikatkontroll

| Modul | v1.0.0 | v1.0.1 |
|-------|:------:|:------:|
| **vekselstrom-effekt** | ⚠️ BL08 tematisk overlap | ✅ BL08 tester lm/strålevinkel — kWh distraktor · BL39 meta |
| **installasjon** | ✅ | ✅ Ib kun distraktor + BL36 meta |
| **kretsskjema** | ✅ | ✅ PIR-tegning kun distraktor |
| **måling-feilsoking** | ✅ | ✅ Luxmeter/DIALux kun distraktor |

---

## 6. Spesialfokus-audit

| Tema | Spørsmål (v1.0.1) | Vurdering |
|------|-------------------|-----------|
| **Lumen (lm)** | BL01, BL02, BL05, BL08, BL13 | ✅ Sterk |
| **Lux (lx)** | BL02, BL06, BL08, BL15, BL19 | ✅ Sterk |
| **Candela (cd)** | BL04 | ✅ OK |
| **Kelvin (K)** | BL03, BL07, BL17, BL37, BL38 | ✅ Sterk |
| **Ra/CRI** | BL05, BL21 | ✅ OK |
| **LED** | BL01, BL08, BL11–BL14, BL23, BL27, BL29–BL30 | ✅ Sterk |
| **Halogen** | BL01, BL08, BL12, BL37 | ✅ Sterk |
| **Lysstoff** | BL09, BL10, BL13–BL14, BL31 | ✅ Sterk — BL09/BL31 differensiert |
| **PIR** | BL22, BL33, BL39 (kontekst) | ✅ OK — ikke overrepresentert |
| **Skumringssensor** | BL22, BL26 | ✅ OK |
| **Trappeautomat** | BL24, BL25, BL28 | ✅ Sterk — BL25 ny vinkel |
| **Dimmer** | BL11, BL23, BL27, BL29, BL34, BL38 | ✅ Sterk |
| **Flimmer** | BL11, BL23, BL29, BL34 | ✅ Sterk |
| **LED-driver** | BL09, BL11, BL14, BL29, BL30 | ✅ Sterk |

---

## 7. Sterkeste og svakeste områder

### Sterkeste områder

1. **Modulgrense L6** — BL35–BL40 uendret styrke, BL38 nå integrert eksamen
2. **L2 differensiering** — BL08/BL09/BL11/BL31 har **unike vinkler** uten cluster
3. **L3/L4-skille** — BL19 plassering · BL25 trappeautomat vs. romtype
4. **Metadata** — fasit 10/10/10/10 · K05/K06/K08 synkronisert
5. **Scenario 90 %** — uendret etter omskriving

### Svakeste områder (minor)

1. **Candela** — fortsatt kun BL04 (akseptabelt for 40-spørsmåls modul)
2. **K08-andel** — 4 av 40 (10 %) — lav men bevisst (doc/modulgrense)
3. **BL37 alternativ A** — «stue-sone» i kjøkken-scenario — kosmetisk, fasit D entydig

Ingen punkter krever REVIEW.

---

## 8. Per-spørsmål — kort status (40)

| ID | Status | Merknad |
|----|:------:|---------|
| BL01 | PASS | lm/W kundescenario |
| BL02 | PASS | lx/plassering kjøkken (L1) |
| BL03 | PASS | Kelvin soverom |
| BL04 | PASS | Candela spot |
| BL05 | PASS | Ra/CRI butikk |
| BL06 | PASS | Lux definisjon |
| BL07 | PASS | K≠watt lærling |
| BL08 | PASS | lm/strålevinkel verksted — v1.0.1 |
| BL09 | PASS | T8/starter/LED-kit — v1.0.1 |
| BL10 | PASS | lm/W rangering |
| BL11 | PASS | Ikke-dimbar LED på dimmer — v1.0.1 |
| BL12 | PASS | Halogen varme/isolasjon |
| BL13 | PASS | T8 vs LED lm/W |
| BL14 | PASS | LED-driver vs. starter |
| BL15 | PASS | Lesehjørne generell+oppgave — v1.0.1 |
| BL16 | PASS | Bad speil plassering |
| BL17 | PASS | K08 FDV næring |
| BL18 | PASS | Lys foran arbeid |
| BL19 | PASS | Butikk/hyller plassering — v1.0.1 |
| BL20 | PASS | Generell vs. arbeid |
| BL21 | PASS | Blending kontor |
| BL22 | PASS | Skumring + PIR ute |
| BL23 | PASS | LED-dimmer løsning |
| BL24 | PASS | Trappeautomat trapp |
| BL25 | PASS | Trappeautomat i møterom — v1.0.1 |
| BL26 | PASS | Skumring fasade |
| BL27 | PASS | Leading-edge sjekk |
| BL28 | PASS | Trappeautomat definisjon |
| BL29 | PASS | Flimmer etter dimmer-isolering |
| BL30 | PASS | Defekt driver/armatur |
| BL31 | PASS | Lysstoff halv/blink L5 — markdown rettet |
| BL32 | PASS | RCD utendørs fukt/IP |
| BL33 | PASS | PIR tuning WC |
| BL34 | PASS | K08 dimmer-dokumentasjon |
| BL35 | PASS | Feil påstand DALI |
| BL36 | PASS | Ib modulgrense |
| BL37 | PASS | Integrert kjøkken rehab |
| BL38 | PASS | Integrert bad/speil L6 — v1.0.1 |
| BL39 | PASS | kWh modulgrense |
| BL40 | PASS | L6 sjekkliste steg 1 |

---

## 9. Anbefalt workflow

1. ~~Omskriv BL08, BL09, BL11, BL15, BL19, BL25, BL31, BL38~~ ✅ v1.0.1
2. ~~Synkroniser metadata og fasitfordeling~~ ✅
3. Start **QUIZ_EXPLANATIONS_BELYSNING_v1.md**
4. Seed for `belysning` etter forklaringer

---

## 10. Konklusjon

| | |
|---|---|
| **PASS** | **40** |
| **REVIEW** | **0** |
| **REJECT** | **0** |
| **Score** | **9,3 / 10** |
| **Status** | **KLAR FOR FORKLARINGER** |

**Seed/import:** **IMPORTERBAR** — alle v1.0.0 REVIEW-funn lukket. Quizsettet er faglig solid, balansert og modulgrense-bevisst. Sterkeste leksjoner: **L6, L2, L4**. Ingen gjenværende svakheter som krever omskriving.

---

## Referanser

- [QUIZ_DRAFT_BELYSNING_v1.0.1.md](./QUIZ_DRAFT_BELYSNING_v1.0.1.md) v1.0.1
- [QUIZ_DRAFT_BELYSNING.md](./QUIZ_DRAFT_BELYSNING.md) v1.0.0
- [QUIZ_REVIEW_BELYSNING.md](./QUIZ_REVIEW_BELYSNING.md) v1.0.0
- [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1
- [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md)
- [QUIZ_REVIEW_VEKSELSTROM.md](./QUIZ_REVIEW_VEKSELSTROM.md)
- [QUIZ_REVIEW_FEL_GENERELT.md](./QUIZ_REVIEW_FEL_GENERELT.md)
