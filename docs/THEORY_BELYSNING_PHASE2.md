# El-Teori — Belysning Phase 2

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Belysning Theory Production  
**Modul:** `belysning`  
**Kompetansemål (autoritativ for modulen):**

| Kode | Rolle i `belysning` | Typiske leksjoner |
|------|---------------------|-------------------|
| **K05** | Fagmessig utførelse — velge, montere og sette i drift riktig armatur, plassering og styring | L1–L5 |
| **K06** | Energieffektiv drift — lm/W, LED, sensorer, dimmer, kortere driftstid | L1, L2, L4, L6 |
| **K08** | Delvis — dokumentere valg, merking og enkel planlegging mot tegning/kursfortegnelse | L3, L5, L6 |

> **Metadata:** Seed og quiz skal bruke `competence_refs` **K05 + K06 + K08 (delvis)** per leksjon — se moduloppsummering og [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md) P1-2.

**Kilde:** [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T14 · [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) (P, Ib) · [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) (symboler) · NEK 400 · NS 8200-serien ⚠️ [VERIFISER: gjeldende belysningsnormer i Norge]

**Modulavgrensning:** `belysning` = **lysgrunnlag, lyskilder, praktisk plassering/dimensjonering, styring, feilsøking og eksamenseliminasjon på ELE3030-nivå**. **Ikke** lysberegning på ingeniør-/luxpunkt-nivå (DIALux, fotometriske kurver). **Ikke** DALI/KNX/automasjonsdybde. **Ikke** full prosjektering utover det montøren møter på teoriprøven. Dybde **strøm/effekt/Ib** ligger i `vekselstrom-effekt`; **symboler og skjema** i `kretsskjemaer-symboler`; **kabel/vern/In** i `installasjon` og `vern-selektivitet`; **måleprosedyre** i `maaling-feilsoking`.

**Scope:** Kun teori. Ingen SQL. Ingen quiz. Ingen seed.

**Forutsetninger (Phase 1):** `grunnleggende-elektrisitet/effekt-energi` · `installasjon/inntak-kurser` (intro) · `installasjon/fordelingstavle` (intro). **Ingen dedikert P1-modul `belysning` i repo per v1.0.1** — P1-dekning ligger i **effekt/energi** (watt, kWh) og **inntak** (belysningskurs intro).

**Verifikasjonskonvensjon:** Påstander merket `⚠️ [VERIFISER: …]` krever kontroll mot gjeldende NEK 400, NS 8200, produsentdata og ELE3030-pensum før publisering i app.

**Phase 2 vs. Phase 1:** P1 introduserte at **belysning er egen kurs**, enkel **lampe + bryter**, og at **LED sparer strøm**. Denne modulen går **dypere** i **lumen/lux/kelvin/Ra**, **lyskildetyper og virkningsgrad**, **praktisk romplanlegging**, **styring (dimmer/sensor)**, **feilsøking i felt** og **eksamensdistraktorer** — **ikke** «hva er en lampe» alene, **ikke** full kabeltabell (installasjon-modul).

| # | Slug | Tittel |
|---|------|--------|
| L1 | `lys-grunnbegreper` | Lysmengde, lumen, lux, candela, kelvin |
| L2 | `lyskilder` | LED, halogen, lysstoff, effektivitet |
| L3 | `plassering-dimensjonering` | Lysnivå, romtyper, arbeidsområder |
| L4 | `styring-belysning` | Brytere, dimmere, sensorer, tidsstyring |
| L5 | `feilsoking-belysning` | Praktiske feil og diagnose |
| L6 | `eksamen-feil-belysning` | Typiske teoriprøveoppgaver og feller |

**Leksjonsplan v1.0.1 (canonical sprintstruktur):** Tabellen over er **autoritativ** for Phase 2-sprinten — **6 leksjoner**, pipeline-standard **~40 spørsmål** (ca. 6–7 per leksjon). [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T14 planla opprinnelig **5 leksjoner / 25 spørsmål** med DALI-henvisning — **6-leksjonsstrukturen her** følger samme sprint-modell som Vekselstrøm, Kretsskjema og Verneutstyr. **DALI/KNX er utenfor scope.** **Seed, quiz og mikroleksjoner skal følge slugene i denne tabellen** — ikke eldre arkitektur-tabell.

| Sprint-element | Verdi (canonical) |
|----------------|-------------------|
| Modul-slug | `belysning` |
| Leksjoner | **6** (L1–L6, se tabell over) |
| Spørsmål (pipeline) | **~40** |
| Mikroleksjoner | ~6–7 per leksjon (ved quiz-produksjon) |
| DALI/KNX | **Ikke pensum** — kun distraktor |

**Kjernebegrep modulen:**

| Begrep | Betydning på ELE3030 |
|--------|----------------------|
| **Lumen (lm)** | **Total lysmengde** fra armatur/pære — «hvor mye lys kilden gir» |
| **Lux (lx)** | **Belysningsstyrke på flate** — lm/m² — «hvor lyst det er der du jobber» |
| **Kelvin (K)** | **Fargetemperatur** — varmt (2700 K) vs. kjølig (4000 K+) |
| **Ra / CRI** | **Fargegjengivelse** — hvor naturtig farger ser ut under lyset |
| **lm/W** | **Lysvirkningsgrad** — K06 nøkkeltall (LED vs. halogen) |
| **Styring** | Bryter, dimmer, sensor — **K06** energi og komfort |

---

## L1 — Lysmengde, lumen, lux, candela, kelvin

**Modul:** `belysning/lys-grunnbegreper`  
**Varighet:** 12 min  
**Regelverk:** Grunnleggende fotometri · NS 8200 (innendørs belysning — definisjoner) ⚠️ [VERIFISER: gjeldende utgave/kapittel] · NEK 400-7-715 (belysning av arbeidsplasser — oversikt) ⚠️ [VERIFISER: relevans ELE3030]

---

### Hva må kandidaten kunne?

- Forklare **lumen (lm)** som **total lysflux** fra en kilde — uavhengig av retning og rom
- Forklare **lux (lx)** som **belysningsstyrke på en flate** (lm/m²)
- Skille **lumen** og **lux** — samme lampe kan gi **ulike lux** avhengig av avstand, vinkel og refleksjoner
- Kjenne **candela (cd)** som **lysstyrke i retning** — spot vs. flood på oversikt
- Forklare **kelvin (K)** som **fargetemperatur** — ikke «varme i watt»
- Introduksjon til **Ra (CRI)** — fargegjengivelse ⚠️ [VERIFISER: typisk minimum Ra i bolig/næring]
- Unngå Phase 1-nivå «watt = lysstyrke» — **lm og lm/W** er moderne mål

---

### Faglig teori

> **Phase 1 intro:** «Lampe på egen kurs», «LED bruker mindre strøm». **Phase 2 her:** **fotometriske begreper** montøren møter på merkeplate, emballasje og i dialog med kunde/elektrokjøper.

**De fire enhetene — montør-perspektiv:**

| Størrelse | Symbol | Enhet | Hva det betyr i praksis |
|-----------|:------:|:-----:|-------------------------|
| **Lysflux** | Φ | **lm (lumen)** | Hvor **mye lys** kilden sender ut totalt |
| **Belysningsstyrke** | E | **lx (lux)** | Hvor **lyst** det er **på overflaten** (benk, gulv, skrivebord) |
| **Lysstyrke** | I | **cd (candela)** | Hvor **sterkt** lyset stråler **i en retning** (spotlight) |
| **Fargetemperatur** | — | **K (kelvin)** | **Farge** på hvitt lys — varm vs. kjølig |

**Lumen vs. lux — det viktigste skillet på eksamen:**

```
Lux (lx) = Lumen (lm) som treffer flaten / Areal (m²)   [forenklet, uten tap]
```

- **800 lm** downlight i tak gir **høyere lux** på kjøkkenbenk **nær** lampen enn **langt unna**
- **Samme lux** kan oppnås med **færre lm** hvis lyset **plasseres nærmere** arbeidsflaten (med forbehold om blending)
- Montøren **velger armatur (lm)** og **plassering** — **lux** er **resultatet** på arbeidsflaten

**Candela og strålevinkel:**

- **Smal strålevinkel** (spot, 15–40°) → **høy cd** i sentrum — accent, bilde, reol
- **Bred strålevinkel** (120°+) → **jevnere fordeling** — generell rombelysning
- **Merkeplate:** «1000 lm, 36°» — lm er total, vinkel beskriver **fordeling**

**Kelvin (fargetemperatur):**

| K | Opplevelse | Typisk bruk |
|---|------------|-------------|
| **2700–3000 K** | Varmt hvitt | Stue, soverom, restaurant |
| **4000 K** | Nøytralt hvitt | Kontor, kjøkken, bad ⚠️ [VERIFISER: anbefaling per romtype] |
| **5000 K+** | Kjølig hvitt | Verksted, detaljert arbeid, sykehus ⚠️ [VERIFISER] |

- **Kelvin ≠ watt** — en **8 W LED** kan ha **2700 K** eller **4000 K**
- **Kunden sier «varmt lys»** → pek på **lav K**, ikke **lav effekt**

**Ra / CRI (fargegjengivelse):**

- **Ra 80+** er vanlig minimum for innendørs LED i dag ⚠️ [VERIFISER: NEK/NS og kundekrav]
- **Ra 90+** — bedre farge i butikk, verksted med fargekritisk arbeid
- **Lav Ra** → hud, tre og mat ser **gråere/feil** ut — kundeklage selv om lux er OK

**Integrasjon med andre moduler (referanse, ikke duplikat):**

| Spørsmål | I denne modulen | Utdypes i |
|----------|-----------------|-----------|
| «Hvor mange watt på kursen?» | lm/W som **effektivitet** | `vekselstrom-effekt` (P, Ib) |
| «Symbol for lampe på skjema?» | **Ikke** | `kretsskjemaer-symboler` |
| «Anbefalt lux på kontor?» | **Oversikt** | L3 |
| «Måle lux med luxmeter?» | **Hva lux betyr** | `maaling-feilsoking` (prosedyre) |

> **Modulgrense — `vekselstrom-effekt`:** Belysning eier **hva lm/lx/K/Ra betyr** og **valg i dialog**. Vekselstrøm eier **P = U × I**, **Ib**, **kWh-regning** og **cos φ**. **Ikke dupliser** i quiz: «50 W halogen → 5 W LED sparer strøm» med **regning** hører hjemme i vekselstrøm — belysning-quiz tester **lm, lm/W og valg**, ikke **E = P × t**.

> **Modulgrense — `installasjon` / `vern-selektivitet`:** Sum **watt** på belysningskurs kan **nevnes** som montør-notat — **dimensjonering av vern, Iz og kabel** hører til **installasjon/vern**, ikke belysning-quiz.

---

### Hvorfor regelen finnes i praksis

Montøren som bare tenker **watt** feilvurderer **LED vs. halogen** («den tåler jo bare 50 W»), velger **feil fargetemperatur** («hvorfor er badet gulaktig?»), og forstår ikke **hvorfor kunden vil ha flere downlights** selv om **summen lm** er høy nok ett sted.

**K06** krever at du kan **forklare energieffektivitet med lm/W**, ikke bare «LED er bra». **K05** krever at du **velger riktig armatur** til rom og oppgave — det starter med **lm, lux-behov, K og Ra**.

---

### Praktisk eksempel

**Scenario:** Eier vil erstatte **5× 50 W halogen** downlights (GU10) i stue med **LED**. Spør: «Blir det mørkere?»

1. **Gammel total:** ca. 5 × **750 lm** ≈ **3750 lm** (50 W GU10 halogen, **~15 lm/W** — typisk eldre GU10 **~12–15 lm/W** ⚠️ [VERIFISER: produsentdata])
2. **Nytt forslag:** 5 × **500 lm LED** (5 W, 2700 K, Ra 80) = **2500 lm** — **lavere lm totalt**
3. **Montørens svar:** Ny LED har **betydelig høyere lm/W** (~100 lm/W vs. ~15 lm/W) og ofte **bedre optikk** — kan oppleves **like lyst** til **mye lavere effekt**; sjekk **vinkel** og **plassering**
4. **K06-vinkel (belysning):** Sammenlign **lm/W** og **lm** — **ikke** regn kWh her (→ `vekselstrom-effekt`)
5. **K05-vinkel:** GU10-sokkel OK — sjekk **dimmerkompatibilitet** (L4) og **IP** hvis nær utezone

**Konklusjon:** Montøren forklarer **lm og lm/W**, ikke bare «LED er 5 W så det holder».

---

### Typiske feil på teoriprøven

- Tror **watt = lysstyrke**
- Blander **lumen** og **lux**
- Tror **høyere kelvin = mer varme (°C)**
- Tror **lux** er **merkeplate på pære**
- Glemmer at **strålevinkel** påvirker **lux på gulv**
- Velger **Ra** når spørsmålet handler om **vern dimensjonering** (feil modul)

---

### Eksamensfeller

| Felle | Riktig forståelse |
|-------|-------------------|
| «100 W = mer lys enn 10 W LED» | Sammenlign **lm**, ikke watt |
| «Lux står på esken» | Lux er **på flaten** — lm står på kilden |
| «4000 K = 4000 lm» | **K = farge**, lm = mengde |
| «Candela = lux» | **cd** = retning · **lx** = flate |
| «Ra har ingen praktisk betydning» | **Fargekritisk** arbeid og kundetilfredshet |

---

### Huskeregler

- **lm** = fra kilden · **lx** = på flaten
- **Kelvin** = farge · **Ra** = fargegjengivelse
- **Watt** = effekt — bruk **lm/W** for K06
- **Spot** = høy cd smal vinkel · **Flood** = bred fordeling

---

### Hva kandidaten må kunne på teoriprøven

- Definere **lm, lx, K, Ra** i **egne ord**
- Skille **lm** og **lux** i scenario
- Velge **K** etter rom/oppgave (varmt vs. kjølig)
- Forklare hvorfor **LED med lavere W** kan gi **nok lys**
- Avvise **watt-sammenligning** som eneste argument

---

### Oppsummering

L1 er **språket** for resten av modulen. Uten **lm/lx/K/Ra** blir L2–L6 bare «monter lampe». På ELE3030: hvis stem sier «watt» der svaret krever **lm eller lx** — sjekk distraktoren.

---

## L2 — LED, halogen, lysstoff, effektivitet

**Modul:** `belysning/lyskilder`  
**Varighet:** 12 min  
**Regelverk:** EL- og EMC-krav for armaturer ⚠️ [VERIFISER: CE/ENEC, EMC for LED-drivere] · NEK 400-5 (utstyr) · NEK 400-7-701 (våtrom — soner/IP) ⚠️ [VERIFISER] · NEK 400-7 (belysningsinstallasjoner)

---

### Hva må kandidaten kunne?

- Sammenligne **LED**, **halogen**, **glødepære** (historisk), **lysstoffrør (LFL)** og **kompaktlysstoff (CFL)** på **effektivitet, levetid og typisk bruk**
- Forklare **lm/W** som **K06-nøkkeltall**
- Kjenne **LED-armatur vs. LED-pære (retrofit)** — driver innebygd vs. erstatning
- Forstå **starttid, flimmer** og **dimbarhet** som **valgkriterier**
- Kjenne **IP-klasse** for våtrom/utendørs (henvisning til NEK 400, ikke full IP-dybde)
- Unngå **DALI/KNX/smart** som pensum — kun **nevnt som modulgrense**

---

### Faglig teori

**Lyskildeoversikt — det montøren møter i felt:**

| Kilde | Typisk lm/W ⚠️ | Levetid ⚠️ | Merknad |
|-------|:--------------:|:----------:|---------|
| **Glødepære** | ~10–15 | Kort | Utfaset — kun service/rehab |
| **Halogen** | **~15–25** (GU10 ofte **~12–15**) | Middels | GU10/MR16 — varme, ofte **ikke** LED-dimmer uten sjekk |
| **Lysstoff (T8/T5)** | **~80–100 (rør)** · **~70–85 (system)** | Lang | **System** inkl. ballast/driver — lavere enn rør alene |
| **CFL** | ~50–70 | Middels | Sjeldnere — **ikke alltid dimbar** |
| **LED** | **80–150+** | **25 000–50 000 t** ⚠️ | **Standardvalg** nytt arbeid — sjekk **driver og dimmer** |

**LED — det du må vite (ikke ingeniør-dybde):**

- **LED** er **lysdioder** + **driver** (driver AC→DC, strømregulering)
- **Integrert armatur** (panel, downlight, skinne) vs. **LED-pære** i eksisterende sokkel
- **Merkeplate:** W, lm, K, Ra, **UGR** ⚠️ [VERIFISER] (blendning), **IP**
- **Flimmer** kan skyldes **dårlig driver** eller **feil dimmer** (L5)
- **Levetid** oppgis i **timer** — **L70** (70 % lm igjen) ⚠️ [VERIFISER: standardtekst på produkt]

**Halogen og varme:**

- **Høy watt** → **høy varme** → **brannsikker avstand** til isolasjon/tre ⚠️ [VERIFISER: NEK 400 avstand til isolasjon]
- **Transformator** (12 V halogen) vs. **230 V** — riktig **driver/transformator** ved ombygging til LED

**Lysstoff — feilsøking forberedelse (L5):**

- **Blink/ halv mørk** → **rør**, **starter** (eldre), **driver** (T5/LED-erstatning)
- **Kontor** — fortsatt mange **LFL** i bestand — montøren **bytter**, ikke **regner lux**

**Energieffektivitet (K06):**

```
lm/W = lumen / watt   [høyere = mer lys per krone og kWh]
```

- **Erstatning:** 50 W halogen **~750 lm** (~15 lm/W) → 7 W LED **~750 lm** (~107 lm/W) → **samme lm, mye lavere W**
- **K06 på eksamen (belysning):** «Hvilken løsning gir **best lys per watt**?» → **høyest lm/W** + **styring** (L4) — **ikke** regn kWh (→ `vekselstrom-effekt`)

> **Modulgrense — `vekselstrom-effekt`:** **kWh**, **P = U × I**, **Ib** og **prosent besparelse over tid** eies av vekselstrøm. Belysning eier **lm/W**, **lyskildevalg** og **driftstid via styring** (kvalitativt K06). Quiz i `belysning` skal **ikke** duplisere «60 W glød vs. 10 W LED»-stems fra vekselstrøm L3.

**Integrasjon med andre moduler:**

| Spørsmål | Her | Utdypes |
|----------|-----|---------|
| «Ib på belysningskurs?» | Sum **W** fra armaturer | `vekselstrom-effekt` + `installasjon` |
| «DALI-styring?» | **Modulgrense** | Automasjon — **ikke ELE3030** |
| «IPX4 i dusj?» | **Krav finnes** | NEK 400-7-701 (soner) ⚠️ [VERIFISER: sone 1/2 og IP] |
| «Symbol lysstoff?» | **Ikke** | `kretsskjemaer-symboler` |

---

### Hvorfor regelen finnes i praksis

Feil lyskildetype gir **reklamasjon** (flimmer, for mørk, feil farge), **brann/uhell** (halogen nær isolasjon), og **unødvendig strømregning** (K06). Montøren som kun bytter «pære til pære» uten **lm/W, dimmer og IP** skaper **tilbakekomst**.

---

### Praktisk eksempel

**Scenario:** Næringsbygg — **36 W T8 lysstoff** (4 stk) i kontor skal byttes. Facility vil ha **LED-skinne** med **4000 lm, 4000 K, 36 W** per armatur.

1. **Gammelt:** 4 × 36 W ≈ **144 W** + **startere**
2. **Nytt:** 4 × 36 W LED ≈ **144 W** nominelt — **høyere lm** per armatur enn eldre T8 ⚠️ [VERIFISER: lm per armatur vs. gammelt rør]
3. **K06 (belysning):** **Bedre lm/W** + **sensor** (L4) → **kortere driftstid** — kWh-regning → `vekselstrom-effekt`
4. **K05:** **Fast mounting**, jord, **riktig kurs** — fortsatt **elektriker**-oppgave
5. **K08:** **Noter** armaturtype og **K** i **kursfortegnelse** / FDV ⚠️ [VERIFISER: dokumentasjonskrav næring]

---

### Typiske feil på teoriprøven

- Tror **alle LED** er **dimbar**
- Tror **LED** aldri **blinker**
- Velger **halogen** i **energikrav-scenario** (K06)
- Glemmer **driver** ved **LED-rør erstatning**
- Velger **DALI** som «standard boligstyring»
- Sammenligner **watt** uten **lm**

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «LED = ingen varme» | **Mindre** enn halogen — fortsatt **varme** |
| «Lysstoff er alltid borte» | Fortsatt i **bestand** — service |
| «Høyeste watt LED = best» | Se **lm/W** og **lm** |
| «CFL = LED» | **Forskjellig** teknologi og dimning |
| «DALI = dimmer» | **Bus-system** — utenfor modul |

---

### Huskeregler

- **Ny jobb → LED** som utgangspunkt
- Sammenlign **lm/W**, deretter **K, Ra, IP**
- **Halogen** = varme + lav lm/W
- **Lysstoff** = driver/starter/rør — L5
- **DALI/KNX** = **ikke** pensum

---

### Hva kandidaten må kunne på teoriprøven

- Rangere **lyskilder** etter **effektivitet**
- Velge **LED** i **K06-scenario**
- Forklare **driver** vs. **pære**
- Nevne **IP** for **våtrom** uten full sone-dybde
- Avvise **DALI** som **ELE3030-løsning**

---

### Oppsummering

L2 kobler **teknologi** til **K06 besparelse** og **K05 riktig produktvalg**. Watt er **ikke** hovedsammenligning — **lm/W** er.

---

## L3 — Lysnivå, romtyper, arbeidsområder

**Modul:** `belysning/plassering-dimensjonering`  
**Varighet:** 12 min  
**Regelverk:** NS 8200 ⚠️ [VERIFISER: anbefalte lux-nivåer, gjeldende utgave] · NEK 400-7-715 (arbeidsplass — krav/anbefaling) ⚠️ [VERIFISER] · NEK 400-7-713 (nødlys — kun referanse, ikke egen modul)

---

### Hva må kandidaten kunne?

- Kjenne **lysbehov per romtype** — **kvalitativt** (lav / middels / høy), ikke luxpunkt-beregning
- Skille **generell belysning** og **arbeidsbelysning** (benk, komfyr, skrivebord)
- Planlegge **plassering** kvalitativt — **downlight over benk**, **ikke i ryggen**, **unngå blending** i øyehøyde
- Forstå **K05**: **antall armaturer** og **type** ut fra rom — **Ik** og **kabel** til `installasjon`
- Dokumentere **valg** enkelt (K08) — **rom, type armatur, antall**
- **Ikke** regne ut **E = Φ/A** med komplekse refleksjonsfaktorer — **ELE3030 forenkler**

---

### Faglig teori

**Lysnivå per romtype — kvalitativ modell (ELE3030):**

| Nivå | Rom / aktivitet | Montør-notat |
|------|-----------------|--------------|
| **Lav** | Gang, entre, soverom (generelt) | **Sensor** ofte OK (L4) |
| **Middels** | Stue, bad (generelt), trapp | **Sone** + **dimmer** · jevn fordeling |
| **Høy (arbeid)** | Kjøkkenbenk, bad speil, kontor skjerm, verksted detalj | **Egne** armaturer · lys **foran** arbeid · **høyere enn generell** i rommet |

> **Pensum på ELE3030:** Test **«arbeidsflate trenger mer enn generell belysning»** — **ikke** eksakt lux-tall uten pensumbekreftelse.

**Veiledende lx-intervaller (kun etter ⚠️ [VERIFISER mot NS 8200 / NEK 400-7-715] — ikke bruk som quiz-fasit uten kilde):**

| Rom / aktivitet | Veiledende lx ⚠️ | Kilde |
|-----------------|:----------------:|-------|
| **Gang / entre** | ca. 100 | NS 8200 ⚠️ |
| **Stue** | ca. 100–200 | NS 8200 ⚠️ |
| **Kjøkken (generell)** | ca. 200–300 | NS 8200 ⚠️ |
| **Kjøkken (arbeidsbenk)** | **høyere enn generell** | NS 8200 ⚠️ |
| **Bad (generell)** | ca. 100–200 | NS 8200 ⚠️ · IP etter NEK 400-7-701 |
| **Bad (speil/ansikt)** | **høyere enn generell** | NS 8200 ⚠️ |
| **Kontor (skjerm)** | ca. 300–500 | NEK 400-7-715 / NS-EN 12464 ⚠️ |
| **Verksted / detalj** | ca. 500+ | NEK 400-7-715 ⚠️ |
| **Trapp** | ca. 100–150 | NS 8200 ⚠️ · sikkerhet |

**Plassering — praktiske regler (ikke DIALux):**

- **Downlights:** **Jevn fordeling** — **ikke** bare i midten av rommet
- **Kjøkken:** Lys **foran** montør, **ikke** bak (skygge på benk)
- **Bad speil:** **Side** eller **front** — **ikke** bare spotlight rett ned fra tak midt foran speil
- **Utendørs inngang:** **Skumringssensor** + **bevegelse** (L4) — **IP** ⚠️ [VERIFISER]
- **Høyde:** Tak **2,4 m** vs. **3 m** — **færre lux på gulv** ved samme armatur hvis **høyere montert**

**Dimensjonering av antall (forenklet pensum):**

- Produsent oppgir **«anbefalt romstørrelse»** for **downlight X lm** — montøren **følger tabell** eller **erfaring**
- **ELE3030:** «Tilføy **armatur** for å øke lux på **arbeidsflate**» — **ikke** regn **refleksjonskoeffisient**

**Bolig vs. næring:**

| | **Bolig** | **Næring** |
|---|-----------|------------|
| **Planlegging** | Eier + montør | **Prosjekt/FDV** ⚠️ |
| **Krav** | **Komfort + forskrift** | **Arbeidsmiljø + NS/NEK** ⚠️ |
| **Dokumentasjon (K08)** | Enkel **liste** | **Kursfortegnelse**, **armaturliste** |
| **Typisk feil** | For få punkter over benk | **For blending** på skjerm |

**Integrasjon:**

| Spørsmål | Her | Utdypes |
|----------|-----|---------|
| «B16 holder for 10 downlights 7 W?» | **Modulgrense** — pek sum W | `vekselstrom-effekt`, `installasjon` |
| «Hvilken kurs på skjema?» | **Ikke** | `kretsskjemaer-symboler` |
| «Nødlys plassering?» | **Kun pek** | NEK 400-7-713 — **ikke modul** |

> **Modulgrense — `installasjon` / `vekselstrom-effekt`:** «**B16 holder?**», «**sum watt → Ib**» og «**dimensjonere kabel**» er **modulgrense-eksempler** i scenario — **ikke** belysning-quiz-stems. Belysning-quiz: **plassering, lux-nivå (kvalitativt), armaturvalg**.

---

### Hvorfor regelen finnes i praksis

Dårlig plassering gir **reklamasjon** selv med **gode armaturer**. **Lux på papir** hjelper ikke om **benken** er mørk. **K05** er **riktig løsning i rommet** — **K08** er at **valget kan begrunnes** i dokumentasjon.

---

### Praktisk eksempel

**Scenario:** Nytt kjøkken — eier vil ha **12 downlights** i tak (**7 W, 600 lm, 4000 K**). Benk **4 m** — **ingen** lys rett over.

1. **Lux generelt:** 12 × 600 lm kan gi **OK generell** belysning
2. **Arbeidsbelysning:** **Mørke skygger** på **skjærebrett** — trenger **3–4 ekstra** over benk eller **under skap**
3. **K05:** Foreslå **justering** — **K08:** tegn **enkel skisse** / noter i **tilbud**
4. **K06:** **4000 K** OK kjøkken — **dimmer** på **spise-sone** (2700 K?) ⚠️ — **soneinndeling**
5. **Elektrisk (modulgrense):** 12 × 7 W = **84 W** + under skap **20 W** → **104 W** totalt — **Ib/vern** vurderes i `installasjon` / `vekselstrom-effekt`, **ikke** i belysning-quiz

---

### Typiske feil på teoriprøven

- **Lux-tabell** uten **arbeidsflate**
- **For mange** armaturer uten **hensyn til Ib**
- **Plassering** bak bruker
- **Bad speil** kun **tak midt**
- **Regne lux** med **formler utenfor pensum**
- Velge **vern** når spørsmålet er **plassering**

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «200 lx overalt i kjøkken er nok» | **Benk** trenger **mer** |
| «Flere lm = alltid bedre plassering» | **Retning og plassering** avgjør lux |
| «Kontor = stue-nivå lux» | **Skjermarbeid** høyere ⚠️ |
| «Dimensjonere kabel i lux-oppgave» | **Modulgrense** → installasjon |
| «Nødlys = generell belysning» | **Egen funksjon** |

---

### Huskeregler

- **Generell + arbeid** — spesielt **kjøkken, bad, kontor**
- **Lys foran** arbeid, **ikke bak**
- **Lux-tabell** = **oversikt** — **ikke ingeniørregning**
- **Sum watt** → **annen modul** for **Ib**

---

### Hva kandidaten må kunne på teoriprøven

- Velge **lysbehov** (lav/middels/høy) fra **romtype** — **ikke** eksakt lx uten pensum
- Foreslå **plassering** i **scenario**
- Skille **generell** og **arbeidsbelysning**
- **Dokumentere** enkelt valg (K08)
- **Peke** Ib/vern til **installasjon/vekselstrøm**

---

### Oppsummering

L3 er **romforståelse** — **hvor** og **hvor mye** (kvalitativt). Ingen **DIALux** — **praktisk elektriker**.

---

## L4 — Brytere, dimmere, sensorer, tidsstyring

**Modul:** `belysning/styring-belysning`  
**Varighet:** 12 min  
**Regelverk:** NEK 400-4-41 (beskyttelse) ⚠️ [VERIFISER: krav til styring i våtrom] · EMC ⚠️ [VERIFISER: dimmer + LED]

---

### Hva må kandidaten kunne?

- Skille **bryter**, **dimmer**, **fotocelle/skumring**, **bevegelsessensor (PIR)**, **tidsur/trappeautomat**
- Forklare **K06**: **styring reduserer driftstid** → **lavere kWh**
- Kjenne **LED-dimmer** — **leading edge / trailing edge** på **oversikt** ⚠️ [VERIFISER: norsk praksis]
- Koble **PIR** (bevegelse) og **skumringssensor** (lux-grense) — **typiske utendørs/gang**
- Forstå **trappeautomat** (tidsbegrenset lys) — **bolig/blokk**
- **Ikke** DALI, **ikke** KNX, **ikke** smart-home protokoller

---

### Faglig teori

**Styringshierarki — fra enkel til kompleks (ELE3030 stopper tidlig):**

```
Bryter (av/på)
    → Dimmer (nivå)
        → Sensor (automatikk)
            → Tidsstyring (klokke/trappe)
                → [DALI/KNX — utenfor modul]
```

**Bryter:**

- **1-pol** bryter **fase** — **standard** belysning
- **Kryssbryter / trappebryter / parallelkoblet bryter** — **symbol og kobling** i `kretsskjemaer-symboler`
- **Antall brytere** vs. **antall kurs**

**Dimmer:**

- **Reduserer** effekt → **lavere lm** (ofte) + **K06**
- **LED:** krever **LED-kompatibel dimmer** — **liste** fra produsent ⚠️
- **Minimum last** — **flimmer** hvis **for få watt** på dimmer
- **Trailing edge (R/C)** ofte bedre for **LED** ⚠️ [VERIFISER] — **leading edge** eldre

**Bevegelsessensor (PIR):**

- **Detekterer** bevegelse — **gang, wc, utendørs, lager**
- **Tidsforsinkelse** etter siste bevegelse — **justerbar**
- **K06:** **Lys av** når **ingen** — **store besparelser**
- **Ikke** dekker **stille** person på kontor ⚠️ — **kombiner** med **manuell**

**Skumringssensor (fotocelle):**

- **Måler** **omgivelseslys** — **slår på** utendørs/fasade ved **lux under grense**
- **Justert** med **potensiometer** / **app** ⚠️
- **Kombineres** med **PIR** — **lyset på** kun **mørkt + bevegelse**

**Tidsstyring / trappeautomat:**

- **Trappeautomat** — **fast tid** (3–15 min) etter **trykk**
- **Astronomisk klokke** — **utendørs** ⚠️ [VERIFISER: typisk produkt]

**Integrasjon:**

| Spørsmål | Her | Utdypes |
|----------|-----|---------|
| «Symbol trappebryter?» | **Ikke** | `kretsskjemaer-symboler` |
| «Koble PIR i serie med armatur?» | **Prinsipp** | **Fase/switch** etter produsent |
| «DALI dimmer?» | **Modulgrense** | Automasjon |
| «kWh besparelse?» | **Kortere driftstid (kvalitativt)** | `vekselstrom-effekt` (**E = P × t** — regning) |

> **Modulgrense — `vekselstrom-effekt`:** **kWh-regning** og **prosent energibesparelse over tid** eies av vekselstrøm. Belysning forklarer **at sensor/dimmer reduserer driftstid** (K06) — uten **E = P × t**-oppgaver i `belysning`-quiz.

---

### Hvorfor regelen finnes i praksis

**Feil dimmer** → **flimmer, summing, kort levetid** (L5). **PIR feiljustert** → **lys av mens noen sitter** eller **lys på hele natten**. **K06** realiseres bare med **fungerende styring**.

---

### Praktisk eksempel

**Scenario:** **Carport** med **2 utendørs LED 20 W**. Eier vil **automatikk**.

1. **Forslag:** **Kombisensor** PIR + **skumring** — **på** ved **mørkt + bil/person**
2. **K06:** **Ikke** på **dagslys** — **timer** unngår **dagtid**
3. **K05:** **IP65** armatur + **IP** på sensor ⚠️
4. **Dimmer:** **Ikke nødvendig** utendørs — **av/på**
5. **Feil valg (distraktor):** **DALI-gateway** — **overdimensjonert** og **utenfor pensum**

---

### Typiske feil på teoriprøven

- **Halogen-dimmer** på **LED**
- **PIR** i **kontor** uten **unntak** (usittende arbeid)
- **Skumring** **inni** rom uten **dagslys**
- **DALI** som **standard**
- Glemmer **minimum last** på dimmer

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «Sensor = alltid K06-løsning» | **Feil type** sensor til **feil rom** |
| «Dimmer alltid OK for LED» | **Kompatibilitet** |
| «PIR og skumring er det samme» | **Bevegelse** vs. **lux-nivå** |
| «Trappeautomat = PIR» | **Tids** etter **bryter** |
| «KNX = boligstandard» | **Utenfor** modul |

---

### Huskeregler

- **LED-dimmer** = **merket for LED**
- **PIR** = **bevegelse** · **Skumring** = **mørkt ute**
- **K06** = **av når ikke trengs**
- **DALI/KNX** = **distraktor**

---

### Hva kandidaten må kunne på teoriprøven

- Velge **styring** til **scenario**
- Forklare **K06** med **sensor/tid**
- Skille **PIR** og **skumring**
- Avvise **DALI/KNX**
- Peke **symbol** til **kretsskjema**

---

### Oppsummering

L4 kobler **K06** til **konkret produkt**. **Dimmer + LED** er **hovedfeilkilde** → L5.

---

## L5 — Praktiske feil og diagnose

**Modul:** `belysning/feilsoking-belysning`  
**Varighet:** 12 min  
**Regelverk:** NEK 400-6 (verifikasjon) ⚠️ [VERIFISER: kontroll av belysningsanlegg]

---

### Hva må kandidaten kunne?

- **Systematisk** feilsøking: **spenning → bryter → dimmer → armatur → driver**
- **LED:** **ikke lyser** — **driver, kobling, dimmer, polaritet (12 V)**
- **Flimmer** — **dimmer, løs kobling, minimum last**
- **Lysstoff:** **blink, mørk ende** — **rør, starter, driver**
- **Halogen:** **varme, sikring**, **transformator**
- **RCD utløser** — **fukt, feil IP, jordfeil i armatur** — **pek** `verneutstyr-forstehjelp` / `maaling`
- **Ikke** erstatte **full feilsøking modul** — **belysningsspesifikke** feil

---

### Faglig teori

**Feilsøkingsrekkefølge (belysning):**

```
1. Symptom (helt av / flimmer / halv / én av flere)
2. Spenning på kurs? (bryter, sikring, RCD) → maaling-modul for prosedyre
3. Spenning etter dimmer/sensor?
4. Armatur/driver — bytt med kjent OK enhet
5. Dokumenter funn (K08)
```

**Symptom → typisk årsak:**

| Symptom | Vanlige årsaker |
|---------|-----------------|
| **Ingen lys, én armatur** | **Driver død**, **løs klemme**, **defekt LED**
| **Ingen lys, hele kurs** | **Sikring/RCD**, **bryter av**, **felles kabelbrudd**
| **Flimmer** | **Ukompatibel dimmer**, **løs kobling**, **for lav last**
| **Halv lysstoff** | **Rør slutt**, **starter** (gammel), **driver**
| **Lyser kort, så av** | **Overoppheting**, **driver beskyttelse**
| **RCD løser ved påslag** | **Fukt**, **feil IP**, **isolasjonssvikt i armatur/kabel**

**LED-spesifikt:**

- **Bytt armatur** — hvis **OK** → **driver/kilde** var feil
- **Dimbart:** test **uten dimmer** (direkte) — **isolér feil**
- **12 V stripe:** **driver** + **polaritet** + **volt** ⚠️

**Integrasjon:**

| Feil | Belysning | Utdypes |
|------|-----------|---------|
| «Måle spenning trygt» | **Symptom** | `maaling-feilsoking` |
| «RCD og person» | **Peke** | `verneutstyr-forstehjelp` |
| «Kabel dimensjon» | **Peke** | `installasjon` |

---

### Hvorfor regelen finnes i praksis

**Bytte armatur uten diagnose** skjuler **løs klemme** som **brenner**. **Dimmer** byttes mens **driver** er feil — **dyrt og unødvendig**.

---

### Praktisk eksempel

**Scenario:** **Kjøkken downlights** — **flimmer** på **dimmer**. **3 av 6** flimrer.

1. **Test:** **Direkte** (forbi dimmer) — **fortsatt flimmer** → **ikke bare dimmer**
2. **Sjekk:** **Løse** **GU10/230 V** koblinger i **takboks**
3. **Minimum last:** Dimmer merket **f.eks. 40–400 W** ⚠️ [VERIFISER: **les merkeplate** — min-last er **produsentavhengig**] — **6 × 7 W = 42 W** kan være **på grensen** for eldre dimmer
4. **Løsning:** **LED-dimmer** merket **trailing edge** + **ev. flere armaturer** på annen kurs
5. **K08:** Noter **dimmer-type** i **FDV**

---

### Typiske feil på teoriprøven

- **Bytt alt** uten **isolere** feil
- **Ignorer dimmer** i **flimmer-case**
- **Starter** på **LED-rør**
- **Multimeter** uten **modul** (velg **maaling** distraktor riktig)

---

### Eksamensfeller

| Felle | Riktig |
|-------|--------|
| «Flimmer = alltid dårlig LED» | **Dimmer/kobling/last** |
| «Halv rør = bytt alle» | **Ett rør** kan være feil |
| «RCD = bytt armatur» | **Isolasjon/fukt** først |
| «Mål alt før visuell sjekk» | **Enkel sjekk** først |

---

### Huskeregler

- **Isolér** dimmer/sensor med **direkte test**
- **LED + flimmer** → **dimmer + kobling**
- **Lysstoff** → **rør/driver**
- **RCD** → **fukt/IP/isolasjon**

---

### Hva kandidaten må kunne på teoriprøven

- **Koble symptom → årsak**
- **Rekkefølge** feilsøking
- **Skille** **belysning** og **generell** feilsøking
- **K08:** **dokumentere** funn

---

### Oppsummering

L5 er **feltarbeid** — **symptombasert**. **Måling** og **personsikkerhet** er **andre moduler**.

---

## L6 — Typiske eksamensoppgaver og feil

**Modul:** `belysning/eksamen-feil-belysning`  
**Varighet:** 12 min  
**Regelverk:** ELE3030 mønster · tverrgående K05/K06/K08

---

### Hva må kandidaten kunne?

- **5-stegs sjekkliste** for belysningsoppgaver
- **Modulgrense** mot **vekselstrøm, installasjon, kretsskjema, måling, DALI**
- **Integrerte scenario** — **bolig kjøkken, næring kontor, utendørs**
- **Eliminere distraktorer** systematisk

---

### Faglig teori

**ELE3030 mønster — belysning:**

| Type | Eksempel |
|------|----------|
| **Begreper** | lm vs lx, K, Ra |
| **Lyskilde** | Beste lm/W, LED vs halogen |
| **Rom/plassering** | Lux-nivå, benk, bad |
| **Styring** | PIR, dimmer, K06 |
| **Feilsøking** | Flimmer, halv rør |
| **Modulgrense** | «Hva hører til annen modul?» |

**5-stegs sjekkliste:**

```
1. Klassifiser: begrep / kilde / rom / styring / feil / modulgrense?
2. Er det K05 (montering/valg), K06 (energi) eller K08 (dokumentasjon)?
3. Trenger du watt/Ib? → vekselstrøm/installasjon — ikke lm
4. Eliminer distraktorer: DALI, lux-regning, vern-dybde, måle-CAT
5. Velg svar med enhet (lm, lx, K, lm/W)
```

**Modulgrense-tabell:**

| Distraktor | Riktig modul |
|------------|--------------|
| **P = U × I, Ib, cos φ, kWh-regning** | `vekselstrom-effekt` |
| **B16 holder?, sum W → Ib, Iz, kabeldimensjon** | `installasjon`, `vern-selektivitet` |
| **Symbol bryter/lampe/trappe** | `kretsskjemaer-symboler` |
| **Multimeter AC, spenningsprøve, luxmeter-prosedyre** | `maaling-feilsoking` |
| **DALI, KNX, Modbus** | **Utenfor ELE3030 belysning** |
| **Luxpunkt-beregning DIALux** | **Utenfor ELE3030** |
| **Nødlys full dimensjonering** | NEK 400-7-713 — **egen norm** ⚠️ |

**Quiz-design — modulgrense (v1.0.1):**

| Tema | `belysning`-quiz | Annen modul |
|------|------------------|-------------|
| lm, lx, K, Ra | ✅ | — |
| lm/W, lyskildetype, LED vs halogen | ✅ | Vekselstrøm: **kWh/P** |
| Plassering, arbeidslys, romtype | ✅ | — |
| PIR, skumring, dimmer, trappe | ✅ | — |
| Flimmer, driver, feilsøking | ✅ | Måling: **prosedyre** |
| «50 W → 5 W sparer X kWh» | ❌ | `vekselstrom-effekt` |
| «B16 for 104 W?» / Ib-regning | ❌ | `installasjon` / `vekselstrom-effekt` |
| Eksakt «437 lx stue» uten pensum | ❌ | ⚠️ [VERIFISER] før tall-stems |

**Integrert scenario (eksempel):**

«Kjøkken rehab: 8 downlights 7 W, dimmer, under skap LED 15 W, eier vil ha **varmt lys** og **lavt forbruk**.»

| Steg | Vurdering |
|------|-----------|
| **K06** | **7 W LED**, **sensor?**, **dimmer** |
| **K05** | **2700 K**, **plassering benk** |
| **K08** | **Noter armatur** |
| **Elektrisk (modulgrense)** | **8×7 + 15 = 71 W** — pek **Ib/vern** til `installasjon` / `vekselstrom-effekt` · **ikke** regn i belysning-quiz |
| **Feil svar** | «Bytt til 50 W halogen for varmere lys» |

---

### Hvorfor regelen finnes i praksis

Eksamen **blander moduler** med **samme ord** (watt, lux, lampe). **Sjekkliste** og **modulgrense** er **L6-kjerne**.

---

### Praktisk eksempel

**Scenario:** «Hvilken påstand er **feil**?»

- A) **lm/W** beskriver **energieffektivitet** for lyskilder  
- B) **4000 K** er **kjøligere** enn **2700 K**  
- C) **Lux** kan **måles** på **arbeidsflaten**  
- D) **DALI er standard dimmer** i **norsk bolig**

