# Exam First — Prosjektets grunnlov

**Versjon:** 1.1.0  
**Dato:** 2026-06-14  
**Status:** **Høyeste styringsdokument** — overordner all annen innholdsdokumentasjon  
**Gjelder for:** Teori · quiz · mikroleksjoner · forklaringer · generatorer · validatorer · fremtidig innhold

---

## Dette dokumentet er prosjektets grunnlov

Alle innholdsbeslutninger i El-Teori / ELE3030-appen skal kunne spores tilbake hit.

Hvis et annet dokument er i konflikt med dette — **dette dokumentet vinner**.

| Dokument | Rolle etter denne grunnloven |
|----------|------------------------------|
| [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md) | **Pedagogisk kontrakt** — hvordan leksjon oppleves (mikrolæring) |
| [MICROLESSON_RESEARCH.md](./MICROLESSON_RESEARCH.md) | **Beslutningsgrunnlag** — granularitet og split |
| [LESSON_CONTENT_STANDARD_V2.md](./LESSON_CONTENT_STANDARD_V2.md) | **Underordnet** — format og struktur, ikke formål |
| [LESSON_REVIEW_V2_CHECKLIST.md](./LESSON_REVIEW_V2_CHECKLIST.md) | **Underordnet** — kvalitetsport, ikke mål i seg selv |
| [THEORY_PIPELINE_ARCHITECTURE.md](./THEORY_PIPELINE_ARCHITECTURE.md) | **Underordnet** — hvordan innhold produseres, ikke hva som produseres |
| [LESSON_DATA_MODEL.md](./LESSON_DATA_MODEL.md) | **Underordnet** — hvordan innhold lagres, ikke hvorfor |
| [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) | **Komplementær** — hvilke moduler først; styres av samme prinsipp |
| [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md) | **Underordnet** — tone og form, ikke innholdsmengde |

---

## Ett spørsmål — oppsummerer alt

Før noe innhold godkjennes, stilles dette spørsmålet:

> **«Hjelper dette lærlingen med å bestå ELE3030-teoriprøven og tenke som en god elektriker?»**

| Svar | Handling |
|------|----------|
| **Nei** | Innholdet skal **ikke eksistere** i appen |
| **Usikker** | **Forkort** eller **omskriv** — aldri «behold til vi er sikre» |
| **Ja** | Behold — men bare det som er nødvendig for svaret |

---

## Hva denne appen er — og ikke er

### Appen er IKKE

- En digital lærebok
- Et oppslagsverk
- Et komplett elektrokompendium
- En erstatning for læreplan, norm eller praksis

### Appen har ETT hovedmål

**Hjelpe lærlingen med å bestå ELE3030-teoriprøven** ved å lære det som faktisk er relevant — presentert slik at lærlingen kan bruke det under press på prøven.

Etter **én leksjon** skal lærlingen tenke:

> *«Nå skjønner jeg dette, og jeg kommer til å kjenne det igjen hvis det dukker opp på eksamen.»*

**Mikrolæring:** Én leksjon = **én eksamensidé** — ikke «nå har jeg lest om emnet». Lærlingen skal kunne gjenfortelle **hovedpoenget i én setning** etter 2–3 minutter.

Ikke:

> *«Nå har jeg lest om emnet.»*  
> *«Nå vet jeg hva som står i normen.»*  
> *«Nå er jeg faglig oppdatert.»*

---

## Hovedprinsipp

Alt innhold skal oppfylle **minst ett** av disse to kravene:

### Krav 1 — Eksamensgevinst

**Øker sannsynligheten for at lærlingen svarer riktig på ELE3030-eksamen.**

Innholdet må kunne knyttes til minst ett typisk prøvespørsmål, eksamensfelle eller høyfrekvent tema.

### Krav 2 — Montørtenkning

**Lærer bort praktisk montørtenkning som typisk testes gjennom scenariooppgaver.**

Lærlingen skal gjenkjenne situasjoner fra felt og prøve («panelovn og kalde vinduer», «måle spenningsløst før arbeid», «velge riktig vern») — ikke bare memorere definisjoner.

### Utkastelsesregel

Hvis innholdet **ikke** oppfyller krav 1 **eller** krav 2:

**→ det skal ikke være med.**

Ingen unntak for «faglig interessant», «står i læreplanen», «pedagogisk vanlig» eller «slik skrives lærebøker».

---

## Mikrolæring — operativ grunnregel

