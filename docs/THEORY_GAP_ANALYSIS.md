# El-Teori — Teori-gap-analyse (Phase 1)

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Sprint:** Theory Expansion & Quality Upgrade  
**Formål:** Vurdere alle 25 Phase 1-leksjoner før utvidet teori og forbedrede forklaringer. Ingen nye quiz-spørsmål eller app-features i dette steget.

**Kilder:** `supabase/seed/phase1_lessons_content.sql` · [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md) · [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md) · [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)

---

## 1. Oppsummering

| Metrikk | Verdi | Mål (LESSON_STRUCTURE) | Vurdering |
|---------|-------|------------------------|-----------|
| Leksjoner analysert | **25** | 25 | ✅ |
| Leksjoner med teori | **25** | 25 | ✅ |
| Gjennomsnitt ordtelling | **~247 ord** | 300–800 ord | ⚠️ Under mål |
| Laveste ordtelling | 205 (`isolasjonsmotstand`) | 300 | ❌ |
| Høyeste ordtelling | 351 (`elektriske-storrelser`) | 800 | ⚠️ |
| Leksjoner med regneeksempel | **4** (16 %) | Anbefalt for beregningstema | ❌ |
| Leksjoner med FEL/NEK-paragrafreferanse | **0** | Anbefalt for regelverkstema | ❌ |
| Gjennomsnitt teorikvalitet (1–10) | **6,7** | ≥ 8 før quiz-utvidelse | ⚠️ |
| Gjennomsnitt eksamensrelevans (1–10) | **8,6** | — | ✅ Emnene er riktige |

### Hovedfunn

1. **Strukturen er konsistent** — alle leksjoner følger malen Introduksjon → Teori → Forklaring → Viktige begreper → Huskeregler.
2. **Dybden er for lav** — nesten alle leksjoner ligger 50–100 ord under minimumsmålet (300 ord). Innholdet er «intro-nivå», ikke «eksamensklar teori».
3. **Eksamensrelevante emner er valgt riktig**, men flere høyfrekvente eksamens-temaer er bare nevnt i forbifarten (overspenning, selektivitet, NEK-tabeller, verktøyinspeksjon).
4. **Phase 1 dekker ~6 av 20 kompetansemål delvis** — resten er planlagt Phase 2/3, men selv de dekkede målene (K01, K04, K05, K15) har tydelige hull *innen* eksisterende leksjoner.

### Anbefalt rekkefølge for teoriutvidelse

```
Prioritet 1 (høy eksamensvekt + svak teori i dag)
  → kabel-dimensjonering, vern-selektivitet, jordfeil-rcd, beskyttelse-sjokk,
    ohms-lov/effekt-energi (flere eksempler), internkontroll-hms

Prioritet 2 (solid grunnlag, trenger dybde)
  → fel-innledning, overstrom-beskyttelse, rom-soner-ip, jording-potential,
    isolasjonsmotstand, risikovurdering

Prioritet 3 (støttende / Phase 2 overlapper)
  → serie-parallell, kretsskjema-grunnlag, verneutstyr, maleinstrumenter
```

---

## 2. Metode

### 2.1 Vurderingskriterier — teorikvalitet (1–10)

| Score | Betydning |
|-------|-----------|
| 9–10 | Eksamensklar: dekker læringsmål fullt, gode eksempler, praktisk kobling, riktig dybde |
| 7–8 | Solid intro: struktur OK, hovedpoeng dekket, mangler eksempler eller dybde |
| 5–6 | Grunnleggende: riktig retning, men for kort eller overfladisk for teori alene |
| 3–4 | Utilstrekkelig: vesentlige deler av læringsmål mangler |
| 1–2 | Placeholder-nivå |

**Vektet etter:** ordtelling vs. mål, dekning av `learning_objectives`, forklaringskvalitet, praktiske eksempler, tabeller/begrepsavklaringer.

### 2.2 Vurderingskriterier — eksamensrelevans (1–10)

Basert på [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) og typisk ELE3030-teoriprøve: FEL/NEK, personsikkerhet, dimensjonering, vern, måling og feilsøking.

### 2.3 Teknisk måling

Ordtelling ekstrahert med `scripts/audit_theory_content.mjs` fra seed-filen (2026-06-14).

---

## 3. Moduloversikt

