# Pedagogical Improvements Report — Sprint H2 (v4)

**Versjon:** 4.0.0  
**Dato:** 2026-06-14  
**Sprint:** H2 — Oppgradering av svakeste forklaringer  
**Kilde:** [QUIZ_EXPLANATIONS_PHASE1_V3.md](./QUIZ_EXPLANATIONS_PHASE1_V3.md) → [QUIZ_EXPLANATIONS_PHASE1_V4.md](./QUIZ_EXPLANATIONS_PHASE1_V4.md)  
**Audit:** [PEDAGOGICAL_AUDIT.md](./PEDAGOGICAL_AUDIT.md)  
**Omfang:** 30 oppgraderte mikroleksjoner av 100 totalt — 0 nye spørsmål  

---

## Sammendrag

Sprint G (v3) ga høy kvalitet på alle 100 forklaringer (snitt 9.3/10). Sprint H2 retter seg mot de **30 svakeste** — identifisert av audit med score ≤9, sortert svakest først — og omskriver dem slik at kandidaten **lærer noe selv om svaret var feil**.

| Metrikk | v3 (Sprint G) | v4 (Sprint H2) |
|---------|---------------|----------------|
| Spørsmål totalt | 100 | 100 |
| Oppgradert i H2 | — | **30** |
| Uendret fra v3 | 100 | **70** |
| Gjennomsnittlig ordtelling (alle 100) | ~354 | ~371 |
| Feil-alternativ-struktur | Begrunnet | «Virker riktig fordi…, men feil fordi…» (30/30) |
| Huskeregel «Hvis du…» | De fleste | **Alle 30 oppgraderte** |

**Leveranse:** Kun dokumentasjon. Ingen kode-, database- eller spørsmålsendringer.

**Oppgraderte spørsmål:** 5, 7, 8, 13, 14, 15, 17, 20, 21, 22, 24, 29, 31, 32, 33, 35, 38, 39, 41, 42, 45, 47, 49, 82, 83, 89, 91, 98, 99

---

## Metode

1. **Audit (Sprint H1):** `scripts/audit_pedagogical_v3.mjs` scoret alle 100 v3-forklaringer mot fem kriterier (konsept, praksis, eksamensfelle, huskeregel, feil alternativer).
2. **Utvalg:** De 30 lavest scorede spørsmålene (score ≤9), med prioritet til score 7 (spørsmål 17 og 30).
3. **Omskriving:** Hver av de 30 fikk:
   - Enklere språk
   - «Virker riktig fordi…, men feil fordi…» på alle tre distraktorer
   - Realistisk elektriker-scenario
   - Tydelig ⚠️ eksamensfelle som navngir fristelsen
   - Huskeregel som starter med «Hvis du…»
4. **Generering:** `scripts/merge_v4_batches.mjs` + `scripts/generate_quiz_explanations_v4.mjs`

---

## Før/etter-eksempler

### Eksempel 1 — Spørsmål 17 (enlinjeskjema) — audit-score 7/10

**v3 — Feil alternativ B:**
> Fysisk plassering av utstyr i rommet vises i installasjonstegning eller plantegning — ikke i enlinjeskjema. Enlinjeskjema viser elektrisk, ikke geometrisk, oppbygning.

**v4 — Feil alternativ B:**
> Fysisk plassering virker riktig fordi en tegning gjerne viser noe du kan se i rommet, men er feil fordi fysisk plassering hører til plantegning eller installasjonstegning — ikke enlinjeskjema. Enlinjeskjema er elektrisk logikk, ikke geometri.

**v3 — Huskeregel:**
> Enlinjeskjema = hvem er koblet til hvem, elektrisk. Vil du vite fysisk plassering, trenger du en plantegning.

**v4 — Huskeregel:**
> Hvis du åpner sikringsskapet og vil forstå hva slags anlegg du har, er enlinjeskjemaet svaret. Det viser elektrisk logikk og kursoversikt — ikke fysisk plassering i rommet.

**v3 — Praktisk eksempel (utdrag):**
> Han bruker skjemaet for å slå av riktig kurs — uten å slå av noe som ikke skal av.

**v4 — Praktisk eksempel (utdrag):**
> Uten enlinjeskjemaet hadde han måttet gjette seg frem og risikert å slå av feil kurs — kanskje kjøleskapets kurs som ikke tåler strømbrudd.