**Riktig feil:** **D** — DALI er **bus-system**, **ikke** synonym med dimmer.

---

### Typiske feil på teoriprøven

- **Hoppe modul** uten sjekkliste
- **Watt** der **lm** kreves
- **DALI** som **normal**
- **Lux-beregning** med **formel utenfor pensum**
- **Vern** i **ren belysnings-stem**

---

### Eksamensfeller

| # | Felle | Riktig |
|:-:|-------|--------|
| 1 | Watt = lys | **lm / lm/W** |
| 2 | Lux på eske | **lm på armatur** |
| 3 | K = watt | **K = farge** |
| 4 | DALI = pensum | **Avvis** |
| 5 | P=UI i lux-spørsmål | **Modulgrense** |
| 6 | Halogen i K06 | **LED** |
| 7 | PIR på kontor uten unntak | **Vurder oppgave** |
| 8 | Ingen arbeidslys kjøkken | **Benk** |

---

### Huskeregler

- **Sjekkliste før svar**
- **Enheter** avgjør modul
- **DALI/KNX/lux-regning** = **felle**
- **K06** = **LED + styring + lm/W**

---

### Hva kandidaten må kunne på teoriprøven

- Løse **minst én** oppgave per **L1–L5-type**
- **Modulgrense** — avvis **4 distraktorer**
- **Integrert scenario** — **K05 + K06 + K08**
- **Peke** **Ib/vern/måling** til **riktig modul**

