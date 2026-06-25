# El-Teori — Quiz-review Belysning (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Reviewer:** AI faglig gjennomgang (pre-forklaringer)  
**Kilde:** [QUIZ_DRAFT_BELYSNING.md](./QUIZ_DRAFT_BELYSNING.md) v1.0.0  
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
| **PASS** | Klar for forklaringer/seed etter evt. kosmetikk |
| **REVIEW** | Faglig hovedsakelig OK — krever omskriving/presisering før seed |
| **REJECT** | Feil fasit, ufixbar tvetydighet, eller bør fjernes |

---

## 2. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| **Totalt spørsmål** | 40 |
| **PASS** | **32 (80,0 %)** |
| **REVIEW** | **8 (20,0 %)** |
| **REJECT** | **0 (0 %)** |
| **Samlet score** | **8,6 / 10** |
| Scenario-spørsmål | 36 (90,0 %) — over 70 % krav ✅ |
| K05 + K06 + K08 | 22 + 13 + 5 = 40 ✅ (header i utkast sier 21+13+6 — **feil**) |
| Fasit teknisk korrekt | 40 / 40 ✅ |
| Fasitfordeling A/B/C/D | **9 / 9 / 10 / 10** ⚠️ (header sier 10/10/10/10) |

### Score per leksjon

| Leksjon | PASS | REVIEW | REJECT | Snitt |
|---------|:----:|:------:|:------:|:-----:|
| L1 `lys-grunnbegreper` (7) | 6 | 1 | 0 | 8,7 |
| L2 `lyskilder` (7) | 5 | 2 | 0 | 8,5 |
| L3 `plassering-dimensjonering` (7) | 5 | 2 | 0 | 8,4 |
| L4 `styring-belysning` (7) | 6 | 1 | 0 | 8,6 |
| L5 `feilsoking-belysning` (6) | 4 | 2 | 0 | 8,3 |
| L6 `eksamen-feil-belysning` (6) | 6 | 0 | 0 | 9,0 |

### Samlet anbefaling

**Status: KLAR FOR FORKLARINGER** — 0 REJECT, alle fasit korrekte. **8 REVIEW** (overlap/tvetydighet/metadata) bør rettes i `QUIZ_DRAFT_BELYSNING` v1.0.1 **parallelt** med forklaringer; **seed/import etter v1.0.1**.

Quizsettet er **sterkt på modulgrenser** (BL36 Ib, BL39 kWh, BL40 sjekkliste), **scenario-andel** (90 %), **L1 grunnbegreper** (lm/lx/cd/K/Ra), **L4 styring** (PIR/skumring/trappe/dimmer) og **L6 integrert eksamen**. Hovedsvakheter: **intern repetisjon** (kjøkkenbenk, lysstoff halvmørk, PIR stille bruker, watt≠lm), **header-metadata** (fasitfordeling, K05/K08-telling, L6-rad) og **tematisk overlap mot vekselstrøm K06** (LED vs. halogen uten kWh).

---

## 3. Kravverifikasjon

| Krav | Mål | Faktisk | Status |
|------|:---:|:-------:|:------:|
| Antall spørsmål | 40 | 40 | ✅ |
| Fordeling L1–L6 | 7+7+7+7+6+6 | 7+7+7+7+6+6 | ✅ |
| Scenario-andel | ≥ 70 % | 90,0 % | ✅ |
| K05 + K06 + K08 | 21 + 13 + 6 (header) | **22 + 13 + 5** | ⚠️ |
| Fasit korrekt | 40 | 40 | ✅ |
| Ett riktig svar | 40 | 40 | ✅ |
| Ingen intern duplikat | Ja | 4 par | ⚠️ |
| Unngå vekselstrøm-dup | Ja | 1 nær overlap | ⚠️ |
| Unngå installasjon-dup | Ja | Ja — kun distraktorer + BL36 meta | ✅ |
| Unngå kretsskjema-dup | Ja | Ja — kun distraktorer | ✅ |
| Unngå måling-dup | Ja | Ja — luxmeter som distraktor | ✅ |
| Realistiske scenarioer | Ja | 40 / 40 | ✅ |
| Plausible distraktorer | Ja | 39 / 40 | ⚠️ |
| Spesialfokus dekket | Ja | 14 / 14 tema | ✅ |
| Svarfordeling balansert | 10 per bokstav | **9 / 9 / 10 / 10** | ⚠️ |