**Hva endret seg:** v4 forklarer *hvorfor* kandidaten velger feil (tegning = plassering), legger inn konkret konsekvens (feil kurs av), og gjør huskeregelen situasjonsbasert.

---

### Eksempel 2 — Spørsmål 30 (FEL vs. internkontroll) — audit-score 7/10

**v3 — Feil alternativ B:**
> Pris er ikke relatert til forholdet mellom FEL og internkontroll. FEL handler om tekniske og sikkerhetsmessige krav — internkontroll om implementering.

**v4 — Feil alternativ B:**
> Pris virker kanskje relevant fordi alt arbeid koster penger, men er feil fordi internkontroll handler om HMS-systemer og prosedyrer — ikke om økonomi eller prissetting av oppdrag. Pris hører til tilbud og faktura.

**v3 — Praktisk eksempel:**
> FEL krever verifikasjon av spenningsløs tilstand. Bedriftens internkontroll har et LOTO-skjema…

**v4 — Praktisk eksempel:**
> Elektromontørfirmaet Andersen & Sønner AS har internkontrolldokumentasjon med: LOTO-sjekkliste, kompetanseoversikt for alle montørene, og skjema for risikovurdering ved hvert oppdrag. Når DSB-tilsyn kontrollerer bedriften og spør «Hvordan oppfyller dere FEL § 8 om verifikasjon?», fremvises internkontrollsystemet som svar.

**v3 — ⚠️ Eksamensfelle:**
> «Ingenting» velges fordi internkontroll kan virke abstrakt og diffust. Men internkontroll er et konkret og viktig dokument…

**v4 — ⚠️ Eksamensfelle:**
> Mange velger «Ingenting» fordi internkontroll kan virke abstrakt og usynlig i hverdagen. Virker riktig fordi man ikke alltid ser et tydelig «system», men er feil fordi internkontroll er et konkret og lovpålagt dokument med bedriftens egne prosedyrer for å etterleve FEL.

**Hva endret seg:** v4 navngir firma og tilsynssituasjon, forklarer fristelsen bak «Ingenting», og kobler abstrakt begrep til noe montøren faktisk kan fremvise.

---

### Eksempel 3 — Spørsmål 7 (Ohms lov — motstand ned, strøm opp)

**v3 — Feil alternativ B:**
> Strømmen reduseres bare hvis motstanden øker eller spenningen synker. Senker du motstanden med uendret spenning, øker strømmen — ikke motsatt.

**v4 — Feil alternativ B:**
> «Strømmen reduseres» virker riktig fordi motstand høres ut som noe som bremser strøm — men i I = U/R er motstanden i nevneren. Senker du R, øker I, ikke motsatt.

**v3 — ⚠️ Eksamensfelle:**
> Mange svarer at strømmen reduseres når motstanden synker, fordi de tenker at motstand «begrenser» noe.

**v4 — ⚠️ Eksamensfelle:**
> Mange svarer «strømmen reduseres» når motstanden synker, fordi de tenker at motstand «bremser» strøm. Men i I = U/R er motstanden i nevneren — lavere R gir høyere I. Det er det motsatte av intuitiv tenkning.

**v3 — Huskeregel:**
> Hvis spenningen er fast og motstanden går ned, går strømmen opp. I = U/R — lavere nevner betyr alltid høyere resultat.

**v4 — Huskeregel:**
> Hvis du ser at motstanden går ned mens spenningen er fast: strømmen går opp. I = U/R — lavere nevner betyr alltid høyere resultat. Kortslutning er det ekstreme eksempelet.

**Hva endret seg:** v4 anerkjenner den intuitive feilen («motstand bremser») før den korrigerer — kandidaten forstår *sin egen feilslutning*, ikke bare riktig svar.

---

### Eksempel 4 — Spørsmål 22 (risiko = sannsynlighet × konsekvens)

**v3 — Feil alternativ B:**
> Spenning og strøm er fysiske størrelser i kretsen — de inngår i risikovurderingen som farekilder, men de er ikke selve definisjonen av risiko i HMS-sammenheng.

**v4 — Feil alternativ B:**
> «Spenning og strøm» virker riktig fordi det er elektriske størrelser som er sentrale i elektrofaget og høres faglig relevante ut — men spørsmålet handler om HMS-modellen for risiko, ikke om fysikkformlene. Spenning og strøm er farens årsak, ikke definisjonen av risikonivå.