| Modul | Leksjoner | Snitt ord | Snitt teori | Snitt eksamen | Modulvurdering |
|-------|-----------|-----------|-------------|---------------|----------------|
| `grunnleggende-elektrisitet` | 5 | 287 | 6,8 | 8,6 | God struktur, trenger flere beregningseksempler |
| `sikkerhet` | 5 | 237 | 6,2 | 7,8 | K01–K04 emner riktige, internkontroll og PPE for tynne |
| `fel-forskrifter` | 5 | 259 | 7,4 | 9,4 | Sterkeste modul — men overspenning/EMC mangler helt |
| `maleteknikk` | 5 | 221 | 6,2 | 8,4 | Eksamensrelevant, men for generell uten konkrete grenseverdier |
| `installasjon` | 5 | 240 | 6,4 | 9,0 | Høy eksamensvekt, lavest teori-dybde vs. viktighet |

---

## 4. Leksjon-for-leksjon

### M01 — Grunnleggende elektrisitet

Støttende grunnlag (`foundation`). Høy eksamensfrekvens på beregninger.

---

#### L1 — `elektriske-storrelser`

| Felt | Verdi |
|------|-------|
| **Ord** | 351 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | foundation → K05, K14 |

**Styrker:** Dekker V, A, Ω, W med enheter og praktisk betydning. AC/DC nevnt på oversiktsnivå. Beste ordtelling i modulen.

**Mangler:**
- Prefiks (mA, kW, MΩ) og omregning
- Sammenheng mellom størrelser (spenning «driver» strøm)
- Frekvens (50 Hz) og vekselstrøm — grunnleggende for senere moduler
- Regneeksempel (enhetssjekk)

**Anbefalt utvidelse:** Legg til 2–3 enkle regneeksempler, tabell for prefiks, ett avsnitt om 230 V / 50 Hz i Norge. Mål: ~500 ord.

---

#### L2 — `ohms-lov`

| Felt | Verdi |
|------|-------|
| **Ord** | 295 |
| **Teorikvalitet** | **8/10** |
| **Eksamensrelevans** | **10/10** |
| **Kompetansemål** | foundation → K05, K14 |

**Styrker:** Formler, avledninger og godt regneeksempel (varmekolbe 230 V / 23 Ω). Kobler til feilsøking og kortslutning.

**Mangler:**
- Ekstra eksempel (finn R, finn U)
- Temperaturpåvirkning nevnt kort, men ikke eksemplifisert
- Grenser for gyldighet (ikke-lineære laster, elektronikk)

**Anbefalt utvidelse:** 2 ekstra mini-oppgaver med løsning, avsnitt om når Ohms lov *ikke* gjelder. Mål: ~450 ord.

---

#### L3 — `effekt-energi`

| Felt | Verdi |
|------|-------|
| **Ord** | 283 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | foundation → K05, K06 |

**Styrker:** P = U × I, P = I²R, P = U²/R. Kobling til sikring og kabeldimensjonering.

**Mangler:**
- Energi (kWh) og tidsberegninger — typisk eksamen
- Sammenheng med effekt → varme → brann
- Ingen gjennomgått regneeksempel (til tross for at ohms-lov har det)

**Anbefalt utvidelse:** Regneeksempel «2000 W varmeovn på 230 V — hvor mange ampere?», kWh-beregning over tid. Mål: ~450 ord.

---

#### L4 — `serie-parallell`

| Felt | Verdi |
|------|-------|
| **Ord** | 237 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **8/10** |
| **Kompetansemål** | foundation → K05, K14 |

**Styrker:** Klare formler, bolig = parallell, feilsøkingshint.

**Mangler:**
- Ingen regneeksempel (verken serie eller parallell)
- Ikke behandlet spenningsdeling i serie / strømdeling i parallell med tall
- Ikke koblet til total effekt i parallell

**Anbefalt utvidelse:** To mini-eksempler: 3 motstander i serie; 2 × 100 Ω i parallell. Skjema-referanse til L5. Mål: ~400 ord.

---

#### L5 — `kretsskjema-grunnlag`

| Felt | Verdi |
|------|-------|
| **Ord** | 257 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **7/10** |
| **Kompetansemål** | foundation → K05, K08 |

**Styrker:** L/N/PE, strømvei, skjema ≠ layout. Enlinje vs. strømloop nevnt.

**Mangler:**
- Ingen faktiske symboler (IEC/NEK) — bare begrepsliste
- Ingen enlinjeskjema-eksempel (selv tekstbeskrevet)
- Phase 2-modul `kretsskjemaer-symboler` vil overlappe — bør merkes som «intro»