Eksamen tester **idéer i scenarioer**, ikke kapitler. Innholdsproduksjon følger derfor:

| Regel | Standard |
|-------|----------|
| **Læringsenhet** | 1 eksamensidé per leksjon |
| **Quiz per leksjon** | 1–2 (maks 3 kun ved koherent triplett — se [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md)) |
| **Lesetid** | 2–3 minutter |
| **1 oppdrag ↔ 1 quiz** | Primær kobling — aldri komprimer to spørsmål i én montør-monolog |

### Splitt leksjonen når

- flere **systemer** introduseres
- flere **scenario-typer** kreves (kunde / lærling-feil / dokumentasjon)
- montøren må forklare **flere uavhengige konsepter**
- teksten føles som et **kapittel** eller emne-bucket

**Exam First:** Bedre **12–18 korte leksjoner** i en modul enn **6 brede** — hvis modulen har mange distinkte eksamensidéer. Se [MICROLESSON_RESEARCH.md](./MICROLESSON_RESEARCH.md).

---

## Prioriteringspyramiden

All innholdsproduksjon følger denne rangeringen. Høyere nivå vinner alltid ved plasskonflikt.

```
                    ┌─────────────────────────┐
                    │  Nivå 1 — MÅ ALLTID MED │
                    └─────────────────────────┘
                              ▲
                    ┌─────────────────────────┐
                    │  Nivå 2 — BØR VÆRE MED  │
                    └─────────────────────────┘
                              ▲
                    ┌─────────────────────────┐
                    │ Nivå 3 — KUN HVIS PLASS │
                    └─────────────────────────┘
                              ▲
                    ┌─────────────────────────┐
                    │ Nivå 4 — IKKE I HOVED-  │
                    │         innhold           │
                    └─────────────────────────┘
```

### Nivå 1 — Må alltid være med

Dette er appens kjerne. Uten dette er modulen ikke eksamensverdig.

| Type innhold | Eksempler |
|--------------|-----------|
| Klassiske eksamenstema | FEL personsikkerhet, jordfeil, RCD, dimensjonering, spenningsløst arbeid |
| Høyfrekvente spørsmålstyper | «Hva er feil?», «Hva gjør du først?», «Velg riktig vern» |
| Typiske montørscenarioer | Tavlerom, bad/støvsoner, panelovn, måling før arbeid |
| Vanlige feil | Det lærlingen faktisk velger feil på prøven |
| Eksamensfeller | Formuleringer og distraktorer som koster poeng |

**Regel:** Hver leksjon og hvert quiz-spørsmål skal bidra til minst ett nivå-1-element.

### Nivå 2 — Bør være med

Støtter nivå 1 — inkluderes når det gjør nivå 1 forståelig.

| Type innhold | Eksempler |
|--------------|-----------|
| Prinsipper som forklarer nivå 1 | Hvorfor RCD utløser, hvorfor kabel dimensjoneres |
| Begreper som trengs for å forstå spørsmål | Effekt vs. energi, TN-system, IP-klasser (kort) |
| Praktisk forståelse | «Slik tenker montøren» — ikke «slik definerer pensum» |

**Regel:** Inkluder bare det minimum som gjør nivå 1 brukbart. Hvis det kan kuttes uten tap av quiz-ytelse — kutt.

### Nivå 3 — Kun hvis det er plass

Tillatt bare når nivå 1 og 2 er dekket **og** leksjonen fortsatt er under lengdegrense (**150–250 ord** standard · maks **350** ved triplett-unntak).

| Type innhold | Håndtering |
|--------------|------------|
| Normdetaljer | Én kort setning — aldri som hovedargument |
| Historikk | Utelates |
| Avanserte unntak | Én setning eller utelates |
| Sjeldne spesialtilfeller | Valgfri fordypning — **ikke** hovedinnhold |

**Regel:** Ved tvil — utelat. Nivå 3 skal aldri dominere en leksjon.

### Nivå 4 — Skal ikke være i hovedinnhold

Dette materialet hører **ikke** i appens læringsflyt.

| Type innhold | Handling |
|--------------|----------|
| Læreboktekst | Fjern |
| Dokumentasjonsspråk | Omskriv til montørspråk eller fjern |
| Lange teoriforklaringer | Forkort drastisk eller fjern |
| Komplett fagdekning | Utelates — appen dekker eksamen, ikke faget |
| Ingeniørstoff | Utelates |
| Informasjon som nesten aldri testes | Utelates eller flyttes til valgfri fordypning |