**v3 — Huskeregel:**
> Risiko = sannsynlighet × konsekvens. Høy konsekvens krever tiltak selv ved lav sannsynlighet. Husk dette prinsippet — det er grunnlaget for all HMS i elektrofaget.

**v4 — Huskeregel:**
> Hvis du skal gjøre en risikovurdering: husk at risiko = sannsynlighet × konsekvens — og at høy konsekvens (som elektrisk sjokk) alltid krever tiltak selv om sannsynligheten er lav.

**Hva endret seg:** v4 skiller tydelig mellom *farekilde* (spenning/strøm) og *risikomodell* (sannsynlighet × konsekvens), og gjør huskeregelen handlingsbar for arbeidssituasjonen.

---

### Eksempel 5 — Spørsmål 83 (overspenningsvern / OV)

**v3 — Feil alternativ B:**
> «Overlast langsomt» håndteres av automaten (MCB). OV reagerer på raske spenningstopper — ikke på vedvarende strøm over tid.

**v4 — Feil alternativ B:**
> «Overlast langsomt» virker riktig fordi overlast er et vanlig sikkerhetsproblem, men er feil fordi langsom overlast håndteres av automaten (MCB). OV reagerer på raske spenningstopper i mikrosekunder — ikke på vedvarende strøm over tid.

**v3 — Huskeregel:**
> *(manglet «Hvis du…»-format — audit-score 8/10)*

**v4 — Huskeregel:**
> Hvis du ser kortvarige spenningstopper fra lyn eller bryteroperasjoner: det er OV som absorberer dem og beskytter elektronikken. Installer OV ved inntaket i tavlen.

**v4 — Praktisk eksempel (utdrag):**
> Lynet slår ned 300 meter fra boligen. OV montert ved inntaket leder pulsen til jord — varmepumpen og PCen overlever. Uten OV hadde styrkortet i varmepumpen brent ut på millisekunder.

**Hva endret seg:** v4 skiller OV fra MCB og RCD med «virker riktig fordi…»-struktur, og kobler OV til et konkret lyn-scenario montøren kjenner igjen.

---

### Eksempel 6 — Spørsmål 98 (selektivitet RCD 30 mA / 300 mA)

**v3 — Feil alternativ C:**
> RCD-ene skal løse ut ved jordfeil — det er hele poenget. Spørsmålet handler om rekkefølge og hierarki, ikke om å unngå utløsning.

**v4 — Feil alternativ C:**
> «Ingen av vernene skal løse ut» virker trygt, men det er feil — ved jordfeil skal riktig vern løse ut. Det er hele poenget med jordfeilvern. Spørsmålet handler om hvilken av de to som reagerer.

**v3 — Huskeregel:**
> 30 mA gruppe-RCD løser ut lokalt ved kursfeil. 300 mA hoved-RCD er backup for feil i fellesanlegget. De arbeider hierarkisk — ikke begge på én gang.

**v4 — Huskeregel:**
> Hvis du har jordfeil på én kurs: 30 mA gruppe-RCD løser ut lokalt og 300 mA hoved-RCD sitter stille. Vernet nærmest feilen reagerer alltid først.

**Hva endret seg:** v4 adresserer den farlige distraktoren «ingen skal løse ut» direkte, og gjør hierarkiregelen situasjonsbasert (jordfeil på én kurs).

---

### Eksempel 7 — Spørsmål 99 (vernvalg)

**v3 — ⚠️ Eksamensfelle:**
> «Lavere energiforbruk» og «automatisk bedre selektivitet» er feil — vernvalg påvirker ikke energiforbruk…

**v4 — ⚠️ Eksamensfelle:**
> Mange velger «lavere energiforbruk» fordi vernet «styrer» noe i kretsen — men vernet kontrollerer bare utkobling, ikke selve forbruket. Feil vernvalg fører til brann, utilsiktede utkobler eller manglende beskyttelse — aldri til lavere strømregning.

**v3 — Feil alternativ B:**
> Feil vernvalg gir ikke lavere energiforbruk. Vernet kontrollerer sikring — ikke forbruk.