**Anbefalt utvidelse:** Tabell med 8–10 vanligste symboler (spenningskilde, bryter, sikring, RCD, stikk, lampe). En enkel tekstbasert enlinje. Mål: ~450 ord.

---

### M02 — Sikkerhet

Dekker K01–K04. Høy eksamensprioritet.

---

#### L1 — `risikovurdering`

| Felt | Verdi |
|------|-------|
| **Ord** | 227 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **8/10** |
| **Kompetansemål** | K01, K02, K03, K04 |

**Styrker:** Risiko = sannsynlighet × konsekvens. Farer listet. Tiltakshierarki (eliminere → verneutstyr).

**Mangler:**
- Ingen trinnvis metode (identifiser → vurder → tiltak → dokumenter)
- Ingen risikomatrise eller eksempel (f.eks. arbeid i tavle)
- Ikke koblet til FEL § / internkontrollkrav
- Ergonomi og ytre påvirkninger (K02/K03) bare implisitt

**Anbefalt utvidelse:** Case: «Bytte gruppevern i aktiv tavle» — gjennomgått risikovurdering. Trinnmodell + dokumentasjonskrav. Mål: ~450 ord.

---

#### L2 — `arbeid-ved-spenning`

| Felt | Verdi |
|------|-------|
| **Ord** | 274 |
| **Teorikvalitet** | **8/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K01, K02, K03, K04 |

**Styrker:** Fem-stegs avspenning, bryter ≠ vern, restspenning, to-personers prinsipp. Praktisk og eksamensrelevant.

**Mangler:**
- Ikke referanse til FEL krav om spenningsløst arbeid
- Lås/skilt-prosedyrer kan utdypes
- Høyspent/jording og kortslutning nevnt kort — kan utelates eller utdypes i egen leksjon (Phase 2)

**Anbefalt utvidelse:** Sjekkliste som nummerert prosedyre, «vanlige feil»-boks (glemmer å teste alle faser). Mål: ~400 ord.

---

#### L3 — `internkontroll-hms`

| Felt | Verdi |
|------|-------|
| **Ord** | 220 |
| **Teorikvalitet** | **5/10** |
| **Eksamensrelevans** | **7/10** |
| **Kompetansemål** | K01, K02, K03, K04 |

**Styrker:** Grunnleggende begreper (HMS, avvik, rutine). FEL vs. internkontroll-skille.

**Mangler:**
- Ingen referanse til Arbeidsmiljøloven / Internkontrollforskriften
- Ikke hva en el-bedrifts internkontroll *inneholder* (opplæring, verktøykontroll, avvikssystem)
- Dokumentasjon og samsvarserklæring bare berørt — overlapper K01/K20
- Ingen eksempel på avviksmelding

**Anbefalt utvidelse:** «Typisk internkontroll i el-bedrift» — 5–6 elementer. Kobling til K01 (planlegging/dokumentasjon). Mål: ~500 ord. **Høy prioritet.**

---

#### L4 — `verneutstyr`

| Felt | Verdi |
|------|-------|
| **Ord** | 219 |
| **Teorikvalitet** | **5/10** |
| **Eksamensrelevans** | **7/10** |
| **Kompetansemål** | K03, K04 |

**Styrker:** PPE-liste, hansker ≠ primær spenningsbeskyttelse, inspeksjon nevnt.

**Mangler:**
- Ingen hanskekategorier (00–4) eller spenningsnivå
- Verktøyinspeksjon og vedlikehold (K04) ikke dekket
- Arc flash / vernebriller-klasser mangler
- Ingen «feil bruk»-eksempler

**Anbefalt utvidelse:** Tabell PPE etter arbeidstype. K04-innhold: inspeksjonsintervall, merking av defekt utstyr. Mål: ~500 ord. **Høy prioritet for K04.**

---

#### L5 — `forstehjelp-strom`

| Felt | Verdi |
|------|-------|
| **Ord** | 246 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **8/10** |
| **Kompetansemål** | K03 |

**Styrker:** Sikre scene, slå av strøm, ring 113, hjerte-lungeredning, forbrenning. Strømskade vs. vanlig skade.

**Mangler:**
- Ikke «frys»-refleksen / ikke berør offer ved usikkerhet
- Rytmisk strøm og «låst grep» — kort nevnt?
- Etterbehandling og meldeplikt

