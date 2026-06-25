# Leksjonsopplevelse V3 — Befaring-modellen

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Status:** UX-design — **design only, ikke implementert**  
**Grunnlag:** [LESSON_MODEL_RESEARCH.md](./LESSON_MODEL_RESEARCH.md) · [EXAM_FIRST_PRINCIPLE.md](./EXAM_FIRST_PRINCIPLE.md) · [LESSON_WRITING_REVIEW.md](./LESSON_WRITING_REVIEW.md)

**Mål:** Når lærlingen er ferdig, skal følelsen være *«Jeg har nettopp vært med en elektriker på jobb»* — ikke *«Jeg har lest et kapittel»*.

---

## Executive summary

Dagens leksjonsskjerm viser **7 like seksjonskort med ikoner**. Det er lesbart, men det føles som **et strukturert dokument** — ikke en befaring. Befaring-modellen krever en ny opplevelse: **vertikal historie med tydelige stemmer**, ikke kapitteloverskrifter.

**Anbefalt opplevelse:** Én scrollbar **jobbhistorie** der hvert case er et **oppdrag**, forklaringen kommer i **montørens stemme**, og eksamensfeller er **varsler i øyeblikket** — ikke blokk 5 av 7.

---

## Designprinsipper

| Prinsipp | Betydning for appen |
|----------|---------------------|
| **Historie, ikke seksjoner** | UI viser ikke «Blokk 3: Slik fungerer det». UI viser «Kunden klager…» |
| **Stemmer, ikke overskrifter** | Kunden · Lærlingen · Montøren · Prøven — fire roller, ikke syv kapitler |
| **Ett oppdrag om gangen** | Hvert case er en visuell enhet; lærlingen fullfører mentalt ett problem før neste |
| **Eksamen i kontekst** | «På prøven…» kommer rett etter forklaringen — som montøren sier det muntlig |
| **Avslutning = dør ut** | «Ta med deg» er det siste montøren sier før du drar — ikke en oppsummeringskapittel |
| **Mobil, 3–5 min** | Ingen interaksjon som krever svar under lesing; flyt skal fungere med én tommel |

---

## Den komplette brukeropplevelsen

### Før leksjonen (kontekst)

Lærlingen kommer fra **moduloversikt** eller **leksjonsliste**. Hun trykker på «Varmeprinsipper» — ikke for å lese teori, men fordi hun skal **øve på dette emnet** før quiz.

**Forventning:** «Nå får jeg høre hvordan en erfaren gjør dette.»

---

### Hele flyten — fra åpning til quiz

```
┌─────────────────────────────────────────────────────────┐
│  HEADER — hvor du er (modul + leksjon), ikke kapittel   │
└─────────────────────────────────────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────────┐
│  HOOK (valgfri) — én setning: telefonen ringer…         │
└─────────────────────────────────────────────────────────┘
                          ↓
        ╔═══════════════════════════════════════╗
        ║  CASE 1 — første oppdrag              ║
        ╠═══════════════════════════════════════╣
        ║  1. Situasjon    (kunden / det du ser)║
        ║  2. Feil tanke   (hva mange tror)     ║
        ║  3. Montør sier  (forklaring + teori) ║
        ║  4. På prøven    (eksamensfelle)      ║
        ╚═══════════════════════════════════════╝
                          ↓
              [ diskret: «Neste oppdrag » ]
                          ↓
        ╔═══════════════════════════════════════╗
        ║  CASE 2 — andre oppdrag (hvis finnes) ║
        ║  (samme 4 deler)                      ║
        ╚═══════════════════════════════════════╝
                          ↓
        ╔═══════════════════════════════════════╗
        ║  CASE 3 — kort prikk (valgfri)        ║
        ║  Situasjon + Montør sier (kompakt)    ║
        ╚═══════════════════════════════════════╝
                          ↓
┌─────────────────────────────────────────────────────────┐
│  TA MED DEG — montørens avskjed (2–3 punkter)           │
└─────────────────────────────────────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────────┐
│  CTA — «Test det på quiz» (fast i bunnen eller etter)   │
└─────────────────────────────────────────────────────────┘
```

**Mental modell for lærlingen:** Jeg **fulgte med** på 2–3 små jobber. Montøren forklarte underveis. Nå tar jeg med meg det viktigste og prøver meg på quiz.

---

## Skjermflyt (LessonScreen V3)

### 1. Header — «hvor du er på jobb»

| Element | Innhold | Tone |
|---------|---------|------|
| Tilbake | Modul / leksjonsliste | — |
| Tittel | Leksjonstittel (kort) | «Varmeprinsipper og energi i bygg» |
| Undertittel | Modulnavn | «Varme og ventilasjon» — som **oppdragsområde**, ikke fagkapitte |
| Lesetid | «~4 min · 2 oppdrag» | Case-antall, ikke ordtelling |