**v4 — Feil alternativ B:**
> «Lavere energiforbruk» virker riktig fordi et for lite vern kobler ut og begrenser bruken — men vernet kontrollerer ikke forbruket, bare sikkerheten. Energiforbruk styres av utstyret selv, ikke vernets karakteristikk.

**v3 — Huskeregel:**
> Velg alltid vern med riktig karakteristikk (B/C/D), koordinert In mot kabelens Iz og belastningens Ib, og med RCD der det kreves.

**v4 — Huskeregel:**
> Hvis du skal velge vern: sjekk tre ting — riktig karakteristikk (B/C/D etter lasttype), In koordinert med kabelens Iz og belastningens Ib, og RCD der det kreves.

**Hva endret seg:** v4 forklarer *hvorfor* «lavere energiforbruk» frister (vern «styrer» noe), og konverterer sjekklisten til en «Hvis du skal velge vern…»-handling.

---

## Typer forbedringer (de 30 oppgraderte)

| # | Forbedringstype | Beskrivelse | Dekning |
|---|-----------------|-------------|---------|
| 1 | **«Virker riktig fordi…, men feil fordi…»** | Alle tre distraktorer får anerkjent fristelse før korreksjon | 30/30 |
| 2 | **Enklere språk** | Kortere setninger, færre fagord uten forklaring, «Dette betyr i praksis at…» | 30/30 |
| 3 | **Navngitte scenarioer** | Sikringsskap, DSB-tilsyn, lyn, vaskemaskin-jordfeil, varmepumpe-inrush | 30/30 |
| 4 | **Eksamensfelle med fristelse** | ⚠️ navngir distraktoren og forklarer hvorfor den virker riktig | 30/30 |
| 5 | **«Hvis du…»-huskeregel** | Handlingsbar regel kandidaten kan bruke i ny situasjon | 30/30 |
| 6 | **Konsekvens ved feil forståelse** | Hva skjer i praksis hvis kandidaten tar feil (brann, livsfare, avvik) | 30/30 |

---

## Audit-score før og etter (prioriterte spørsmål)

| Spørsmål | v3 audit-score | H2-fokus |
|----------|:--------------:|----------|
| 17 | 7 | Konsept, huskeregel, feil alternativer |
| 30 | 7 | Konsept, praksis, feil alternativer |
| 20 | 8 | Konsept, feil alternativer |
| 32 | 8 | Feil alternativer |
| 45 | 8 | Feil alternativer |
| 47 | 8 | Feil alternativer |
| 49 | 8 | Feil alternativer |
| 82 | 8 | Huskeregel |
| 83 | 8 | Praksis, feil alternativer |
| 89 | 8 | Praksis, huskeregel |
| 91–99, 5–15, 21–42 | 9 | Finjustering av distraktorer og huskeregler |

*(Forventet re-audit-score ≥9/10 for alle 30 etter H2 — manuell verifikasjon anbefales for #17 og #30.)*

---

## Filstruktur

| Fil | Rolle |
|-----|-------|
| `docs/QUIZ_EXPLANATIONS_PHASE1_V4.md` | **Leveranse** — 100 mikroleksjoner (30 oppgradert, 70 uendret) |
| `docs/PEDAGOGICAL_IMPROVEMENTS_V4.md` | Denne rapporten — før/etter og metode |
| `scripts/quiz_explanations_v4_data.mjs` | Strukturert data (v3 base + 30 H2-oppgraderinger) |
| `scripts/generate_quiz_explanations_v4.mjs` | Regenererer V4-markdown fra data |
| `docs/PEDAGOGICAL_AUDIT.md` | Audit-grunnlag (Sprint H1) |
| `docs/QUIZ_EXPLANATIONS_PHASE1_V3.md` | Uendret referanse for de 70 |

Regenerer V4: `node scripts/generate_quiz_explanations_v4.mjs`

---

## Anbefalinger videre

1. **Re-audit etter H2:** Kjør `node scripts/audit_pedagogical_v3.mjs` mot v4-data for å bekrefte score ≥9 på alle 30.
2. **Seed-integrasjon (Sprint H3?):** Når klar — oppdater `micro_lesson_builder.mjs` til `quiz_explanations_v4_data.mjs` og `content_version: 4.0.0`.
3. **Behold «virker riktig fordi…»-mønsteret** som standard for fremtidige distraktor-forklaringer — det er den største læringseffekten i H2.