### K05 / K06 / K08 — re-telling (verifisert mot spørsmålstekst)

| Leksjon | K05 | K06 | K08 | Sum |
|---------|:---:|:---:|:---:|:---:|
| L1 | 5 | 2 | 0 | 7 |
| L2 | 3 | 4 | 0 | 7 |
| L3 | 4 | 1 | 2 | 7 |
| L4 | 4 | 3 | 0 | 7 |
| L5 | 4 | 1 | 1 | 6 |
| L6 | **2** | **2** | **2** | 6 |
| **Sum** | **22** | **13** | **5** | **40** |

**Avvik i utkast-header:** Sum K05 = 21 (faktisk 22) · Sum K08 = 6 (faktisk 5) · L6-rad i tabell sier K05=1/K08=3 (faktisk K05=2/K08=2).

**Tagg-vurdering (ikke REVIEW per spørsmål):** BL20 (definisjon generell vs. arbeid) er mer **K05** enn K08 · BL35 (feil påstand DALI) er mer **modulgrense/K05** enn K06 — kosmetisk tagg, ikke fasitfeil.

### Fasitnøkkel — verifisert

| Bokstav | Antall | Spørsmål |
|---------|:------:|----------|
| **A** | **9** | BL03, BL04, BL07, BL13, BL18, BL21, BL22, BL25, BL29 |
| **B** | **9** | BL05, BL09, BL20, BL23, BL26, BL28, BL30, BL34, BL38 |
| **C** | **10** | BL06, BL11, BL12, BL15, BL17, BL19, BL24, BL32, BL36, BL40 |
| **D** | **10** | BL01, BL02, BL08, BL14, BL27, BL31, BL33, BL35, BL37, BL39 |

Alle 40 fasit er **faglig korrekte** mot teori v1.0.1. Header og oppsummering i utkast **overrapporterer A/B med én hver**.

---

## 4. REVIEW-spørsmål (8)

### REVIEW BL15 — Kjøkkenbenk mørk (intern dup BL02)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — arbeidsbelysning over benk |
| **Problem** | **Nær duplikat av BL02** — begge: downlight i tak, kjøkkenbenk mørk. BL02 tester **lm vs. lx/plassering** (L1), BL15 tester **tiltak arbeidslys** (L3). Samme setting, tett læringskurve |
| **ELE3030** | Begge er gyldige — sammen gir de sterk repetisjon |
| **Distraktorer** | A (watt), D (lux lik) — gode |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K05 — OK |
| **Anbefaling** | Endre **BL15-scenario** til annet rom (verksted, kontor benk) eller slå sammen læringspunktene i én L3-oppgave |

---

### REVIEW BL09 — Lysstoff halvmørk (intern dup BL31)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — defekt rør/starter/driver |
| **Problem** | **Nær duplikat av BL31** — samme symptom (ett rør halvmørk/blink). BL09 = **identifisering** (L2), BL31 = **første tiltak** (L5). Pedagogisk progresjon, men **tynn merverdi** i 40-spørsmåls sett |
| **ELE3030** | Lysstoff-feil er relevant — én oppgave holder |
| **Distraktorer** | A (bytt alle), D (DALI) — gode modulgrense-feller |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K05 — OK |
| **Anbefaling** | Behold **BL31** (L5 diagnose) · omskriv **BL09** til annet L2-tema (f.eks. LED vs. T8 **lm/W** uten halvmørk-symptom) |

---