**Anbefalt utvidelse:** Steg-for-steg algoritme (flytdiagram-tekst), spesialtilfelle vann + strøm. Mål: ~400 ord.

---

### M03 — FEL og forskrifter

Sterkeste modul totalt. K02-kjerne for teoriprøve.

---

#### L1 — `fel-innledning`

| Felt | Verdi |
|------|-------|
| **Ord** | 244 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K01, K02 |

**Styrker:** Virkeområde, faglig vs. ukyndig, plikter, FEL vs. NEK-skille.

**Mangler:**
- FEL kapittelstruktur (hva finnes hvor)
- Samsvarserklæring — innhold og når den kreves (utdypes i Phase 3)
- Elvirksomhetsregisteret — praktisk betydning
- Phase 2-modul `fel-generelt` vil utvide — merk som intro

**Anbefalt utvidelse:** Oversiktstabell FEL-kapitler vs. tema. Eksempel på hva «ukyndig» likevel kan gjøre (lampe, sikring). Mål: ~450 ord.

---

#### L2 — `beskyttelse-sjokk`

| Felt | Verdi |
|------|-------|
| **Ord** | 273 |
| **Teorikvalitet** | **8/10** |
| **Eksamensrelevans** | **10/10** |
| **Kompetansemål** | K01, K02 |

**Styrker:** Grunnleggende + feilbeskyttelse, SELV/PELV, dobbel beskyttelse, indirekte berøring. Eksamenskjerne.

**Mangler:**
- Berøringsspenning og maks utkoblingstid (tabell fra NEK/FEL)
- Klasse I / II / III utstyr
- Beskyttelsesgrad IP kobles til egen leksjon — OK

**Anbefalt utvidelse:** Tabell utkoblingstid vs. spenning (forenklet). Klasse I/II/III med ikon-beskrivelse. Mål: ~500 ord.

---

#### L3 — `overstrom-beskyttelse`

| Felt | Verdi |
|------|-------|
| **Ord** | 254 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K01, K02 |

**Styrker:** Overlast vs. kortslutning, In vs. Ib, eksempler på merking.

**Mangler:**
- Kurvekarakteristikker B/C/D — høy eksamensfrekvens
- I²t og termisk/magnetisk utløsning (forenklet)
- Kobling til kabeldimensjonering (Iz ≥ In)

**Anbefalt utvidelse:** Kurveforklaring med scenario (C-kurve for motor/inrush). Koble til `kabel-dimensjonering`. Mål: ~500 ord.

---

#### L4 — `jordfeil-rcd`

| Felt | Verdi |
|------|-------|
| **Ord** | 251 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **10/10** |
| **Kompetansemål** | K01, K02 |

**Styrker:** Differanseprinsipp, 30 mA vs. 300 mA, testknapp, nuisance tripping.

**Mangler:**
- Type A vs. AC vs. B (moderne krav, EV, elektronikk)
- Selektiv RCD / tidsforsinkelse
- Krav per romtype — henvises til `rom-soner-ip`, men bør kryssrefereres tydeligere
- Utledningstid ≤ 300 ms — ikke tallfestet

**Anbefalt utvidelse:** Type-tabell, selektivitet med 300/30 mA-eksempel (koble til `vern-selektivitet`). Mål: ~500 ord. **Høy prioritet.**

---

#### L5 — `rom-soner-ip`

| Felt | Verdi |
|------|-------|
| **Ord** | 271 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K01, K02 |

**Styrker:** Bad soner 0–2, IP-grader, utendørs, garasje.

**Mangler:**
- Sone 0/1/2 med konkrete avstander (cm) — eksamen tester dette
- IPXX-tabell tolkning (IP44, IP65)
- Svømmebasseng / utendørs soner (kort)
- Ytre påvirkninger (K02) — mekanisk, kjemisk

**Anbefalt utvidelse:** ASCII/tegning av bad-soner med mål. IP-tabell for vanlige rom. Mål: ~500 ord.

---

### M04 — Måleteknikk

K14/K15. Eksamensrelevant, men innholdet er generelt.

---

#### L1 — `maleinstrumenter`

| Felt | Verdi |
|------|-------|
| **Ord** | 238 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **8/10** |
| **Kompetansemål** | K14, K15 |

**Styrker:** Multimeter, tangamperemeter, isolasjonstester, spenningsprøver.