**Ikke vis:** «Teori», «Leksjon 1 av 6», kompetansekoder, «Oppsummering»-kort over historien.

**Valgfritt:** Tynn **fremdriftslinje** (2–3 segmenter = antall cases) — subtil, ikke gamification.

---

### 2. Hook — telefonen ringer (valgfri)

**Visuelt:** Ingen eget kort. Én setning med **venstre kant** eller liten 📞-indikator — som push-varsel.

**Eksempel:**
> *Kunden ringer: stua er kald ved vinduet selv om ovnen går for fullt.*

**Formål:** Dra lærlingen inn i historien. Erstatter «Hvorfor dette kommer på eksamen».

**Hvis hook mangler:** Case 1 starter direkte med situasjon — ingen tom intro.

---

### 3. Case — kjernen i opplevelsen

Hvert case er **ett visuelt oppdrag**, ikke fire separate kort.

#### Anbefalt layout: **Samtale-tidslinje** (ikke 7 seksjonskort)

Vertikal **tidslinje** (tynn linje venstre) binder case sammen. Hvert steg har **rolle-etikett**, ikke pedagogisk overskrift.

| Del | Rolle-etikett | Visuell behandling |
|-----|---------------|-------------------|
| **Situasjon** | «Det du møter» eller «Kunden» | Nøytral boks, lett grå bakgrunn; kan ha anførselstegn |
| **Feil tanke** | «Mange tror» | Kursiv eller dempet tekst; **ikke** rød — det er ikke fare, det er misforståelse |
| **Montør sier** | «Montøren» | Primær stemme — hvit/lys boks, normal vekt; **det er hovedstemmen** |
| **På prøven** | «På prøven» | Varsel-boks (se farger nedenfor) |

**Mellom cases:** Diskret skille — «Neste oppdrag» med litt luft, ikke ny kapitteloverskrift.

#### Case 3 (kort prikk)

Kompakt variant: bare **Situasjon + Montør sier** (2 linjer hver). Ingen feil tanke / på prøven hvis ikke nødvendig. Visuelt mindre — lærlingen skjønner at dette er «en rask en til».

---

### 4. Ta med deg — avskjed

**Ikke** overskrift «Husk dette» med ikon 💡 som enda et seksjonskort.

**I stedet:** Avsluttende boks med etikett **«Ta med deg»** — montørens siste ord før du drar.

| Element | Design |
|---------|--------|
| Bakgrunn | **Myk grønn/teal tint** — ro, «klart», ikke alarm |
| Innhold | 2–3 korte punkter |
| Plassering | Siste innhold før quiz-knapp |
| Tone | «Husk dette når du drar» — muntlig |

**Grønn? Ja — men dempet.** Ikke sterkt success-grønt som «riktig svar i quiz». Mer «trygg avslutning». Tenk `#ecfdf5` / teal-50 — ikke neon.

---

### 5. Quiz-CTA — fra befaring til test

**Ikke:** «Start quiz (3 spørsmål)» som generisk knapp.

**Anbefalt:**
> **Test det du så på befaringen** · 3 spørsmål

Knappen kommer **etter** «Ta med deg». Lærlingen skal føle at quiz er **natural next step** — ikke ny modus.

**Valgfritt senere:** «Case 1 av 2 lest» — ikke i V3.

---

## Hvordan lærlingen leser en leksjon (tidslinje i hodet)

| Minutt | Hva skjer | Følelse |
|--------|-----------|---------|
| 0:00 | Header + hook | «Ok, ekte situasjon» |
| 0:30 | Case 1 situasjon | «Kjenner jeg igjen dette» |
| 0:45 | Feil tanke | «Ja, det hadde jeg kanskje tenkt» |
| 1:30 | Montør sier | «Aha — derfor» |
| 1:45 | På prøven | «Dette må jeg passe meg for» |
| 2:00 | Case 2 | «Neste jobb» |
| 3:30 | Ta med deg | «Dette tar jeg med meg» |
| 3:45 | Quiz-knapp | «Nå prøver jeg» |

**Total:** 3–5 minutter. **Ingen stopp** der lærlingen tenker «nå er det teori-kapittel».

---

## Hvordan en erfaren elektriker ville forklart det (stemme i UI)

Montøren er ** ikke en avatar** og **ikke en chatbot**. Han er en **stemme** representert gjennom typografi og etikett.

| Montør på jobb | App-ekvivalent |
|----------------|----------------|
| «Hør her…» | Etikett «Montøren» |
| «Kunden tror det er for liten ovn» | Etikett «Mange tror» |
| «På prøven lure de deg med…» | Etikett «På prøven» |
| «Husk dette i bilen hjem» | Etikett «Ta med deg» |