### REVIEW BL11 — LED + halogen-dimmer (intern cluster BL23/BL27)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — inkompatibel dimmer |
| **Problem** | **Cluster med BL23 og BL27** — tre spørsmål om LED/dimmer innen L2+L4. BL11 (årsak), BL23 (løsning), BL27 (generell regel) er **komplementære**, men **BL11+BL23** deler nesten identisk stem (halogen-dimmer + flimmer) |
| **ELE3030** | Høyfrekvent tema — akseptabelt med differensiering |
| **Distraktorer** | B (Ib-regning) — **utmerket** modulgrense-distraktor |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K05 — OK |
| **Anbefaling** | Endre **BL11** til **driver/ikke-dimbar LED** uten dimmer i stem, eller test **leading vs. trailing edge** uten å gjenta BL23-stem |

---

### REVIEW BL19 — PIR i gang (leksjonsplassering / overlap L4)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — PIR for gang |
| **Problem** | **L3-spørsmål om L4-styring** — PIR/skumring/trappe dekkes **fullt i L4** (BL22–BL28). BL19 introduserer PIR tidlig uten at L3 ellers trenger styring |
| **ELE3030** | PIR-gang er klassisk — innhold OK |
| **Distraktorer** | A (DALI), B (skumring i bod), D (sensor ulovlig) — gode |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K06 — marginal; **K05** (romvalg) like rimelig |
| **Anbefaling** | Flytt til **L4** eller erstatt BL19 med **L3 ren plassering** (f.eks. næring korridor **generell vs. sikkerhetslys** uten sensorvalg) |

---

### REVIEW BL25 — PIR på kontor (intern dup BL33)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — PIR detekterer ikke stille arbeid |
| **Problem** | **Nær duplikat av BL33** — begge: PIR slår av mens bruker står stille (kontor vs. WC). BL33 tester **justering** (L5), BL25 tester **feil valg** (L4). Samme lærepunkt |
| **ELE3030** | Viktig felle — **ett** spørsmål holder |
| **Distraktorer** | B/C/D — plausible |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K06 — OK |
| **Anbefaling** | Behold **BL25** (L4 styring) · omskriv **BL33** til **skumring feilplassert** eller **trappeautomat vs. PIR**-forveksling |

---

### REVIEW BL08 — lm/W-valg (ekstern dup vekselstrøm K06)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — 7 W LED har høyest lm/W |
| **Problem** | **Tematisk overlap** med `vekselstrom-effekt` K06 («Erstatt 60 W glød med 10 W LED» / energieffektivitet). Belysning **eier lm/W**, vekselstrøm **eier kWh** — modulgrense er **respektert i tekst**, men **lærepunktet overlapper** |
| **ELE3030** | Elever møter begge — differensier med **begrep (lm)** vs. **regning (kWh)** |
| **Distraktorer** | A/C/D — gode |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K06 — OK |
| **Anbefaling** | Legg til **eksplisitt distraktor** «regn kWh for året» i BL08, eller test **lysstoff system vs. LED armatur lm** uten «lavest energibruk»-formulering |

---

### REVIEW BL31 — Lysstoff blink (intern dup BL09 + kosmetikk)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — bytt defekt rør/starter/driver |
| **Problem** | **Dup BL09** (se over) · **Markdown-feil** i fasit D: `**Bytt **defekt rør**` (nested bold) · C (regn Ib) er god distraktor |
| **ELE3030** | Symptom→tiltak er riktig L5 |
| **Distraktorer** | A/B/C — gode |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K05 — OK |
| **Anbefaling** | Omskriv scenario **eller** fjern BL09 · rett markdown i alternativ D |

---

### REVIEW BL38 — Watt vs. lumen (intern dup BL01)

| Vurdering | |
|-----------|---|
| **Status** | **REVIEW** |
| **Faglig** | Korrekt — sammenlign lm, ikke watt |
| **Problem** | **Nær recall av BL01** — begge tester **watt ≠ lysstyrke / sammenlign lm**. BL01 er rik kundescenario (L1), BL38 er **teoriprøve-recall** (L6) uten ny vinkel utover tallene |
| **ELE3030** | Klassiker — L6 kan gjenta, men **redundant** med BL01 |
| **Distraktorer** | A/C/D — gode |
| **Flere riktige** | Nei |
| **K05/K06/K08** | K05 — OK |
| **Anbefaling** | Erstatt BL38 med **integrert feil** (f.eks. «velg høyest Ra» vs. «høyest lm») eller **modulgrense-stem** uten ren lm-recall |