**Mangler:**
- **CAT-kategorier (CAT II/III/IV)** — svært eksamensrelevant, sannsynligvis mangler eller svært kort
- Måleområde og oppløsning
- Kalibrering og sporbarhet

**Anbefalt utvidelse:** CAT-tabell etter arbeidssted (stikk vs. tavle vs. inntak). Mål: ~450 ord.

---

#### L2 — `male-spenning-strom`

| Felt | Verdi |
|------|-------|
| **Ord** | 223 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **8/10** |
| **Kompetansemål** | K14, K15 |

**Styrker:** Parallell vs. serie-kobling av instrument, belastning av krets.

**Mangler:**
- Konkret prosedyre med nummererte steg
- Feilkilder (jordfeil i instrument, feil skala)
- Strømmåling på tavle — sikkerhet

**Anbefalt utvidelse:** Steg-for-steg spenningsmåling i tavle (med avspenning). Mål: ~400 ord.

---

#### L3 — `isolasjonsmotstand`

| Felt | Verdi |
|------|-------|
| **Ord** | 205 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K14, K15 |

**Styrker:** 500 V DC, L-N/L-PE/N-PE, MΩ, dokumentasjon, ≥ 1 MΩ veiledende.

**Mangler:**
- Kortest leksjon i modulen
- NEK 400-tabellreferanse (ikke paragraf, men kapittel)
- Forskjellige krav ved ulike spenninger / kabeltyper
- K15 tilstandsvurdering — hva betyr 0,5 MΩ i praksis?

**Anbefalt utvidelse:** Eksempel protokoll, tolking av verdier (grønn/gul/rød). Mål: ~450 ord.

---

#### L4 — `jordingsmotstand`

| Felt | Verdi |
|------|-------|
| **Ord** | 216 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **8/10** |
| **Kompetansemål** | K14, K15 |

**Styrker:** Måling av jordelektrode, jordspyd, potensialutjevning.

**Mangler:**
- Grenseverdier (Ω) — typisk eksamen
- 3-punkts / 4-punkts metode
- Forskjell jordingsmotstand vs. jordfeilløkkeimpedans

**Anbefalt utvidelse:** Typiske maksverdier, når måling kreves, kobling til `jording-potential`. Mål: ~450 ord.

---

#### L5 — `sikker-maling`

| Felt | Verdi |
|------|-------|
| **Ord** | 214 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K14, K15 |

**Styrker:** Samler sikkerhetsprinsipper, PPE, avspenning, én hånd-regelen.

**Mangler:**
- Overlapp med `arbeid-ved-spenning` — bør kryssreferere
- Live-dekt testing (begrenset intro)
- Hva du aldri måler (usikker kategori)

**Anbefalt utvidelse:** «Gjør / gjør ikke»-liste. Koble til fem-stegs avspenning. Mål: ~400 ord.

---

### M05 — Fordeling og installasjon

Høyest eksamensvekt (K05). Lavest teori-dybde relativt til viktighet.

---

#### L1 — `fordelingstavle`

| Felt | Verdi |
|------|-------|
| **Ord** | 240 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K05 |

**Styrker:** Hovedbryter, hovedvern, gruppevern, RCD, merking, kursfortegnelse. OV nevnt kort.

**Mangler:**
- Ingen visuell/tekstbasert tavleoppbygging (top-down)
- Overspenningsvern (OV) — bare ett avsnitt; trenger egen utvidelse eller leksjon (K02)
- Målerplassering og krav

**Anbefalt utvidelse:** ASCII-skisse av tavle. Utvid OV-avsnitt eller flagg som «→ egen leksjon overspenning». Mål: ~450 ord.

---

#### L2 — `inntak-kurser`

| Felt | Verdi |
|------|-------|
| **Ord** | 250 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **9/10** |
| **Kompetansemål** | K05 |

**Styrker:** Inntak → måler → hovedvern → kurser. Typiske kurser i bolig.

**Mangler:**
- Dimensjonering inntakskabel / hovedsikring
- Målerens plassering og krav
- Effektberegning for bolig (samlet last)
- Ekom/tele — bare implisitt (Phase 3)

**Anbefalt utvidelse:** Eksempel bolig med 3–5 kurser og merking. Forenklet lastberegning. Mål: ~500 ord.

---

#### L3 — `jording-potential`

| Felt | Verdi |
|------|-------|
| **Ord** | 261 |
| **Teorikvalitet** | **7/10** |
| **Eksamensrelevans** | **10/10** |
| **Kompetansemål** | K05 |