**Tone i copy (for forfattere):**
- Korte setninger
- «Du» — lærlingen er med
- Ingen «kandidaten skal»
- Eksamen nevnes **kun** i «På prøven»-blokken

**Montør sier**-blokken kan inneholde teori — men UI viser aldri ordet «Teori» eller «Slik fungerer det».

---

## UI-evaluering — spørsmål og svar

### Er «seksjonskort» riktig UI?

**Nei — ikke for Befaring-modellen.**

| Seksjonskort (i dag) | Problem |
|----------------------|---------|
| 7 like kort med ikoner | Signaliserer **dokumentstruktur** |
| Overskrift = pedagogisk blokk | Lærebok-kapittel |
| Like visuell vekt | Eksamensfelle like viktig som hook |

**Anbefaling:** **Case-container** med **indre stemme-lag** — ett ytre kort per oppdrag, fire indre nivåer uten egne kortkanter (eller bare «På prøven» som inset).

---

### Burde det føles mer som en samtale?

**Ja — delvis.**

Ikke full chat-UI (det impliserer svar og typing). Men **samtale-hierarki**:

- Kunden / situasjon = **sitat-følelse**
- Montøren = **hovedforteller**
- På prøven = **aside** til lærlingen

Tenk **podcast-transkript** eller **Messenger-tråd du bare leser** — ikke Wikipedia.

---

### Kunne callouts brukes smartere?

**Ja.** I dag: generisk amber callout for eksamensfelle.

**V3 callout-regler:**

| Type | Farge | Ikon | Når |
|------|-------|------|-----|
| **På prøven** | Varm rød / amber | ⚠️ | Eksamensfelle — **inline i case** |
| **Mange tror** | Grå / ingen callout | — | Feil tanke — dempet, ikke alarm |
| **Montør sier** | Ingen callout — normal boks | — | Hovedinnhold |
| **Ta med deg** | Dempet grønn | ✓ eller ingen | Kun avslutning |

**Ikke** bruk callout for alt — da mister «På prøven» kraft.

---

### Burde scenarioene være visuelt tydeligere?

**Ja.**

| Teknikk | Formål |
|---------|--------|
| **Sted/rolle i første linje** | «Stue · panelovn» som liten tag over situasjon |
| **Anførselstegn** på kundesitat | Skiller historie fra forklaring |
| **Case-nummer** | «Oppdrag 1» — diskret, ikke «Scenario fra virkeligheten» |
| **Valgfri illustrasjon senere** | Enkel linje-tegning (ovn + vindu) — ikke i V3 scope |

Scenario skal **se annerledes ut** enn montørens forklaring — lærlingen skal umiddelbart se «her begynner historien».

---

### Burde eksamensfellene være røde varsler?

**Ja — tydelig, men ikke panikk.**

| Unngå | Gjør |
|-------|------|
| Rød som «feil svar i quiz» | Amber/rød **advarsel** — «pass på her» |
| Egen seksjon langt nede | **Inline** rett under montørens forklaring |
| Generisk «Eksamensfelle:» tittel | **Prøveformuleringen** som tittel: «2000 W = 2000 kWh i dag» |

Farge: **amber-50 border + amber-900 tekst** (som i dag) — fungerer. Kan **litt** sterkere venstre kant (3–4 px rød) for skanning.

---

### Burde «Ta med deg» alltid være grønn?

**Ja — konsekvent grønn/teal tint på tvers av alle leksjoner.**

| Begrunnelse |
|-------------|
| Lærlingen lærer: **grønt = dette tar jeg med meg** |
| Skiller avslutning fra **amber** (prøven) og **grå** (situasjon) |
| Positiv lukking — «klar for quiz» |

**Unntak:** Aldri grønn på feil/misforståelser — kun avslutning.

---

## Visuelt hierarki — oppsummert

```
Prioritet 1 ( mest synlig )   Montør sier
Prioritet 2                     Situasjon / Kunden
Prioritet 3                     På prøven (farge + ikon)
Prioritet 4                     Ta med deg (grønn avslutning)
Prioritet 5 ( minst synlig )    Feil tanke, hook, metadata
```

---

## Eksempel — Varmeprinsipper som lærlingen opplever det

*(Visuell beskrivelse — ikke kode)*

---

**Header**
> Varme og ventilasjon · Varmeprinsipper · ~4 min · 2 oppdrag

---

**Hook**
> 📞 Kunden ringer: stua er kald ved vinduet selv om ovnen går for fullt.

---

**Oppdrag 1** · *Stue · panelovn*

**Det du møter**
> «2000 W ovn midt i stua, full guffe, men jeg fryser ved vinduet.»