**Regel:** Nivå 4 i hovedinnhold er en **feil** — uansett hvor faglig korrekt det er.

---

## Operasjonelle regler

Disse reglene gjelder **alle moduler**, **alle faser**, **alt innholdstyper**.

### Teori (leksjoner)

| Situasjon | Handling |
|-----------|----------|
| Leksjon dekker **mer enn én distinkt eksamensidé** | **Splitt** — ikke komprimer |
| Avsnitt hjelper ikke lærlingen svare på **leksjonens** quiz | **Fjern** |
| Leksjon har **5 quiz** men **3 oppdrag** | **Feil granularitet** — splitt eller dokumenter triplett |
| Scenario gjør **ett** spørsmål lettere å huske | **Behold** |
| Forklaring kan halveres uten tap av quiz-ytelse | **Forkort** |
| Leksjon er over **350 ord** (250 uten triplett) | **Kutt** — eller splitt i to leksjoner |
| Emne-tittel («Elektrisk oppvarming») uten spiss idé | **Omdøp og splitt** — f.eks. «Panelovn og brennbart» |

### Quiz (spørsmål)

| Situasjon | Handling |
|-----------|----------|
| Spørsmål tester sjelden eller aldri eksamensrelevant stoff | **Fjern spørsmålet** |
| Distraktor er urealistisk — lærlingen lærer ingenting av å ta feil | **Omskriv** |
| Spørsmål krever regning utenfor ELE3030-nivå | **Forenkle eller fjern** |
| Spørsmål overlapper annet spørsmål uten ny læring | **Fjern ett** |
| Scenario er typisk for prøven | **Prioriter** — dette er gullstandard |

### Mikroleksjoner og forklaringer (etter quiz)

| Situasjon | Handling |
|-----------|----------|
| Forklaring gjentar hele leksjonen | **Kutt** — forklar bare feilen og det riktige svaret |
| Mikroleksjon introduserer nytt stoff | **Flytt til leksjon** eller fjern |
| §-henvisning uten eksamensverdi | **Fjern** |
| Forklaring sier *hvorfor* feil svar er vanlig | **Behold** — dette er nivå 1 |

### Generatorer og validatorer

| Situasjon | Handling |
|-----------|----------|
| Generator kopierer gammel THEORY med markdown | **Avvis** — bryter grunnloven uansett format |
| Validator sjekker bare format, ikke eksamensverdi | **Utvid** — minst manuell review mot denne grunnloven |
| Innhold passer V2-format men er lærebok-aktig | **Avvis** — format er ikke mål |

### Moduler og produksjon

| Situasjon | Handling |
|-----------|----------|
| Modul har lav eksamensfrekvens | **Færre spørsmål, kortere teori** — se [EXAM_PRIORITY.md](./EXAM_PRIORITY.md) |
| Kompetansemål dekkes bare på teori, aldri testet | **Ikke grunn til innhold alene** |
| Fagperson vil ha «full dekning» | **Avslå** — eksamensverdi styrer, ikke faglig fullstendighet |

---

## Review-regel (obligatorisk før godkjenning)

Før **enhver** leksjon, quiz, forklaring eller mikroleksjon godkjennes — stilles dette spørsmålet:

> **«Øker dette sannsynligheten for at lærlingen svarer riktig på ELE3030-eksamen eller løser et typisk montørscenario?»**

| Svar | Handling |
|------|----------|
| **Nei** | Fjern |
| **Usikker** | Forkort eller omskriv |
| **Ja** | Behold |

### Ugyldige begrunnelser

Følgende er **aldri** akseptable begrunnelser for å inkludere innhold:

- «Det står i normen»
- «Det er pedagogisk vanlig»
- «Slik skrives lærebøker»
- «Kandidaten bør kjenne til dette generelt»
- «Det dekker kompetansemål Kxx»
- «Det er faglig interessant»
- «Vi har plass i leksjonen»

### Gyldige begrunnelser

- «Dette dukker ofte opp på ELE3030»
- «Dette er en klassisk eksamensfelle»
- «Lærlingen velger ofte feil på akkurat dette»
- «Scenarioet matcher typiske prøveoppgaver»
- «Uten dette forstår lærlingen ikke spørsmål X i modulen»

---

## Mål for lærlingen