---

### Oppsummering

L6 er **integrasjon og eksamenstaktikk**. Modulen `belysning` gir **praktisk lysforståelse** for **montør på ELE3030** — **uten** ingeniør-beregning og **uten** automasjonsdybde.

---

## Moduloppsummering

| Leksjon | Kjerne | K05 | K06 | K08 |
|---------|--------|:---:|:---:|:---:|
| L1 Lys-grunnbegreper | lm, lx, K, Ra | ✅ | ✅ | |
| L2 Lyskilder | LED, lm/W, IP | ✅ | ✅ | |
| L3 Plassering | Lux-nivå, rom, plassering | ✅ | | ✅ |
| L4 Styring | Dimmer, PIR, skumring | ✅ | ✅ | |
| L5 Feilsøking | Symptom → årsak | ✅ | | ✅ |
| L6 Eksamen | Sjekkliste, modulgrense | ✅ | ✅ | ✅ |

**Neste steg (utenfor dette dokumentet):** Quiz-produksjon → mikroleksjoner → seed for `belysning`.

**Status v1.0.1:** **KLAR FOR QUIZ** — se [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md).

---

## Relatert Phase 1 (ikke dupliser i quiz)

| P1-modul / leksjon | Full sti (eksempel) | P1 dekker | P2 `belysning` tester i stedet |
|--------------------|---------------------|-----------|--------------------------------|
| `grunnleggende-elektrisitet` / `effekt-energi` | `grunnleggende-elektrisitet/effekt-energi` | P, kWh, watt intro | **lm/lx**, **lm/W**, **lyskildevalg** |
| `installasjon` / `inntak-kurser` | `installasjon/inntak-kurser` | Kurser, grunnlast, belysning som last | **Armaturvalg**, **styring**, **plassering** |
| `installasjon` / `fordelingstavle` | `installasjon/fordelingstavle` | Tavle intro | **Ikke dupliser** — pek modulgrense |

> **Ingen dedikert P1-modul `belysning`** i repo per v1.0.1. P2 eier **full dybde L1–L6**.

---

## Referanser

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) · [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md) T14
- [THEORY_BELYSNING_CORRECTIONS.md](./THEORY_BELYSNING_CORRECTIONS.md) v1.0.1
- [THEORY_BELYSNING_REVIEW.md](./THEORY_BELYSNING_REVIEW.md)
- [THEORY_VEKSELSTROM_PHASE2.md](./THEORY_VEKSELSTROM_PHASE2.md) — P, Ib, kWh (modulgrense)
- [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) — symboler
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) — K05/K06/K08 (metadata ved quiz)
- NS 8200 ⚠️ [VERIFISER: gjeldende utgave]
- NEK 400-7-701 (våtrom) · NEK 400-7-715 (arbeidsplass) ⚠️ [VERIFISER]