**Mange tror**
> «Da trenger du større ovn.»

**Montøren**
> Ovnen er ok — den varmer lufta. Men vinduet slipper ut varme fortere enn ovnen fyller på. Større ovn løser ikke det alene. Tenk varmetap og plassering.

**På prøven** ⚠️ *(amber boks)*
> **«Bare skru opp watt — da blir det varmt nok»**
> På prøven vil de at du ser **varmetap**, ikke større effekt.

---

*Neste oppdrag →*

---

**Oppdrag 2** · *Gulvvarme vs panelovn*

**Det du møter**
> «Hvorfor føles gulvvarme annerledes enn panelovn?»

**Montøren**
> Gulvvarme varmer opp gjennom gulv og flis — det er ledning. Panelovn varmer lufta som sirkulerer — konveksjon. Derfor føles de forskjellig.

**På prøven** ⚠️
> **«Gulvvarme varmer med konveksjon»**
> Nesten alltid feil — gulvvarme er ledning.

---

**Ta med deg** *(grønn boks)*
> · Watt = nå · kWh = over tid  
> · Steng dør/vindu før du skrur opp ovn  
> · Gulv = ledning · Ovn = luft  

---

**[ Test det på befaringen · 3 spørsmål ]**

---

## Hva som skal bort fra dagens opplevelse

| Fjern / endre | Hvorfor |
|---------------|---------|
| 7 like seksjonskort med emoji-ikoner | Lærebok-struktur |
| «Oppsummering»-kort over innhold | Duplikat; hook eller situasjon holder |
| «Nøkkelpunkter»-kort | Læreplan — erstattes av «Ta med deg» |
| Overskrift «Teori» | Montør sier erstatter |
| Like visuell vekt på alle seksjoner | Historie krever hierarki |
| «Start quiz» uten kontekst | Kobling til befaringen mangler |

---

## Overgang fra pilot (7 kort) til V3

| Pilot i dag | V3 opplevelse |
|-------------|---------------|
| `exam_relevance` | Hook eller start av case 1 situasjon |
| `key_takeaways` | **Fjern fra UI** — innhold i montør + ta med deg |
| `how_it_works` | Inni «Montøren» |
| `real_world_scenario` | Case.situasjon |
| `exam_trap` | Case.på_prøven |
| `common_mistakes` | Case.feil_tanke |
| `remember` | Ta med deg |

App kan **mappe** gammel JSON til ny presentasjon midlertidig — men **opplevelsen** skal designes for Befaring, ikke for 7 nøkler.

---

## Suksesskriterier (produktfølelse)

Leksjonen lykkes når lærlingen etter quiz kan si ja til:

- [ ] Jeg **husker situasjonen** — ikke bare definisjonen  
- [ ] Jeg vet **hva folk tar feil av** på prøven  
- [ ] Det føltes som **radgivning**, ikke pensum  
- [ ] Jeg visste **når jeg var ferdig** — ta med deg + quiz  
- [ ] Jeg ville **åpnet neste leksjon** — «enda et oppdrag»

**Fiasko-signaler:**
- «Mye å scrolle» uten historie  
- «Samme type boks om og om igjen»  
- «Jeg hoppet over midten og startet quiz»  

---

## Scope og faser (kun UX — ikke implementasjon)

| Fase | Opplevelse |
|------|------------|
| **V3.0** | Case-tidslinje, stemme-etiketter, farger (amber/grønn), ny CTA-tekst |
| **V3.1** | Sted-tags, case-fremdrift, sterkere situasjon-vs-montør typografi |
| **V3.2** | Enkle illustrasjoner per case, valgfri lyd («montør stemme») |

---

## Relasjon til andre dokumenter

| Dokument | Rolle |
|----------|-------|
| [LESSON_MODEL_RESEARCH.md](./LESSON_MODEL_RESEARCH.md) | **Innholdsstruktur** — Befaring-modellen |
| Dette dokumentet | **Opplevelses- og skjermdesign** |
| [LESSON_DATA_MODEL.md](./LESSON_DATA_MODEL.md) | Lagring — oppdateres senere med `cases[]` |
| [EXAM_FIRST_PRINCIPLE.md](./EXAM_FIRST_PRINCIPLE.md) | Alt UI skal tjene eksamensverdi, ikke fagdekning |

---

## Anbefalt opplevelse — én setning

> **Lærlingen scroller gjennom 2–3 oppdrag på befaring, hører montørens stemme underveis, får amber-varsel når prøven lurer, og avslutter med grønn «ta med deg» før quiz.**

Det er opplevelsen alle fremtidige leksjoner skal designes for.

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0.0 | 2026-06-14 | Første UX-design for Befaring-modellen |