**Styrker:** TN-system, PE/PEN/N, potentialutjevning, indirekte berøring.

**Mangler:**
- TN-S vs. TN-C-S vs. TT — tabell
- Hovedjordingsklemme, utjevningsledere
- Phase 2-modul `jording-potentialutjevning` vil utvide — merk som intro
- Ikke jordfeilløkkeimpedans (Zs) — høy eksamensfrekvens

**Anbefalt utvidelse:** System-tabell, enkelt Zs-eksempel (hvorfor det betyr noe for utkoblingstid). Mål: ~500 ord. **Høy prioritet.**

---

#### L4 — `kabel-dimensjonering`

| Felt | Verdi |
|------|-------|
| **Ord** | 231 |
| **Teorikvalitet** | **6/10** |
| **Eksamensrelevans** | **10/10** |
| **Kompetansemål** | K05 |

**Styrker:** Ib/In/Iz, spenningfall, 3G2,5, prosess i 5 steg. Tittel sier «grunnlag».

**Mangler:**
- **Ingen tabelloppslag** — eksamen krever dette
- Ingen regneeksempel spenningfall
- Forlegningsfaktorer bare listet
- Kortslutningsstrøm og vernutløsning bare nevnt

**Anbefalt utvidelse:** Fullt regneeksempel: 25 A komfyr, 20 m kabel, 3G2,5 vs. 3G4. Forenklet tabellutdrag. Mål: ~600 ord. **Høyeste prioritet i hele sprinten.**

---

#### L5 — `vern-selektivitet`

| Felt | Verdi |
|------|-------|
| **Ord** | 220 |
| **Teorikvalitet** | **5/10** |
| **Eksamensrelevans** | **8/10** |
| **Kompetansemål** | K05 |

**Styrker:** Hoved vs. gruppe, strøm/tids/energi-selektivitet, 300/30 mA-eksempel.

**Mangler:**
- Tittel sier «intro» — riktig, for tynt
- Ingen tidsstrøm-kurve eller numerisk eksempel
- Ikke koblet til overstrømskurver (B/C/D)
- Phase 2-modul `vern-kabel-dimensjonering` overlapper

**Anbefalt utvidelse:** Case: kortslutning på kurs 3 — hvilket vern løser ut og hvorfor. Koble til `overstrom-beskyttelse`. Mål: ~500 ord. **Høy prioritet.**

---

## 5. Kompetansemål — svakt dekket

Basert på Phase 1-innhold og [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md).

### 5.1 Delvis dekket i Phase 1 — trenger teoriutvidelse

| KM | Offisielt fokus | Phase 1-leksjoner | Status | Hull |
|----|-----------------|-------------------|--------|------|
| **K01** | Planlegging, dokumentasjon, internkontroll | `internkontroll-hms`, `fel-innledning` | ⚠️ Svakt | FDV, samsvarserklæring, arbeidsplanlegging, begrunnelse av valg |
| **K02** | Risiko, beskyttelse (sjokk, overstrøm, overspenning, EMC) | `risikovurdering`, `fel-*` (5) | ⚠️ Delvis | **Overspenning**, **EMC/støy**, berøringsspenning/utkoblingstid, ytre påvirkninger |
| **K03** | Sikkerhet, førstehjelp, HMS, **ergonomi** | `arbeid-ved-spenning`, `forstehjelp-strom`, `verneutstyr` | ⚠️ Delvis | **Ergonomi**, forebygging, drøfting/refleksjon (lav MCQ-verdi) |
| **K04** | Verktøy, verneutstyr, vedlikehold | `verneutstyr`, `internkontroll-hms` | ⚠️ Svakt | **Verktøyinspeksjon**, vedlikeholdsrutiner, internkontroll for utstyr |
| **K05** | Fordeling, dimensjonering, jording, effektfaktor | `installasjon` (5) | ⚠️ Delvis | **Effektfaktor**, målerarrangement, tabellbasert dimensjonering, Zs, kompensering |
| **K14** | Feilsøking, vedlikehold | `maleteknikk` (5) | ⚠️ Delvis | Systematisk feilsøkingsmetode, reparasjon/lønnsomhet — egen Phase 2-modul |
| **K15** | Tilstand, kvalitet, utbedring | `isolasjonsmotstand`, `jordingsmotstand` | ⚠️ Svakt | Tilstandsvurdering, anbefalinger, energieffektiv forbedring |

