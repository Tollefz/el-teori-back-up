# Pedagogical Improvements Report — Sprint G

**Versjon:** 3.0.0  
**Dato:** 2026-06-14  
**Sprint:** G — Pedagogical Upgrade  
**Kilde:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) → [QUIZ_EXPLANATIONS_PHASE1_V3.md](./QUIZ_EXPLANATIONS_PHASE1_V3.md)  
**Omfang:** 100 mikroleksjoner, 0 nye spørsmål  

---

## Sammendrag

Sprint D (v2) leverte teknisk korrekte, dyptgående mikroleksjoner. Sprint G (v3) beholder samme struktur (8 seksjoner, samme spørsmål, samme fasit) men omskriver innholdet for **eksamen og arbeidsliv**.

| Metrikk | v2 (Sprint D) | v3 (Sprint G) |
|---------|---------------|---------------|
| Spørsmål | 100 | 100 |
| Gjennomsnittlig ordtelling | ~231 | ~354 |
| Minimum ordtelling | 150 | 150+ |
| Eksamensfelle-format | «Typisk eksamensfelle» | ⚠️ **Typisk eksamensfelle:** |
| Handlingsorienterte huskeregler | Noen | Alle 100 |

**Leveranse:** Kun dokumentasjon. Ingen kode-, database- eller spørsmålsendringer.

---

## Før/etter-eksempler

### Eksempel 1 — Spørsmål 1 (enheter: volt)

**v2 — Hvorfor riktig svar er riktig:**
> Spenning er potensialforskjellen som driver ladning gjennom en krets, og den internasjonale SI-enheten er volt (V). På teoriprøven må kandidaten skille spenning fra strøm, motstand og effekt…

**v3 — Hvorfor riktig svar er riktig:**
> Volt (V) er SI-enheten for elektrisk spenning, og det er det første du må ha rett på eksamen — og i praksis. Spenning er den «drivkraften» som presser strøm gjennom ledere og laster. Uten riktig enhetsbegrep kan du ikke lese målinger, tolke utstyrsmerkinger eller dimensjonere en kurs riktig.

**v2 — Huskeregel:**
> Volt = spenning (U). Ampere = strøm. Ohm = motstand. Watt = effekt.

**v3 — Huskeregel:**
> Hvis du ser enheten volt (V) i en oppgave, handler det alltid om spenning (U). Ampere = strøm, ohm = motstand, watt = effekt.

**Hva endret seg:** v3 starter med *hvorfor det betyr noe*, legger inn konsekvens av feil enhetsforståelse, og gjør huskeregelen til en situasjon kandidaten kan bruke under eksamen.

---

### Eksempel 2 — Spørsmål 58 (våtrom sone 0)

**v2 — Praktisk eksempel:**
> Dusjhode og armatur i sone 0 drives via SELV-transformator 12 V. Montøren installerer aldri 230 V stikk i dusjsonen.

**v3 — Praktisk eksempel:**
> Montøren renoverer et bad. Kunden vil ha belysning inne i dusjkabinen. Montøren forklarer at 230 V er forbudt der — kun 12 V SELV-armatur er lovlig. Transformatoren plasseres utenfor sone 1. Feil installasjon med 230 V i sone 0 er et alvorlig avvik som gir ansvarsansvar og livsfare.

**v2 — Typisk eksamensfelle:**
> «Alle stikk uten krav» og «ingen regler» er farlig feil. Sone 0 har de strengeste kravene.

**v3 — ⚠️ Typisk eksamensfelle:**
> ⚠️ **Typisk eksamensfelle:** Kandidater velger «ingen regler» eller «alle stikk uten krav» fordi de tror at sone 0 er «inne» og dermed «trygt». Faktisk er sone 0 det strengeste — ikke det mest liberale. Husk: jo nærmere vann, jo strengere krav.

**Hva endret seg:** v3 bruker kundesituasjon (renovering), tydelig konsekvens (livsfare, ansvar), og forklarer *hvorfor* feil alternativ virker riktig på eksamen.

---

### Eksempel 3 — Spørsmål 77 (spenningsprøver etter avspenning)

**v2 — Huskeregel:**
> Spenningsprøver obligatorisk etter avspenning — L-N, L-PE, N-PE.

**v3 — Huskeregel:**
> Hvis du ikke bruker spenningsprøver etter avspenning, vet du ikke om anlegget er spenningsløst. Mål alltid L-N, L-PE og N-PE med to-polet instrument.

**v3 — Praktisk eksempel (utdrag):**
> Kollegaen hans som bare «sjekket bryteren» ble utsatt for strøm da en annen kurs gikk til samme boks.

**Hva endret seg:** v3 kobler FSE-krav til reell ulykkesrisiko og gjør huskeregelen til en «hvis du…»-setning kandidaten kan huske under press.

---

### Eksempel 4 — Spørsmål 96 (for liten kabel)

**v2 — Hvorfor riktig svar er riktig:**
> For liten kabel ved høy strøm gir overoppheting og brannfare — lederen tåler ikke termisk belastning.

**v3 — utvidet med:**
> Montøren ser at 1,5 mm² kabel er koblet til 20 A last. Kabelen blir varm over tid, isolasjonen kan smelte, og brannfaren er reell. Vernet utløser kanskje — men kabelen kan være skadet før vernet rekker å gripe inn.