| Mål | Betydning |
|-----|-----------|
| **Maksimal eksamensverdi** | Hvert minutt brukt i appen skal øke sannsynligheten for riktig svar |
| **Minimal kognitiv belastning** | Kort, fokusert — **én idé** · 2–3 min · ingen tekstvegger |
| **Ingen fylltekst** | Hvert avsnitt har jobb |
| **Ingen lærebokspråk** | Montør → lærling, ikke pensum → student |
| **Ingen teori «bare fordi den er faglig interessant»** | Interesse ≠ eksamensverdi |

---

## Valgfri fordypning (fremtidig)

Stoff som er **faglig korrekt** men **sjelden testet** skal **aldri** i hovedinnhold.

Det kan plasseres i:

- Valgfri «Les mer»-seksjon (eksplisitt opt-in)
- Egen skjerm brukeren må navigere til bevisst
- Internt arkiv for fagpersoner — **ikke** i læringsflyt

Hovedflyt = leksjon → quiz → forklaring. Alt der må bestå review-regelen.

---

## Konsekvenser for prosjektets arkitektur

Grunnloven påvirker hvordan vi bruker de tekniske dokumentene — ikke omvendt.

| Område | Konsekvens |
|--------|------------|
| **Leksjonsgranularitet** | **1 idé · 1–2 quiz** — moduler kan ha flere leksjoner, færre idéer per leksjon |
| **Befaring-format (v3)** | Mikrostruktur: oppdrag → montør — se [GOLD_STANDARD_LESSON.md](./GOLD_STANDARD_LESSON.md) |
| **7 leksjonsblokker (V2 legacy)** | Kun fallback — ikke standard for ny produksjon |
| **JSONB datamodell** | Uendret — flere `lessons`-rader per modul er forventet |
| **Pipeline** | Validator avviser nivå-4-innhold og overbredde leksjoner |
| **Quiz-volum per modul** | Styres av eksamensfrekvens — **flere korte leksjoner**, ikke færre brede |

---

## Hvem håndhever grunnloven

| Rolle | Ansvar |
|-------|--------|
| **Forfatter** | Skriver med review-regelen foran seg |
| **Fagreviewer** | Avviser nivå 4; krever begrunnelse knyttet til eksamen |
| **Validator (fremtidig)** | Teknisk format + forbudte mønstre |
| **Generator** | Produserer ikke innhold — men skal ikke omgå kvalitetsport |
| **Utvikler** | Bygger pipeline som gjør det **vanskelig** å slippe dårlig innhold gjennom — ikke som erstatning for faglig vurdering |

---

## Beslutningshierarki (fullt)

```
1. EXAM_FIRST_PRINCIPLE.md     ← DU ER HER (grunnlov)
        ↓
2. GOLD_STANDARD_LESSON.md   ← pedagogisk kontrakt (mikrolæring)
        ↓
3. EXAM_PRIORITY.md            ← hvilke moduler / hvor mye quiz
        ↓
4. LESSON_CONTENT_STANDARD_V2  ← format og struktur
        ↓
5. LESSON_REVIEW_V2_CHECKLIST  ← pass/fail før merge
        ↓
6. THEORY_PIPELINE_ARCHITECTURE ← hvordan innhold produseres
        ↓
7. LESSON_DATA_MODEL           ← hvordan innhold lagres
```

Ved konflikt: **høyere nummer viker for lavere nummer**.

---

## Suksesskriterier for prosjektet

Grunnloven er oppfylt når:

- [ ] Ingen leksjon inneholder nivå-4-innhold i hovedflyt
- [ ] Hvert quiz-spørsmål kan begrunnes med eksamens- eller scenarioverdi
- [ ] **Standard leksjon:** 1 eksamensidé · 1–2 quiz · 2–3 min lesetid
- [ ] Lærlingen fullfører leksjon + quiz på **under 5 minutter** per mikroleksjon (typisk)
- [ ] Fagpersoner sier «dette ligner det som faktisk testes» — ikke «dette dekker pensum»
- [ ] Ingen innholdsbeslutning begrunnes med norm, lærebok eller kompetansemål alene
- [ ] Brede emne-leksjoner (3+ distinkte idéer) er splittet eller dokumentert som triplett-unntak

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.1.0 | 2026-06-14 | Mikrolæring: 1 idé · 1–2 quiz · split-regler · GOLD_STANDARD i hierarki |
| 1.0.0 | 2026-06-14 | Første grunnlov — prosjektets høyeste prinsipp |