---

## 5. Ekstern duplikatkontroll

### vs. `vekselstrom-effekt`

| Belysning | Vekselstrøm | Vurdering |
|-----------|-------------|-----------|
| BL01, BL08 — lm/W, LED vs. halogen | VS C06 — «Erstatt glød med LED» (K06) | ⚠️ **Tematisk overlap** — belysning uten kWh OK; BL08 REVIEW |
| BL39 — kWh eies av vekselstrøm | VS16/VS20 — E = P × t | ✅ **Meta modulgrense** — styrker skille |
| BL36 — Ib-regning modulgrense | VS/Ib-tema | ✅ **Eksplisitt defer** |

### vs. `installasjon`

| Belysning | Vurdering |
|-----------|-----------|
| BL11 B, BL31 C — «regn Ib» | ✅ Kun distraktor — riktig svar peker bort |
| BL36 — «12 downlights, holder B16?» | ✅ Modulgrense-spørsmål — korrekt defer |
| BL12 — halogen + isolasjon | ✅ Belysning/varete L2 — ikke B16-dimensionering |

### vs. `kretsskjema`

| Belysning | Vurdering |
|-----------|-----------|
| BL39 B — «tegn PIR i skjema» | ✅ Distraktor — fasit peker til vekselstrøm |
| DALI/KNX distraktorer (BL14, BL22, …) | ✅ Modulgrense — ikke kretsskjema-eierskap |

### vs. `maaling-feilsoking`

| Belysning | Vurdering |
|-----------|-----------|
| BL29 C — «mål lux med luxmeter» | ✅ Distraktor — fasit er kobling/driver |
| BL21 D — DIALux | ✅ Modulgrense-distraktor |
| Ingen luxmeter-prosedyrer som riktig svar | ✅ |

**Konklusjon ekstern duplikat:** Ingen **REJECT**-overlap. **Én REVIEW** (BL08 vs. vekselstrøm K06). Installasjon/kretsskjema/måling brukes **korrekt som distraktor eller meta**.

---

## 6. Spesialfokus-audit

| Tema | Spørsmål | Dekning | Vurdering |
|------|----------|---------|-----------|
| **Lumen (lm)** | BL01, BL02, BL05, BL13, BL38 | Watt≠lm, lm på kilde | ✅ Sterk |
| **Lux (lx)** | BL02, BL06, BL15, BL26 (indirekte) | lx på flate, ikke memorering | ✅ Sterk |
| **Candela (cd)** | BL04 | Retningsstyrke spot | ✅ OK (1 spørsmål) |
| **Kelvin (K)** | BL03, BL07, BL17 (doc), BL37 | Varmt/kaldt, K≠watt | ✅ Sterk |
| **Ra/CRI** | BL05, BL21 (implisitt) | Fargegjengivelse handel | ✅ OK |
| **LED** | BL01, BL08, BL11–BL14, BL23, BL27, BL29–BL30 | lm/W, driver, dimmer | ✅ Sterk |
| **Halogen** | BL01, BL08, BL12, BL37 | Varme, lm/W, feil påstand L6 | ✅ Sterk |
| **Lysstoff** | BL09, BL10, BL13–BL14, BL31 | rør, system lm/W, driver | ✅ Sterk (dup BL09/BL31) |
| **PIR** | BL19, BL22, BL25, BL33 | gang, ute, kontor, WC | ✅ Sterk (dup BL25/BL33) |
| **Skumringssensor** | BL22, BL26, BL19 (distraktor) | ute/fasade, vs. PIR | ✅ OK |
| **Trappeautomat** | BL24, BL28 | Tid etter trykk, ≠ PIR | ✅ OK |
| **Dimmer** | BL11, BL23, BL27, BL29, BL34 | kompatibilitet, trailing edge | ✅ Sterk |
| **Flimmer** | BL11, BL23, BL29, BL34 | årsak, løsning, isolering | ✅ Sterk |
| **LED-driver** | BL14, BL29, BL30 | vs. starter, lokal feil | ✅ OK |