**Hva endret seg:** v3 viser *hva som skjer i kroppen på installasjonen*, ikke bare definisjonen av overoppheting.

---

## Typer forbedringer (alle 100 spørsmål)

| # | Forbedringstype | Beskrivelse | Dekning |
|---|-----------------|-------------|---------|
| 1 | **Enklere språk** | Kortere setninger, færre passive formuleringer, «det betyr i praksis at…» | 100/100 |
| 2 | **Hvorfor bry seg** | Eksamen + arbeidsliv: «det første du må ha rett på», «klassisk eksamenstema» | 100/100 |
| 3 | **Konkrete scenarioer** | Bolig, sikringsskap, komfyrkurs, varmepumpe, jordfeil, belysning, måling, feilsøking, bad, garasje, LOTO | 100/100 |
| 4 | **Konsekvens ved feil** | Overbelastning, feil vern, livsfare, avvik, skadet måler, brann | 100/100 |
| 5 | **⚠️ Eksamensfelle** | Tydelig merking + forklaring av *hvorfor* distraktoren frister | 100/100 |
| 6 | **Handlingsorienterte huskeregler** | «Hvis du…» / «Når du…» fremfor bare formler | 100/100 |
| 7 | **Forståelse før definisjon** | Konseptseksjon starter med praktisk betydning, ikke ordbok-definisjon | 100/100 |
| 8 | **Utvidet feil-alternativ-forklaring** | Hvert feil alternativ får konsekvens, ikke bare «det er feil enhet» | 100/100 |

---

## Scenario-fordeling (praktiske eksempler)

v3 roterer bevisst gjennom elektrikerhverdagen:

| Scenario | Typiske spørsmål |
|----------|------------------|
| Boliginstallasjon / stikkontakt | 1–4, 14–15, 22 |
| Sikringsskap / fordelingstavle | 15, 81–82, 100 |
| Komfyrkurs / trefase | 2, 12, 86 |
| Varmepumpe / lastberegning | 9–12, 94–96 |
| Jordfeil / RCD | 54–57, 98 |
| Belysning / våtrom | 58–60, 13 |
| Måling (multimeter, isolasjon, loop) | 61–75, 77 |
| Feilsøking / LOTO / FSE | 26–35, 76–80 |

---

## Filstruktur

| Fil | Rolle |
|-----|-------|
| `docs/QUIZ_EXPLANATIONS_PHASE1_V3.md` | **Leveranse** — 100 oppgraderte mikroleksjoner |
| `scripts/quiz_explanations_v3_data.mjs` | Strukturert data (kilde for fremtidig seed) |
| `scripts/generate_quiz_explanations_v3.mjs` | Regenererer V3-markdown fra data |
| `docs/QUIZ_EXPLANATIONS_PHASE1_V2.md` | Uendret — Sprint D referanse |

Regenerer V3: `node scripts/generate_quiz_explanations_v3.mjs`

---

## Anbefalinger for fremtidige forklaringer

### 1. Start alltid med «hvorfor dette teller»

Ikke: «RCD er et jordfeilvern.»  
Men: «Uten RCD kan en jordfeil på vaskemaskinen stå uoppdaget — kroppen din blir da lederen feilstrømmen tar.»

### 2. Én konkret scene per mikroleksjon

Hver forklaring bør ha minst ett navngitt scenario montøren kjenner igjen: «Du står foran sikringsskapet…», «Kunden ringer om jordfeilvarsler…».

### 3. Konsekvens = læring

Etter hvert viktig poeng: hva skjer hvis kandidaten tar feil? (Brann, feilutløsning, avvik, skade, død — etter alvorlighetsgrad.)

### 4. Eksamensfelle: forklar fristelsen

⚠️-seksjonen skal ikke bare si «mange tar feil» — den skal si **hvorfor** feil alternativ virker riktig («400 V er fristende fordi det også er norsk nettspenning»).

### 5. Huskeregler skal være handlingsbare

Test: Kan kandidaten bruke regelen i en ny situasjon uten å huske bokstaven?  
«Hvis du måler mellom L og N i bolig → forvent 230 V» slår «230 V L–N» på eksamen.

### 6. Unngå «definisjonsstabling»

Maks én formel per seksjon med forklaring i vanlig språk rett etterpå.

### 7. Koble teori til neste steg

Seksjon 8 (teorikobling) bør peke til leksjon kandidaten kan lese *før* neste quiz — ikke bare dokumentnavn.

---

## Neste steg (utenfor Sprint G)

Sprint G er **dokumentasjon only**. For å vise v3 i appen kreves en egen integrasjonssprint (tilsvarende Sprint F for v2):

1. Oppdater `quiz_explanations_v2_data.mjs` → v3-data i seed-pipeline  
2. Regenerer `phase1_questions.sql` med `content_version: "3.0.0"`  
3. Kjør SQL-update mot Supabase  

Dette er bevisst utelatt i Sprint G per oppgavebeskrivelsen.

---

## Kvalitetskontroll

- ✅ 100/100 spørsmål har alle 8 seksjoner  
- ✅ Gjennomsnitt ~354 ord (over v2, over minimum 150)  
- ✅ Alle `examTrap` starter med `⚠️ **Typisk eksamensfelle:**`  
- ✅ Ingen nye spørsmål, moduler eller teori-kapitler  
- ✅ Faglig innhold uendret (samme riktige svar, samme NEK/FEL-logikk)