### 5.2 Ikke dekket i Phase 1 (planlagt senere)

| KM | Tema | Planlagt modul | Teoriprøve-prioritet |
|----|------|----------------|----------------------|
| **K06** | Lys, varme, sensorer, energimerking | `belysning`, `varme-ventilasjon` | Høy |
| **K07** | Ekom, nettverk, datasikkerhet | `ekom-datanettverk` | Middels |
| **K08** | Motor, PLS, EMC | `motor-styring` | Middels |
| **K09** | Sol, batteri, energiøkonomi | `energieffektivisering` | Middels |
| **K10** | Nød/reservestrøm, UPS | `nod-reservestrom` *(ny modul)* | Middels |
| **K11** | Brannalarm | `brannalarm-sikkerhet` | Middels |
| **K12** | Føringsvei, forlegning | `foringsvei-forlegning` *(ny modul)* | Middels |
| **K13** | Skjøting, terminering | `skjoting-terminering` *(ny modul)* | Lav |
| **K16–K17** | Arbeidsmiljø, bedriftsdemokrati | *(ingen modul)* | Lav |
| **K18–K19** | Etikk, avfall | `energieffektivisering` / valgfri | Lav |
| **K20** | Dokumentasjon, refleksjon | `dokumentasjon-fdv` | Høy |

### 5.3 Heatmap — Phase 1 teori vs. kompetansemål

```
        K01 K02 K03 K04 K05 K06 K07 K08 K09 K10 K11 K12 K13 K14 K15 K16-19 K20
Phase 1  ░░  ▒▒  ▒▒  ░░  ▒▒  ░░  ░░  ░░  ░░  ░░  ░░  ░░  ░░  ▒▒  ░░   ░░    ░░

░░ = ikke dekket   ▒▒ = delvis dekket   ██ = god dekning (ingen ██ i Phase 1)
```

**Konklusjon:** Ingen kompetansemål har *god* teori-dekning alene i Phase 1. K02 og K05 har best *emnerelevans*, men K01, K04 og K15 er **svakest dekket** blant de som faktisk har leksjoner.

---

## 6. Tverrgående gap (alle moduler)

| Gap | Berørte leksjoner | Eksamensvekt | Anbefaling |
|-----|-------------------|--------------|------------|
| **For få ord** (snitt 247 vs. mål 300–800) | Alle 25 | — | Utvid hver leksjon med 100–350 ord |
| **Mangler regneeksempler** | 21 av 25 | Høy | Minst 1–2 per beregningstema |
| **Ingen FEL/NEK-referanser** | Alle regelverk-leksjoner | Høy | Legg til «Krav i FEL / NEK 400 kap. X» der relevant |
| **Overspenning** | `fordelingstavle` (kort) | Høy | Ny leksjon `overspenning-beskyttelse` (Phase 2) eller utvid tavle-leksjon |
| **EMC/støy** | Ingen | Middels | Ny leksjon `emc-stoy` (Phase 2) |
| **Effektfaktor / AC-effekt** | Ingen | Høy | Modul `vekselstrom-effekt` (Phase 2) — grunnleggende nevnt i `effekt-energi` |
| **NEK-tabelloppslag** | `kabel-dimensjonering` | Høy | Utvid med konkret tabell-eksempel |
| **Verktøyinspeksjon** | Ingen | Middels | Utvid `verneutstyr` eller Phase 2-modul |
| **Systematisk feilsøking** | `maleteknikk` (implisitt) | Høy | Phase 2-modul `feilsoking-verifikasjon` |
| **FDV / samsvarserklæring** | `fel-innledning`, `internkontroll-hms` (kort) | Høy | Phase 3 `dokumentasjon-fdv` |
| **Duplikasjon Phase 2** | `jording-potential`, `kabel-dimensjonering`, `vern-selektivitet`, `kretsskjema-grunnlag` | — | Merk tydelig «intro — utdypes i modul X» i teori |

---

## 7. Prioritert utvidelsesplan (teori only)

### Sprint A — Eksamenskjerne (10 leksjoner)

Utvid disse først; høyest ratio eksamensvekt / nåværende kvalitet:

| # | Leksjon | Fra → til (ord) | Fokus for utvidelse |
|---|---------|-----------------|---------------------|
| 1 | `kabel-dimensjonering` | 231 → ~600 | Tabell, spenningfall-regning, komfyr-eksempel |
| 2 | `jordfeil-rcd` | 251 → ~500 | Type A/AC, utkoblingstid, selektivitet |
| 3 | `beskyttelse-sjokk` | 273 → ~500 | Utkoblingstid, klasse I/II/III |
| 4 | `jording-potential` | 261 → ~500 | TN-systemer, Zs-intro |
| 5 | `overstrom-beskyttelse` | 254 → ~500 | Kurver B/C/D, I²t |
| 6 | `internkontroll-hms` | 220 → ~500 | Bedriftens system, K01-kobling |
| 7 | `vern-selektivitet` | 220 → ~500 | Case kortslutning, koordinering |
| 8 | `ohms-lov` | 295 → ~450 | Flere eksempler |
| 9 | `effekt-energi` | 283 → ~450 | kWh, varme, sikring |
| 10 | `rom-soner-ip` | 271 → ~500 | Sone-mål, IP-tabell |

### Sprint B — Solidifiering (10 leksjoner)

| # | Leksjon | Fokus |
|---|---------|-------|
| 11 | `fel-innledning` | FEL-struktur, samsvar intro |
| 12 | `inntak-kurser` | Lastberegning, kursoversikt |
| 13 | `fordelingstavle` | Tavle-skisse, OV |
| 14 | `isolasjonsmotstand` | Protokoll, tolking |
| 15 | `maleinstrumenter` | CAT-kategorier |
| 16 | `risikovurdering` | Case + trinnmodell |
| 17 | `verneutstyr` | K04 verktøyinspeksjon |
| 18 | `arbeid-ved-spenning` | Sjekkliste |
| 19 | `elektriske-storrelser` | Prefiks, 50 Hz |
| 20 | `sikker-maling` | Gjør/gjør ikke |

### Sprint C — Støtte (5 leksjoner)

| # | Leksjon | Fokus |
|---|---------|-------|
| 21 | `serie-parallell` | Regneeksempler |
| 22 | `kretsskjema-grunnlag` | Symboltabell |
| 23 | `forstehjelp-strom` | Algoritme |
| 24 | `male-spenning-strom` | Prosedyre |
| 25 | `jordingsmotstand` | Grenseverdier |

---

## 8. Kvalitetsmal for revidert teori

Før leksjon regnes «ferdig for quiz-utvidelse», bør den oppfylle:

- [ ] **300–800 ord** (minimum 300)
- [ ] Alle `learning_objectives` dekket eksplisitt
- [ ] Minst **ett praktisk eksempel** (der relevant)
- [ ] Minst **ett regneeksempel** (beregningstema)
- [ ] **FEL/NEK-referanse** (regelverkstema) — kapittel/paragraf der mulig
- [ ] **Kryssreferanse** til relaterte leksjoner
- [ ] «Intro»-leksjoner merket tydelig der Phase 2 utdyper
- [ ] `metadata.content_version` bumpes (f.eks. 1.1.0)

---

## 9. Konklusjon

Phase 1-leksjonene er et **solid første utkast** med riktig struktur og emnevalg, men **ikke klare som eneste teori-kilde** før quiz utvides. Snitt teorikvalitet **6,7/10** reflekterer at innholdet treffer riktige temaer (snitt eksamensrelevans **8,6/10**) uten tilstrekkelig dybde, eksempler og regelverksforankring.

**Sterkeste leksjoner i dag:** `ohms-lov`, `arbeid-ved-spenning`, `beskyttelse-sjokk`  
**Svakeste leksjoner i dag:** `internkontroll-hms`, `verneutstyr`, `vern-selektivitet`, `isolasjonsmotstand`  
**Svakeste kompetansemål i Phase 1:** K01, K04, K15 (plus manglende K02-temaer overspenning/EMC)

Neste steg i Theory Expansion-sprinten: skrive utvidet teori for Sprint A-leksjonene (§7), deretter faglig review — **uten** nye quiz-spørsmål inntil teori er godkjent.

---

## Referanser

- [LESSON_STRUCTURE.md](./LESSON_STRUCTURE.md)
- [COMPETENCY_MAPPING.md](./COMPETENCY_MAPPING.md)
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)
- [CONTENT_COVERAGE.md](./CONTENT_COVERAGE.md)
- [supabase/seed/phase1_lessons_content.sql](../supabase/seed/phase1_lessons_content.sql)
- `scripts/audit_theory_content.mjs`