**Candela** og **skumring** har **færrest dedikerte** spørsmål (1–2 hver) — akseptabelt for 40-spørsmåls modul, ikke gap.

---

## 7. Scenario- og distraktorkvalitet

### Scenario-kvalitet

| Aspekt | Vurdering |
|--------|-----------|
| **Realisme** | 40/40 plausible montør/eier/facility-scenarioer |
| **Scenario-andel** | 36/40 (90 %) — 4 «anvendt»: BL06, BL10, BL20, BL28 |
| **ELE3030-nivå** | Kvalitativ vurdering, ingen kalkulator, ingen lux-tabell — i tråd med teori v1.0.1 |
| **L6 integrasjon** | BL37 (kjøkken rehab), BL40 (sjekkliste) — **sterke** avslutninger |
| **Svakhet** | BL02+BL15, BL09+BL31 — **samme fysiske setting** to ganger |

### Distraktorkvalitet

| Aspekt | Vurdering |
|--------|-----------|
| **Modulgrense-feller** | Ib (BL11, BL31), kWh (BL39), DALI (BL14, BL22, …), luxmeter (BL29), DIALux (BL21) — **systematisk og korrekt** |
| **Plausible feil** | Watt=lys, K=watt, PIR overalt, skumring inne — **gode ELE3030-feller** |
| **Svakhet** | BL12 alternativ C inneholder **⚠️** i selve svaralternativet — uvanlig i quiz-UI; kosmetisk |
| **BL37 alternativ A** | «2700 K … i **stue-sone**» i **kjøkken**-scenario — litt forvirrende ordlyd, men **ikke** merket som feil (fasit D er entydig feil) |

---

## 8. Sterkeste og svakeste områder

### Sterkeste områder

1. **Modulgrense og L6** — BL35–BL40 (DALI, Ib, kWh, integrert kjøkken, sjekkliste) er **modulens styrke**
2. **L1 grunnbegreper** — lm/lx/cd/K/Ra/watt-felle dekket uten lux-memorering
3. **L4 styring** — PIR vs. skumring vs. trappeautomat **tydelig differensiert** (unntatt BL19-plassering)
4. **Scenario-andel 90 %** — over krav
5. **Distraktorer** — installasjon/vekselstrøm/måling som **bevisste feller** uten å eie feil modul

### Svakeste områder

1. **Intern repetisjon** — kjøkkenbenk (BL02/BL15), lysstoff halvmørk (BL09/BL31), PIR stille (BL25/BL33), watt≠lm (BL01/BL38)
2. **Header-metadata** — feil K05/K08-sum, feil L6-rad, feil fasitfordeling A/B
3. **L3/L4-grense** — BL19 (PIR) i plassering-leksjon
4. **Dimmer-cluster** — BL11/BL23/BL27 tett, men faglig korrekt
5. **Tematisk overlap vekselstrøm** — BL08 vs. K06 LED-tema

---

## 9. Per-spørsmål — kort status (40)

| ID | Status | Merknad |
|----|:------:|---------|
| BL01 | PASS | lm/W kundescenario — anker L1 |
| BL02 | PASS | lx/plassering kjøkken |
| BL03 | PASS | Kelvin soverom |
| BL04 | PASS | Candela spot |
| BL05 | PASS | Ra/CRI butikk |
| BL06 | PASS | Lux definisjon |
| BL07 | PASS | K≠watt lærling |
| BL08 | **REVIEW** | Vekselstrøm K06-overlap |
| BL09 | **REVIEW** | Dup BL31 lysstoff |
| BL10 | PASS | lm/W rangering |
| BL11 | **REVIEW** | Cluster BL23/BL27 |
| BL12 | PASS | Halogen varme/isolasjon (⚠️ i alt. C) |
| BL13 | PASS | T8 vs LED lm/W |
| BL14 | PASS | LED-driver vs. starter |
| BL15 | **REVIEW** | Dup BL02 kjøkkenbenk |
| BL16 | PASS | Bad speil plassering |
| BL17 | PASS | K08 FDV næring |
| BL18 | PASS | Lys foran arbeid |
| BL19 | **REVIEW** | PIR i L3, overlap L4 |
| BL20 | PASS | Generell vs. arbeid (K08-tagg marginal) |
| BL21 | PASS | Blending kontor |
| BL22 | PASS | Skumring + PIR ute |
| BL23 | PASS | LED-dimmer løsning |
| BL24 | PASS | Trappeautomat |
| BL25 | **REVIEW** | Dup BL33 PIR stille |
| BL26 | PASS | Skumring fasade |
| BL27 | PASS | Leading-edge sjekk |
| BL28 | PASS | Trappeautomat definisjon |
| BL29 | PASS | Flimmer etter dimmer-isolering |
| BL30 | PASS | Defekt driver/armatur |
| BL31 | **REVIEW** | Dup BL09 + markdown |
| BL32 | PASS | RCD utendørs fukt/IP |
| BL33 | PASS | PIR tuning WC (dup med BL25 — BL25 får REVIEW) |
| BL34 | PASS | K08 dimmer-dokumentasjon |
| BL35 | PASS | Feil påstand DALI |
| BL36 | PASS | Ib modulgrense |
| BL37 | PASS | Integrert kjøkken rehab |
| BL38 | **REVIEW** | Dup BL01 watt/lm |
| BL39 | PASS | kWh modulgrense |
| BL40 | PASS | L6 sjekkliste steg 1 |

---

## 10. Anbefalt workflow

1. Rett **header-metadata** i utkast — K05=22, K08=5, L6-rad, fasit **9/9/10/10** (eller rebalanser til 10/10/10/10 i v1.0.1)
2. Differensier **BL15** vs. **BL02** — annet rom eller sammenslåing
3. Behold **BL31**, omskriv **BL09** — unngå dobbelt lysstoff halvmørk
4. Differensier **BL11** vs. **BL23** — dimmer-cluster
5. Flytt eller erstatt **BL19** — PIR hører hjemme i L4
6. Behold **BL25**, omskriv **BL33** — PIR stille bruker
7. Presiser **BL08** — tydeligere skille mot vekselstrøm kWh
8. Erstatt **BL38** — unngå ren BL01-recall i L6
9. Kosmetikk: **BL12** fjern ⚠️ fra alternativ · **BL31** rett nested bold
10. Publiser **QUIZ_DRAFT_BELYSNING v1.0.1**
11. Start **QUIZ_EXPLANATIONS_BELYSNING_v1.md** (kan starte nå — alle fasit korrekte)
12. Seed etter v1.0.1

---

## 11. Konklusjon

| | |
|---|---|
| **PASS** | **32** |
| **REVIEW** | **8** |
| **REJECT** | **0** |
| **Score** | **8,6 / 10** |
| **Status** | **KLAR FOR FORKLARINGER** |

**Seed/import:** **IMPORTERBAR ETTER REVIEW** — rett 8 overlap/metadata-punkter i v1.0.1 parallelt med forklaringer.

Quizsettet er **faglig solid** (40/40 korrekt fasit), **høy scenario-andel** (90 %), **full spesialfokus-dekning** og **sterk modulgrense-håndtering**. REVIEW-funn gjelder **repetisjon, leksjonsplassering og header-feil** — ikke feil læring. Sterkeste leksjoner: **L6, L1, L4**. Svakeste: **L5** (dup lysstoff/PIR) og **L3** (kjøkkenbenk-dup, BL19-plassering).

---

## Referanser

- [QUIZ_DRAFT_BELYSNING.md](./QUIZ_DRAFT_BELYSNING.md) v1.0.0
- [THEORY_BELYSNING_PHASE2.md](./THEORY_BELYSNING_PHASE2.md) v1.0.1
- [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md)
- [QUIZ_REVIEW_VEKSELSTROM.md](./QUIZ_REVIEW_VEKSELSTROM.md)
- [QUIZ_REVIEW_FEL_GENERELT.md](./QUIZ_REVIEW_FEL_GENERELT.md)
- [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP.md)
- [QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md](./QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md)
- [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)
