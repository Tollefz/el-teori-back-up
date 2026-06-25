# El-Teori — Quiz-forklaringer Kretsskjemaer og dokumentasjon v1

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Kretsskjemaer Micro Lessons  
**Kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md) (40 spørsmål)  
**Teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) v1.0.1  
**Review:** [QUIZ_REVIEW_KRETSSKJEMA.md](./QUIZ_REVIEW_KRETSSKJEMA.md)

---

## Mikroleksjonsformat (9 seksjoner)

| # | Seksjon |
|---|---------|
| 1 | Riktig svar (alternativtekst) |
| 2 | Hvorfor riktig svar er riktig |
| 3 | Hva konseptet betyr |
| 4 | Praktisk eksempel fra elektrikerfaget |
| 5 | ⚠️ Typisk eksamensfelle |
| 6 | Hvorfor de andre svarene er feil |
| 7 | Huskeregel |
| 8 | Hvordan tenke på teoriprøven |
| 9 | Kobling til teori-leksjon |

---
### Spørsmål K01

**Spørsmål:** Eier melder **ingen strøm på kjøkkenstikk**. Montøren åpner tavle — **tre gruppevern står ut**. Han slår opp **enlinjeskjema**: «Kjøkken stikk» = **K4 / B20** under **RCD 1**; «Kjøkken belysning» = **K5 / B16** under **RCD 2**. Hva er riktig **første faglige handling** med skjemaet?

**Alternativer:**
- Slå av **K5 / B16** — det er også kjøkken
- **Identifiser og bekreft K4 / B20** — vernet som hører til stikk-kursen, ikke nabo-kursen
- Bytt **RCD 1** — flere vern står ut
- Bruk **plantegning** for å finne hvor stikket sitter

#### 1. Riktig svar

**Identifiser og bekreft K4 / B20** — vernet som hører til stikk-kursen, ikke nabo-kursen

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjemaet gir **kursidentitet**: K4/B20 er stikk-kursen, K5/B16 er belysning — begge kan hete «kjøkken» men er **separate logiske kurser** under ulike RCD-grupper. Vern som allerede står ut er avspente; montørens første oppgave er å **bekrefte at han jobber mot riktig kurs**, ikke å slå av nabo-kurs eller bytte felles RCD. Skjemaet svarer på **hvilken kurs**, ikke **hvor i rommet** stikket sitter.

#### 3. Hva konseptet betyr

**Kursidentitet** er koblingen mellom romnavn, kursnummer, vern og RCD-hierarki. I bolig og næring splittes ofte **belysning og stikk** i samme rom på ulike kurser. Enlinjeskjema viser denne logikken grafisk — montøren leser hierarki og navn før han handler fysisk i tavle.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren åpner tavlemappen, finner «Kjøkken stikk» = K4/B20 under RCD 1. Han peker ut fysisk B20, sammenligner med merking, og bekrefter at dette vernet står ut — dermed vet han at **hele K4** er berørt. Hadde han slått av K5/B16, ville belysningen blitt avspente uten å hjelpe stikk-feilsøkingen, og han risikerer å jobbe på feil kurs senere.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Slå av K5 — det er også kjøkken» appellerer til romnavn i stedet for **kursnavn på skjema**. Belysning og stikk er ofte **adskilte kurser** selv i samme rom — les kursidentitet, ikke bare rom.

#### 6. Hvorfor de andre svarene er feil

- **Slå av K5 / B16 — det er også kjøkken** — K5 er **belysningskursen**, ikke stikk-kursen. Romnavn «kjøkken» deles av to kurser; feil vern gir feil avspenning og forvirrer feilsøking.
- **Bytt RCD 1 — flere vern står ut** — At flere vern står ut betyr ikke at RCD er defekt. Gruppevern kan stå ut individuelt; RCD-bytte uten å identifisere kurs er symptombehandling.
- **Bruk plantegning for å finne hvor stikket sitter** — Plantegning viser **plassering i bygg**, ikke **hvilken kurs/vern** som beskytter stikket. Den hjelper ikke som første skjemahandling her.

#### 7. Huskeregel

Enlinje først: finn **kursnavn → kursnr. → vern** — ikke bare romnavn.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med flere kurser i samme rom og vern som står ut — oppgaven tester **kursidentitet**, ikke fysisk lokalisering.
- **Ord som avslører riktig svar:** «K4/B20», «stikk-kursen», «ikke nabo-kursen», «identifiser og bekreft» peker mot riktig vern.
- **Distraktorer som ofte lurer:** Romnavn («også kjøkken»), RCD-bytte ved flere utløste vern, plantegning som «tegning = skjema».
- **Slik eliminerer du feil svar:** Steg 1: Skille stikk (K4) fra belysning (K5). Steg 2: Strikk plantegning (hvor ≠ hvilken kurs). Steg 3: Strikk RCD-bytte uten diagnose. Steg 4: Velg identifiser riktig vern.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/enlinjeskjema` — Enlinjeskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K02

**Spørsmål:** Montøren skal planlegge **utvidelse av gruppefordeling** og må vite **hvilke kurser som finnes**, **vern-hierarki** og **hovedstrømvei** fra inntak. Eier har **plantegning**, **kursfortegnelse** og **enlinjeskjema**. Hvilket dokument er **primært** for elektrisk kursoversikt?

**Alternativer:**
- **Enlinjeskjema**
- Plantegning
- Prisoverslag fra entreprenør
- Intern HMS-sjekkliste

#### 1. Riktig svar

**Enlinjeskjema**

#### 2. Hvorfor riktig svar er riktig

Oppgaven spør om **elektrisk kursoversikt**: hvilke kurser som finnes, vern-hierarki og hovedstrømvei fra inntak. Enlinjeskjema er nettopp **oversiktstegningen** for hovedstrøm — den viser grafisk hvordan inntak, hovedvern, RCD og gruppevern kobler til hver enkelt kurs. Plantegning og kursfortegnelse er nyttige, men plantegning viser **hvor** i bygget, og kursfortegnelse er **tabelloppslag** som supplerer — ikke primær grafisk oversikt over elektrisk logikk.

#### 3. Hva konseptet betyr

**Dokumentvalg** handler om å matche spørsmålstype med riktig tegning. Enlinjeskjema er montørens **kart over anleggets elektriske struktur** — én linje per kurs med symboler for vern og last. Ved planlegging av tavleutvidelse trenger du denne oversikten først for å vite hva som allerede finnes og hvor nye kurser kan kobles inn i hierarkiet.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal legge til ny kurs til garasje. Han åpner enlinjeskjema og ser: inntak → hoved-RCD → fire gruppevern → eksisterende kurser. Han identifiserer ledig plass under RCD 2 og ser at garasje ikke finnes. Kursfortegnelse bekrefter kursnumre, men **planleggingsgrunnlaget** var enlinjen som viste hierarkiet. Plantegning viste garasjens plassering i bygget — ikke hvordan den skal kobles elektrisk.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Kandidater velger **plantegning** fordi «det er en tegning» og oppgaven nevner flere dokumenter. Plantegning svarer på **hvor** — enlinjeskjema svarer på **hva er koblet til hva** elektrisk.

#### 6. Hvorfor de andre svarene er feil

- **Plantegning** — Viser **fysisk plassering** av stikk, lamper og rom i bygget — ikke vern-hierarki eller hovedstrømvei fra inntak.
- **Prisoverslag fra entreprenør** — Økonomisk dokument uten teknisk elektrisk innhold — irrelevant for kursoversikt og planlegging av tavle.
- **Intern HMS-sjekkliste** — Bedriftsinternt sikkerhetsdokument — erstatter ikke installasjonstegning og gir ingen elektrisk kursoversikt.

#### 7. Huskeregel

Kursoversikt og vern-hierarki → **enlinjeskjema**. Plantegning = hvor · enlinje = hva.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Spørsmål om **hvilke kurser**, **vern-hierarki** eller **hovedstrømvei** — alltid tenk enlinjeskjema.
- **Ord som avslører riktig svar:** «elektrisk kursoversikt», «vern-hierarki», «hovedstrømvei fra inntak», «planlegge gruppefordeling».
- **Distraktorer som ofte lurer:** Plantegning (tegning ≠ kretsskjema), pris og HMS (ikke teknisk innhold).
- **Slik eliminerer du feil svar:** Steg 1: Elektrisk logikk eller fysisk plassering? Steg 2: Elektrisk → enlinje. Steg 3: Strikk pris og HMS. Steg 4: Strikk plantegning ved kursoversikt.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/enlinjeskjema` — Enlinjeskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L1  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K03

**Spørsmål:** Lærlingen sammenligner tavle og enlinjeskjema: **B16 for «Bad»** står **fysisk til høyre** for **B20 for «Kjøkken»**, men på tegningen er rekkefølgen **omvendt**. Elektrisk hierarki stemmer ellers. Hva er riktig?

**Alternativer:**
- Tavlen er feil — rekkefølge skal alltid følge tegningen venstre–høyre
- Enlinjeskjema er ugyldig når rekkefølge avviker
- **Elektrisk logikk og kursidentitet** på tegning er det viktige — fysisk rekkefølge på skinne **matcher ikke alltid** papiret
- Montøren må tegne nytt skjema før service

#### 1. Riktig svar

**Elektrisk logikk og kursidentitet** på tegning er det viktige — fysisk rekkefølge på skinne **matcher ikke alltid** papiret

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjema viser **elektrisk hierarki og kobling** — hvilke kurser som tilhører hvilket vern og RCD — ikke nødvendigvis **fysisk plassering** på DIN-skinne. At B16 og B20 står i omvendt rekkefølge fysisk, mens kursnavn, vern og hierarki stemmer, er **vanlig i felt**. Det viktige er at montøren kan identifisere riktig kurs via merking og dokumentasjon — ikke at venstre–høyre på papir speiler tavlen.

#### 3. Hva konseptet betyr

**Enlinje vs. virkelig tavle** er et grunnleggende skille i Phase 2. Tegningen er et **abstrakt kart** over elektrisk logikk; tavlen er **fysisk utførelse** som kan avvike i rekkefølge, men skal stemme i **kursidentitet** (navn, nummer, vern, RCD-gruppe). Ved tvil bruker montøren merking, kursfortegnelse og måling — ikke antatt venstre–høyre-korrespondanse.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen peker på B20 og sier «dette er kjøkken fordi det står til venstre på tegningen». Montøren viser at merking sier «K4 Kjøkken / B20» og kursfortegnelsen bekrefter — uansett fysisk plassering på skinne. Service fortsetter med riktig kurs identifisert. Hadde lærlingen insistert på tegningsrekkefølge, hadde han risikert å slå av feil vern.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Tavlen er feil — rekkefølge skal alltid følge tegningen» appellerer til rigid tolkning. Eksamen tester forståelse av at **elektrisk logikk** trumfer **fysisk rekkefølge** når hierarki ellers stemmer.

#### 6. Hvorfor de andre svarene er feil

- **Tavlen er feil — rekkefølge skal alltid følge tegningen venstre–høyre** — Fysisk rekkefølge på skinne **matcher ikke alltid** papiret — dette alene gjør ikke tavlen «feil» når kursidentitet stemmer.
- **Enlinjeskjema er ugyldig når rekkefølge avviker** — Skjemaet er fortsatt gyldig dokumentasjon — avvik i fysisk rekkefølge er normalt og krever ikke ugyldiggjøring.
- **Montøren må tegne nytt skjema før service** — Nytt skjema er unødvendig når hierarki og kursidentitet stemmer — merking og bekreftelse er tilstrekkelig for service.

#### 7. Huskeregel

Enlinje = **elektrisk logikk**, ikke fysisk skinnerekkefølge. Kursidentitet før venstre–høyre.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario der fysisk tavle og tegning **avviker i rekkefølge** men hierarki stemmer — riktig svar aksepterer dette.
- **Ord som avslører riktig svar:** «elektrisk logikk», «kursidentitet», «matcher ikke alltid papiret».
- **Distraktorer som ofte lurer:** «Tavlen er feil», «skjema ugyldig», «må tegne nytt» — for rigid reaksjon på harmløst avvik.
- **Slik eliminerer du feil svar:** Steg 1: Stemmer kursnavn/vern/RCD? Ja. Steg 2: Kun rekkefølge avviker? Normalt. Steg 3: Velg logikk over plassering.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/enlinjeskjema` — Enlinjeskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K04

**Spørsmål:** Montøren skal finne **hvilken klemme N og PE** skal på for **nytt stikk** — detaljert kobling mellom komponenter. Hvilket dokument slår han opp?

**Alternativer:**
- Enlinjeskjema alene
- Kursfortegnelse alene
- Samsvarserklæring
- **Koblingsskjema**

#### 1. Riktig svar

**Koblingsskjema**

#### 2. Hvorfor riktig svar er riktig

Spørsmålet handler om **klemmedetalj** — hvilken klemme N og PE skal på for et nytt stikk. Enlinjeskjema viser **oversikt per kurs** (vern, kabel, lasttype), men sjelden klemme-for-klemme. Koblingsskjema er tegningstypen for **detaljert kobling** mellom komponenter — der montøren finner N-klemme, PE-klemme og faseklemme på stikkontakten.

#### 3. Hva konseptet betyr

Phase 2 skiller **oversikt** fra **detalj**. Enlinjeskjema = «hvilken kurs og vern». Koblingsskjema = «hvordan kobles komponentene». Kursfortegnelse = tabelloppslag. Samsvarserklæring = FEL-erklæring uten teknisk koblingsplan. Montøren må velge dokument etter **detaljnivå** spørsmålet krever.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har funnet riktig kurs på enlinje (K7 Stue stikk / B16). Nå skal han montere stikk i veggboks. Han slår opp koblingsskjema: L til L-klemme, N til N-klemme, PE til PE-symbol på stikk — ikke blandet. Enlinje ga ham kursen; koblingsskjema gir **monteringsdetaljen**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge **enlinjeskjema alene** fordi det er «hovedskjemaet». Enlinje viser oversikt — **klemme-spørsmål** krever koblingsskjema.

#### 6. Hvorfor de andre svarene er feil

- **Enlinjeskjema alene** — Viser kursoversikt og vern — **ikke** detaljert klemmeinformasjon for N og PE på enkelt stikk.
- **Kursfortegnelse alene** — Tabell med kursnr., vern, kabel og rom — ingen klemmedetalj for montering.
- **Samsvarserklæring** — Juridisk erklæring om at anlegg oppfyller FEL — **ingen teknisk koblingsplan** for stikk-klemmer.

#### 7. Huskeregel

Klemme og koblingsdetalj → **koblingsskjema**. Kursoversikt → enlinje.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Hvilken klemme», «N og PE», «detaljert kobling» → koblingsskjema.
- **Ord som avslører riktig svar:** «klemme», «N og PE», «kobling mellom komponenter», «nytt stikk».
- **Distraktorer som ofte lurer:** Enlinjeskjema (oversikt ≠ detalj), kursfortegnelse (tabell), samsvarserklæring (FEL ≠ tegning).
- **Slik eliminerer du feil svar:** Steg 1: Oversikt eller klemme? Klemme. Steg 2: Strikk enlinje og kursfortegnelse. Steg 3: Velg koblingsskjema.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/enlinjeskjema` — Enlinjeskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L1  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K05

**Spørsmål:** Enlinjeskjema viser: **RCD 1 (30 mA)** beskytter **K3 Bad / B16** og **K4 Vaskerom / B16**. **RCD 2** dekker kjøkken og stue. **RCD 1 står ut**. Hva kan montøren **konkludere fra skjemaet**?

**Alternativer:**
- Kun **Bad** er berørt — vaskerom har eget RCD
- **Bad og vaskerom** tilhører samme RCD-gruppe og er **spenningsløse** — kjøkken/stue kan fortsatt ha strøm
- Alle kurser i huset er ute
- **B16 på Bad** har løst ut — RCD er uendret

#### 1. Riktig svar

**Bad og vaskerom** tilhører samme RCD-gruppe og er **spenningsløse** — kjøkken/stue kan fortsatt ha strøm

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjema viser at **RCD 1** beskytter **både** K3 Bad og K4 Vaskerom. Når RCD 1 står ut, er **alle kurser under den RCD-en** deaktiverte — begge soner er spenningsløse. RCD 2 dekker kjøkken og stue separat og er **ikke** berørt. Montøren kan konkludere **omfang** av feilen fra hierarkiet uten å anta at hele huset er ute.

#### 3. Hva konseptet betyr

**RCD-hierarki** definerer hvilke kurser som deles. En RCD utløst betyr at **spenning er frakoblet** for alle kurser den beskytter — uavhengig av om individuelle MCB står **inne** (håndtak på). MCB «inne» betyr ikke at kursen har spenning når overordnet RCD står ut. Les **hierarki**, ikke bare enkeltvern.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier sier «bad og vaskerom er mørke, men kjøkken virker». Montøren leser enlinje: RCD 1 = Bad + Vaskerom, RCD 2 = Kjøkken + Stue. RCD 1 står ut — begge våtrom er spenningsløse, kjøkken OK. Han feilsøker innen RCD 1-gruppen — frakobler vaskemaskin, sjekker isolasjon — uten å røre kjøkken-kurser under RCD 2.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun Bad er berørt» — kandidater ser **ett romnavn** og glemmer at **vaskerom deler samme RCD**. «Alle kurser ute» overgenererer fra én RCD utløst.

#### 6. Hvorfor de andre svarene er feil

- **Kun Bad er berørt — vaskerom har eget RCD** — Skjemaet viser **begge** under RCD 1 — vaskerom har **ikke** eget RCD i dette hierarkiet.
- **Alle kurser i huset er ute** — Kun RCD 1 er utløst — RCD 2 (kjøkken/stue) er **uendret** og kan fortsatt ha strøm.
- **B16 på Bad har løst ut — RCD er uendret** — RCD 1 **står ut** — det er RCD-nivået som er utløst/deaktiverende, ikke bare ett gruppevern isolert uten RCD-påvirkning.

#### 7. Huskeregel

RCD ut → **alle kurser under den RCD** er spenningsløse. Les hierarki, ikke bare ett rom.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** RCD ut + flere kurser under samme RCD + andre soner OK.
- **Ord som avslører riktig svar:** «samme RCD-gruppe», «spenningsløse», «kjøkken/stue kan fortsatt ha strøm».
- **Distraktorer som ofte lurer:** Kun ett rom berørt, hele huset ute, MCB alene uten RCD-kontekst.
- **Slik eliminerer du feil svar:** Steg 1: Hva dekker RCD 1? Bad + vaskerom. Steg 2: RCD 2 separat? Ja. Steg 3: Velg delvis omfang.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/enlinjeskjema` — Enlinjeskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K06

**Spørsmål:** Service på **garasjekurs**: merking på vern er **falmet og uleselig**. Eier vet bare «det er garasjen». Montøren har **kursfortegnelse** og **enlinjeskjema** i tavlemappen. Hva er riktig rekkefølge?

**Alternativer:**
- **Slå opp kursnavn «Garasje»** i kursfortegnelse/enlinje → identifiser **kursnr. og vern** → bekreft mot merking/tavle før avspenning
- Slå av **nederste vern** i tavlen — garasje er ofte sist
- Måle alle kurser med multimeter uten skjema
- Be eier tegne **ny plantegning** først

#### 1. Riktig svar

**Slå opp kursnavn «Garasje»** i kursfortegnelse/enlinje → identifiser **kursnr. og vern** → bekreft mot merking/tavle før avspenning

#### 2. Hvorfor riktig svar er riktig

Uleselig merking krever **dokumentbasert kursidentifikasjon** før avspenning. Montøren slår opp «Garasje» i kursfortegnelse og enlinjeskjema, finner kursnummer og vern (f.eks. K8 / B16), og **bekrefter fysisk** i tavle før han slår av. Dette er riktig FSE-tilnærming: finn riktig kurs via dokumentasjon — ikke gjett basert på plassering eller tilfeldig måling uten plan.

#### 3. Hva konseptet betyr

**Kursidentifikasjon** kobler romnavn → kursnr. → vern via dokumentasjon. Kursfortegnelse gir rask tabelloppslag; enlinjeskjema bekrefter hierarki. Merking i tavle **skal** matche papir — falmet merking er et dokumentasjons-/merkingsproblem som løses **etter** riktig kurs er funnet via skjema, ikke ved gjetting.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren åpner tavlemappen, finner i kursfortegnelse: K8 Garasje / B16. Enlinje bekrefter K8 under RCD 2. Han teller vern fra venstre, finner B16 med falmet merking, bekrefter med eier at ledningen går mot garasje, slår av og spenningsprøver. Etter jobb anbefaler han **oppdatert merking** — «K8 Garasje / B16».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Slå av nederste vern — garasje er ofte sist» — **fysisk plassering** er upålitelig. Garasje kan være hvor som helst i tavlen.

#### 6. Hvorfor de andre svarene er feil

- **Slå av nederste vern i tavlen — garasje er ofte sist** — **Gjetting** basert på antatt plassering — farlig og faglig feil når dokumentasjon finnes.
- **Måle alle kurser med multimeter uten skjema** — Måling uten plan er tidkrevende og ustrukturert — skjema finnes og skal brukes **først** for å identifisere riktig kurs.
- **Be eier tegne ny plantegning først** — Plantegning viser **hvor garasjen sitter** — ikke **hvilken kurs/vern** — og er irrelevant som første steg når kursfortegnelse finnes.

#### 7. Huskeregel

Uleselig merking → **kursfortegnelse + enlinje** → bekreft i tavle → deretter avspenn.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Falmet merking + dokumentasjon tilgjengelig → skjemaførst identifikasjon.
- **Ord som avslører riktig svar:** «slå opp kursnavn», «identifiser kursnr. og vern», «bekreft mot merking/tavle».
- **Distraktorer som ofte lurer:** Nederste vern, måling uten plan, plantegning.
- **Slik eliminerer du feil svar:** Steg 1: Dokumentasjon finnes? Bruk den. Steg 2: Strikk gjetting og vilkårlig måling. Steg 4: Velg oppslag → identifiser → bekreft.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/enlinjeskjema` — Enlinjeskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L1  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K07

**Spørsmål:** Hvilken påstand om **enlinjeskjema og kursfortegnelse** er riktig?

**Alternativer:**
- Enlinjeskjema **erstatter** kursfortegnelse fullt ut
- Kursfortegnelse **erstatter** behovet for enlinjeskjema
- De **supplerer** hverandre — grafisk oversikt og tabelloppslag
- Bare **samsvarserklæring** trengs ved overlevering

#### 1. Riktig svar

De **supplerer** hverandre — grafisk oversikt og tabelloppslag

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjema og kursfortegnelse har **ulike roller** som **komplementerer** hverandre. Enlinje gir **grafisk oversikt** over vern-hierarki og hovedstrømvei. Kursfortegnelse gir **tabelloppslag** med kursnr., navn, vern, kabel og rom — rask referanse i felt. Ingen av dem **erstatter** den andre fullt ut; begge hører i en komplett dokumentasjonspakke sammen med samsvarserklæring.

#### 3. Hva konseptet betyr

**Dokumentasjonspakke** består av flere tegningstyper med ulike formål. Enlinje svarer på «hvordan henger vern og kurser sammen grafisk?». Kursfortegnelse svarer på «hva er K3 — vern, kabel, rom?» i tabellform. Samsvarserklæring er **FEL-dokument** — eget formål, ikke erstatning for teknisk tegning.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren feilsøker stue-stikk. Kursfortegnelse sier raskt: K5 Stue stikk / B20 / 3G2,5. Enlinje viser at K5 er under RCD 2 sammen med stue-belysning — viktig ved RCD-problemer. Begge dokumenter ga **ulik nyttig informasjon**; ingen alene ga fullt bilde.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Enlinjeskjema erstatter kursfortegnelse» — kandidater tror **ett dokument** dekker alt. Eksamen tester at du kjenner **supplerende roller**.

#### 6. Hvorfor de andre svarene er feil

- **Enlinjeskjema erstatter kursfortegnelse fullt ut** — Enlinje gir **ikke** samme rask tabelloppslag — kursfortegnelse har **egne fordeler** som tabell.
- **Kursfortegnelse erstatter behovet for enlinjeskjema** — Tabellen viser **ikke** grafisk vern-hierarki og hovedstrømvei — enlinje er nødvendig for oversikt.
- **Bare samsvarserklæring trengs ved overlevering** — Samsvarserklæring er **FEL-erklæring** — **ikke** erstatning for teknisk kursoversikt (enlinje + kursfortegnelse).

#### 7. Huskeregel

Enlinje = grafikk · kursfortegnelse = tabell · **supplerer** — erstatter ikke.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Påstand om **forholdet** mellom dokumenttyper — se etter «supplerer», ikke «erstatter».
- **Ord som avslører riktig svar:** «supplerer», «grafisk oversikt og tabelloppslag».
- **Distraktorer som ofte lurer:** «Erstatter fullt ut», «bare samsvar holder».
- **Slik eliminerer du feil svar:** Steg 1: Erstattelse eller supplement? Steg 2: Strikk absolutte «erstatter». Steg 3: Velg supplerer.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/enlinjeskjema` — Enlinjeskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L1  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K08

**Spørsmål:** Ved overlevering av **nytt bad** har eier **signert samsvarserklæring**, men **mangler kursfortegnelse og enlinjeskjema**. Montøren sier: «Samsvar er det viktigste — resten finner neste montør.» Hva er riktig?

**Alternativer:**
- Montøren har rett — samsvarserklæring dekker alt
- **Kursfortegnelse alene** holder hvis merking i tavle er OK
- Plantegning **erstatter** kursfortegnelse for bad
- **Ufullstendig pakke** — eier trenger **teknisk kursoversikt** (enlinje + kursfortegnelse) for service og sikkerhet, ikke bare samsvarserklæring

#### 1. Riktig svar

**Ufullstendig pakke** — eier trenger **teknisk kursoversikt** (enlinje + kursfortegnelse) for service og sikkerhet, ikke bare samsvarserklæring

#### 2. Hvorfor riktig svar er riktig

Samsvarserklæring bekrefter at installasjonen oppfyller **FEL-krav** — men den er **ikke** teknisk kursoversikt. Eier og neste montør trenger **enlinjeskjema og kursfortegnelse** for å vite hvilke kurser, vern og kabler som finnes — kritisk for **service og sikker avspenning**. Montørens påstand om at «resten finner neste montør» er **faglig uforsvarlig** — dokumentasjon er anleggets «minne».

#### 3. Hva konseptet betyr

**Dokumentasjonspakke** skiller **juridisk erklæring** (samsvarserklæring) fra **teknisk innhold** (enlinje, kursfortegnelse, målerapport). K05 krever **sporbarhet** — hva er bygget, verifisert og merket. Uten teknisk kursoversikt blir fremtidig service **gjetting** med risiko for feil kurs og live arbeid.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier ringer ny montør tre år senere: «stikk på bad virker ikke». Montøren finner samsvarserklæring, men **ingen enlinje** — han vet ikke hvilket vern som er bad-kursen. Han må feilsøke blindt eller spore kabler. Med enlinje og kursfortegnelse hadde han identifisert K6 Bad / B16 på minutter.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Montøren har rett — samsvarserklæring dekker alt» — kandidater tror **FEL-dokument** = **full teknisk dokumentasjon**. Samsvar og tegning er **ulike roller**.

#### 6. Hvorfor de andre svarene er feil

- **Montøren har rett — samsvarserklæring dekker alt** — Samsvarserklæring **dekker ikke** teknisk kursoversikt — eier mangler **enlinje og kursfortegnelse**.
- **Kursfortegnelse alene holder hvis merking i tavle er OK** — Kursfortegnelse **alene** gir ikke grafisk vern-hierarki — **enlinje trengs også** for komplett pakke.
- **Plantegning erstatter kursfortegnelse for bad** — Plantegning viser **romplassering** — **ikke** vern, kabel og kursnummer — erstatter ikke kursfortegnelse.

#### 7. Huskeregel

Overlevering = samsvar **pluss** enlinje **pluss** kursfortegnelse — ikke «bare samsvar».

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med **manglende teknisk dokumentasjon** men samsvar signert — pakken er ufullstendig.
- **Ord som avslører riktig svar:** «ufullstendig pakke», «teknisk kursoversikt», «enlinje + kursfortegnelse».
- **Distraktorer som ofte lurer:** Samsvar alene, kursfortegnelse alene, plantegning som erstatning.
- **Slik eliminerer du feil svar:** Steg 1: Hva mangler? Enlinje + kursfortegnelse. Steg 2: Strikk «samsvar dekker alt». Steg 3: Velg ufullstendig pakke.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon` — Kursfortegnelse og dokumentasjon  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)
---
### Spørsmål K09

**Spørsmål:** Montøren feilsøker **stue-stikk**. Merking på vern i tavle: **«K2 Stue»**. **Kursfortegnelse** sier **K2 = Kjøkken / B20**. Enlinjeskjema stemmer med **kursfortegnelsen**. Hva er mest sannsynlig?

**Alternativer:**
- Kursfortegnelsen er alltid feil når merking avviker
- **Merking i tavle følger ikke dokumentasjon** — oppdater merking eller dokumentasjon før service; ikke gjett kurs
- Stue og kjøkken er alltid samme kurs
- Slå av **alle vern** i tavlen

#### 1. Riktig svar

**Merking i tavle følger ikke dokumentasjon** — oppdater merking eller dokumentasjon før service; ikke gjett kurs

#### 2. Hvorfor riktig svar er riktig

Kursfortegnelse og enlinjeskjema **stemmer overens** (K2 = Kjøkken / B20), men fysisk merking sier «K2 Stue». Dette er **dokumentasjonsavvik** — merking i tavle følger ikke papir. Montøren skal **ikke gjette** basert på feil merking; han må **oppdatere merking eller dokumentasjon** slik at de stemmer, og identifisere riktig kurs via **enlinje/kursfortegnelse** — ikke tavlemerking alene.

#### 3. Hva konseptet betyr

**Merking i tavle** er del av dokumentasjonspakken og skal **matche** kursfortegnelse og enlinjeskjema. Avvik skaper **farlig forvirring** ved avspenning — montør kan slå av «Stue» når kursen faktisk er «Kjøkken». K05 krever **sporbar og konsistent** merking gjennom hele anleggets livsløp.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren ser «K2 Stue» på vern, men kursfortegnelse sier K2 = Kjøkken. Han stoler på **dokumentasjonen** (to kilder enige), bekrefter ved å måle at kursen går til kjøkkenstikk, og **oppdaterer merking** til «K2 Kjøkken / B20». Neste montør unngår feil avspenning.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kursfortegnelsen er alltid feil når merking avviker» — kandidater antar **papir er feil** og merking riktig. Når **enlinje og kursfortegnelse stemmer**, er merking **sannsynligvis** feil.

#### 6. Hvorfor de andre svarene er feil

- **Kursfortegnelsen er alltid feil når merking avviker** — To dokumenter (kursfortegnelse + enlinje) **stemmer** — det er **merkingen** som sannsynligvis er feil, ikke begge papirer.
- **Stue og kjøkken er alltid samme kurs** — Stue og kjøkken er **ofte separate kurser** — absolutt påstand er feil.
- **Slå av alle vern i tavlen** — Unødvendig og uprofesjonelt — identifiser **riktig kurs** via dokumentasjon, ikke total avspenning.

#### 7. Huskeregel

Merking, kursfortegnelse og enlinje **skal stemme** — ved avvik: oppdater, ikke gjett.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Avvik mellom tavlemerking og **to enige dokumenter** — merking er problemet.
- **Ord som avslører riktig svar:** «merking følger ikke dokumentasjon», «oppdater merking eller dokumentasjon», «ikke gjett».
- **Distraktorer som ofte lurer:** Papir alltid feil, slå av alle vern, stue=kjøkken alltid.
- **Slik eliminerer du feil svar:** Steg 1: Stemmer enlinje og kursfortegnelse? Ja. Steg 2: Merking avviker → merking feil. Steg 3: Velg oppdater, ikke gjett.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon` — Kursfortegnelse og dokumentasjon  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K10

**Spørsmål:** Hvilket dokument er typisk en **tabell** med kolonner for **kursnr., kursnavn, vern, kabeltype og rom**?

**Alternativer:**
- **Kursfortegnelse**
- Samsvarserklæring
- Plantegning
- Arbeidstidsliste

#### 1. Riktig svar

**Kursfortegnelse**

#### 2. Hvorfor riktig svar er riktig

Kursfortegnelse er **tabellformatet** i dokumentasjonspakken — kolonner for kursnummer, kursnavn, vern, kabeltype og rom gir **rask oppslag** i felt. Enlinjeskjema er **grafisk** oversikt; plantegning viser **fysisk plassering**. Oppgaven beskriver **nøyaktig** kursfortegnelsens struktur.

#### 3. Hva konseptet betyr

**Dokumenttype-gjenkjenning** er grunnleggende K08-kompetanse. Kursfortegnelse supplerer enlinjeskjema med **tabellbasert referanse** — montøren finner «K3 Bad / B16 / 3G2,5» uten å lese hele grafiske hierarkiet. Samsvarserklæring og arbeidstidsliste har **helt andre formål**.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren trenger kabeltype for K5 Stue. Kursfortegnelse: K5, Stue stikk, B20, 3G2,5, Stue — alt på **én rad**. Raskere enn å følge enlinje grafisk. Enlinje bekrefter at K5 er under RCD 2 — begge dokumenter brukt, ulikt format.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge **plantegning** fordi den også kan ha «lister» — plantegning er **romtegning**, ikke kurs-tabell med vern og kabel.

#### 6. Hvorfor de andre svarene er feil

- **Samsvarserklæring** — **Erklæringsdokument** om FEL-krav oppfylt — **ingen tabell** med kursnr., vern og kabel per kurs.
- **Plantegning** — Viser **fysisk plassering** av utstyr i rom — **ikke** systematisk tabell med vern og kabeltype per kurs.
- **Arbeidstidsliste** — **Administrativt** arbeidsdokument — ingen teknisk kursinformasjon.

#### 7. Huskeregel

Tabell med kursnr., vern, kabel, rom → **kursfortegnelse**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Tabell», «kolonner», «kursnr., vern, kabel» → kursfortegnelse.
- **Ord som avslører riktig svar:** «tabell», «kursnr.», «kursnavn», «vern», «kabeltype», «rom».
- **Distraktorer som ofte lurer:** Plantegning, samsvarserklæring (dokument ≠ tabell).
- **Slik eliminerer du feil svar:** Steg 1: Tabellformat? → kursfortegnelse. Steg 2: Strikk plantegning og samsvar.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon` — Kursfortegnelse og dokumentasjon  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L2  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K11

**Spørsmål:** Montøren har lagt **ny kurs til garasje** med **B16** og oppdatert **kobling i tavle**. Eier spør om papirer er i orden. Hva **må** være oppdatert i dokumentasjonspakken?

**Alternativer:**
- Kun kvittering fra materialhandelen
- Bare muntlig «alt OK» til eier
- **Enlinjeskjema, kursfortegnelse og merking i tavle** — konsistent med nytt kurs «Garasje»
- Kun **intern HMS-sjekkliste** i bedriften

#### 1. Riktig svar

**Enlinjeskjema, kursfortegnelse og merking i tavle** — konsistent med nytt kurs «Garasje»

#### 2. Hvorfor riktig svar er riktig

Ved **endring** av anlegget skal **teknisk dokumentasjon og fysisk merking** følge det som er bygget. Ny garasjekurs krever oppdatert **enlinjeskjema** (grafisk hierarki), **kursfortegnelse** (tabell med K8 Garasje / B16) og **merking i tavle** som matcher — alle tre **konsistente**. Kvittering, muntlig OK og intern HMS dekker ikke **sporbar kobling** kurs ↔ vern for eier og neste montør.

#### 3. Hva konseptet betyr

**K05 dokumentasjon** krever at endringer **reflekteres** i papir og merking. Anlegget skal kunne **identifiseres og kontrolleres** etter endring — ikke bare «virke nå». Revidert samsvarserklæring kan kreves ved omfang, men **minimum** er synkronisert enlinje, kursfortegnelse og merking.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren legger garasjekurs K8 / B16. Han oppdaterer enlinje med ny gren, legger rad i kursfortegnelse, merker vern «K8 Garasje / B16» i tavle, og leverer revidert dokumentasjon til eier. Tre år senere finner service-montøren riktig vern på sekunder.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kun kvittering» eller «intern HMS» — kandidater undervurderer **teknisk dokumentasjon** som eier trenger, ikke bare bedriftens internkontroll.

#### 6. Hvorfor de andre svarene er feil

- **Kun kvittering fra materialhandelen** — Kvittering dokumenterer **innkjøp** — **ingen** kurs/vern-informasjon for fremtidig service.
- **Bare muntlig «alt OK» til eier** — **Ingen sporbarhet** — bryter K05-krav om dokumentert utførelse.
- **Kun intern HMS-sjekkliste i bedriften** — Internkontroll er **bedriftsinternt** — **erstatter ikke** installasjonstegning til eier.

#### 7. Huskeregel

Ny kurs → oppdater **enlinje + kursfortegnelse + merking** — alle tre konsistente.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Ny kurs lagt» + «papirer i orden» → teknisk dokumentasjon og merking.
- **Ord som avslører riktig svar:** «enlinjeskjema, kursfortegnelse og merking», «konsistent med nytt kurs».
- **Distraktorer som ofte lurer:** Kvittering, muntlig OK, intern HMS.
- **Slik eliminerer du feil svar:** Steg 1: Eier trenger teknisk sporbarhet. Steg 2: Strikk kvittering og HMS. Steg 3: Velg tre dokumentelementer.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon` — Kursfortegnelse og dokumentasjon  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K12

**Spørsmål:** Hva er **målerapport / verifikasjonsprotokoll** primært?

**Alternativer:**
- Erstatning for enlinjeskjema
- Plantegning over rom
- Prisoverslag
- **Dokumentasjon av måleresultater** etter kontroll — bevis på verifikasjon, ikke kursoversikt

#### 1. Riktig svar

**Dokumentasjon av måleresultater** etter kontroll — bevis på verifikasjon, ikke kursoversikt

#### 2. Hvorfor riktig svar er riktig

Målerapport eller verifikasjonsprotokoll dokumenterer **resultater** fra kontroll — isolasjon, RCD-test, kontinuitet PE, osv. Den er **bevis på verifikasjon** etter FEL § 12, men **ikke** kursoversikt. Enlinjeskjema og kursfortegnelse viser **hva som er bygget**; målerapport viser **at det er testet og OK** (eller avvik funnet).

#### 3. Hva konseptet betyr

**Dokumentasjonspakke** har **ulike roller**. Tegninger = struktur og kobling. Målerapport = **verifikasjonsresultater**. Samsvarserklæring = erklæring om krav oppfylt. Kandidaten må skille **hva som er bygget** fra **hva som er målt** — begge hører i pakken, ulikt formål.

#### 4. Praktisk eksempel fra elektrikerfaget

Etter nytt bad leverer montøren: enlinje, kursfortegnelse, **målerapport** (isolasjon >1 MΩ, RCD 30 mA OK, PE kontinuitet OK), og samsvarserklæring. Forsikring spør om **måleresultater** — målerapporten svarer. Enlinje viser **ikke** isolasjonstall.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Erstatning for enlinjeskjema» — kandidater tror **målerapport dekker alt**. Måling og tegning er **supplerende**, ikke utbyttbare.

#### 6. Hvorfor de andre svarene er feil

- **Erstatning for enlinjeskjema** — Målerapport **erstatter ikke** kursoversikt — den dokumenterer **testresultater**, ikke vern-hierarki.
- **Plantegning over rom** — Målerapport er **ikke** romtegning — den inneholder **måleverdier** og testprotokoll.
- **Prisoverslag** — **Økonomisk** dokument — ingen måleresultater eller verifikasjon.

#### 7. Huskeregel

Målerapport = **resultater etter kontroll** · enlinje = **hva er bygget**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Målerapport», «verifikasjonsprotokoll» → testresultater, ikke tegning.
- **Ord som avslører riktig svar:** «måleresultater», «bevis på verifikasjon», «ikke kursoversikt».
- **Distraktorer som ofte lurer:** Erstatning for enlinje, plantegning, pris.
- **Slik eliminerer du feil svar:** Steg 1: Måling eller tegning? Måling. Steg 2: Strikk enlinje-erstatning. Steg 3: Velg verifikasjonsdokument.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon` — Kursfortegnelse og dokumentasjon  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L2  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K13

**Spørsmål:** Ansvarlig montør overleverer **intern bedrifts-sjekkliste** (HMS) som eneste papir til eier etter **totalrenovering av el-anlegg**. Eier skal bruke dokumentasjonen ved **fremtidig service**. Hva mangler?

**Alternativer:**
- Ingenting — internkontroll er nok for eier
- **FEL-relevant dokumentasjonspakke** til eier: bl.a. enlinje, kursfortegnelse, samsvarserklæring — intern HMS **erstatter ikke** installasjonstegning
- Bare plantegning fra arkitekt
- Zs-beregning for hele anlegget

#### 1. Riktig svar

**FEL-relevant dokumentasjonspakke** til eier: bl.a. enlinje, kursfortegnelse, samsvarserklæring — intern HMS **erstatter ikke** installasjonstegning

#### 2. Hvorfor riktig svar er riktig

**Internkontroll** (bedriftens HMS-sjekkliste) er **bedriftsinternt** — eier trenger **FEL-relevant overleveringsdokumentasjon**: enlinjeskjema, kursfortegnelse, samsvarserklæring og ev. målerapport. Eier skal kunne bruke dokumentasjonen ved **fremtidig service** — intern HMS gir **ingen teknisk kursoversikt** for ekstern montør.

#### 3. Hva konseptet betyr

**Internkontroll ≠ overleveringsdokumentasjon**. Bedriften dokumenterer egen prosess internt; eier får **installasjonstegning og FEL-dokumenter**. K05/K08 krever at eier kan **identifisere og kontrollere** anlegget — ikke bare vite at bedriften hadde «sjekkliste OK».

#### 4. Praktisk eksempel fra elektrikerfaget

Etter totalrenovering får eier kun HMS-sjekkliste. Ny montør ringer: «Hvilket vern er kjøkken?» — eier har **ingen enlinje**. Montøren må kartlegge hele tavlen manuelt. Riktig overlevering hadde inkludert **full FEL-pakke** til eier.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ingenting — internkontroll er nok» — kandidater blander **bedriftsinternt** med **eiers dokumentasjonsbehov**.

#### 6. Hvorfor de andre svarene er feil

- **Ingenting — internkontroll er nok for eier** — Internkontroll **dekker ikke** eiers behov for **teknisk kursoversikt** ved service.
- **Bare plantegning fra arkitekt** — Plantegning **mangler** vern, kabel og elektrisk hierarki — **utilstrekkelig** alene etter totalrenovering.
- **Zs-beregning for hele anlegget** — Zs hører **jording-modulen** — **ikke** erstatning for installasjonstegning og FEL-pakke.

#### 7. Huskeregel

Eier får **FEL-pakke** (enlinje, kursfortegnelse, samsvar) — intern HMS er **bedriftsinternt**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Intern HMS som eneste papir til eier» → mangler FEL-relevant pakke.
- **Ord som avslører riktig svar:** «FEL-relevant dokumentasjonspakke», «intern HMS erstatter ikke installasjonstegning».
- **Distraktorer som ofte lurer:** Internkontroll nok, plantegning alene, Zs-beregning.
- **Slik eliminerer du feil svar:** Steg 1: Hvem er dokumentet for? Eier. Steg 2: Intern HMS? Nei. Steg 3: Velg FEL-pakke.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon` — Kursfortegnelse og dokumentasjon  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L2  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K14

**Spørsmål:** Arkitekt har sendt **plantegning** med stikk og lamper tegnet inn i **soverom**. Montøren skal **verifisere hvilket vern** som beskytter soverom-kursen. Hvilket dokument trenger han?

**Alternativer:**
- **Enlinjeskjema** (ev. supplert med kursfortegnelse)
- Plantegning alene
- Jordingsberegning Zs
- Vern-tabell In/Iz for B-karakteristikk

#### 1. Riktig svar

**Enlinjeskjema** (ev. supplert med kursfortegnelse)

#### 2. Hvorfor riktig svar er riktig

Spørsmålet er **hvilken kurs/vern** som beskytter soverom — det er **kursidentitet**, ikke romplassering. Plantegning viser **hvor** stikk og lamper sitter, men **ikke** vern-hierarki. Enlinjeskjema viser hvilket gruppevern og RCD soverom-kursen tilhører; kursfortegnelse gir **rask tabellbekreftelse**.

#### 3. Hva konseptet betyr

**Plantegning vs. kretsskjema** er en av de vanligste eksamensfallene. Plantegning = **K08 plassering i bygg**. Enlinjeskjema = **elektrisk logikk og vern**. Zs og In/Iz hører **jording- og vern-modulene** — modulgrense når oppgaven er dokumentvalg for kursidentitet.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har plantegning med stikk i soverom. Han trenger vern for avspenning — slår opp enlinje: «K9 Soverom stikk / B16» under RCD 2. Kursfortegnelse bekrefter. Plantegning hjalp ham **finne rommet**, enlinje ga **vernidentitet**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **Plantegning alene** — «det er en tegning med stikk» appellerer til impulssvar. Oppgaven spør om **vern**, ikke **plassering**.

#### 6. Hvorfor de andre svarene er feil

- **Plantegning alene** — Viser **hvor** utstyr sitter — **ikke** hvilket vern som beskytter kursen.
- **Jordingsberegning Zs** — Zs hører **jording-modulen** — brukes ved verifikasjon av beskyttelsesmetode, **ikke** for å finne vern på kurs.
- **Vern-tabell In/Iz for B-karakteristikk** — In/Iz og karakteristikk hører **vern-modulen** — **dimensjonering**, ikke kursidentifikasjon.

#### 7. Huskeregel

Hvilket **vern** for kurs? → **enlinjeskjema** (+ kursfortegnelse). Plantegning = hvor.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Verifisere hvilket vern» + plantegning nevnt som distraktor.
- **Ord som avslører riktig svar:** «enlinjeskjema», «kursfortegnelse», «vern som beskytter».
- **Distraktorer som ofte lurer:** Plantegning, Zs, In/Iz-tabell (feil modul).
- **Slik eliminerer du feil svar:** Steg 1: Vern eller plassering? Vern. Steg 2: Strikk plantegning. Steg 3: Strikk Zs og In/Iz. Steg 4: Velg enlinje.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon` — Kursfortegnelse og dokumentasjon  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L2  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)
---
### Spørsmål K15

**Spørsmål:** På eldre koblingsskjema ser symbolet ut som **automatsikring**, men det står **«30 mA»** og **«RCD»** i notat. Montøren skal bestille erstatningskomponent. Hva bestiller han?

**Alternativer:**
- B16 MCB uten jordfeilfunksjon
- Hovedsikring gG
- **Jordfeilautomat (RCD)** — les **funksjon og merking**, ikke bare ikonform
- PLS-modul

#### 1. Riktig svar

**Jordfeilautomat (RCD)** — les **funksjon og merking**, ikke bare ikonform

#### 2. Hvorfor riktig svar er riktig

Eldre tegninger kan ha **avvikende symbol** — ikonet ligner automatsikring (MCB), men **notatet** sier «30 mA» og «RCD». Dette er **jordfeilvern**, ikke overstrømsvern alene. Montøren bestiller **jordfeilautomat (RCD)** basert på **funksjon og merking** — ikke bare visuell likhet med MCB-symbol. Feil komponent gir **feil beskyttelse**.

#### 3. Hva konseptet betyr

**Symbolforståelse** inkluderer å lese **tekst, In, 30 mA og kontekst** — ikke bare ikonform. NEK EN 60617 standardiserer symboler, men eldre skjema avviker. **MCB ≠ RCD**: MCB beskytter mot overstrøm; RCD beskytter mot jordfeil/differansestrøm. Phase 2 L3 tester **praktisk symbollesing**, ikke verndimensjonering.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren ser MCB-lignende symbol med «30 mA RCD» i notat. Han bestiller **2-pol 40A 30 mA RCD** — ikke B16 MCB. Hadde han bestilt MCB, hadde kursen mistet jordfeilbeskyttelse — alvorlig sikkerhetsbrudd.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge **B16 MCB** fordi symbolet «så likt ut» — **ikonform alene** er utilstrekkelig når merking sier RCD og 30 mA.

#### 6. Hvorfor de andre svarene er feil

- **B16 MCB uten jordfeilfunksjon** — MCB gir **overstrømsbeskyttelse** — **ikke** jordfeilfunksjon som **30 mA RCD** krever.
- **Hovedsikring gG** — gG-sikring er **hoved/inntak-nivå** — **ikke** erstatning for RCD med 30 mA i kursbeskyttelse.
- **PLS-modul** — PLS hører **industri/automasjon** — **utenfor** bolig-symboloppgave og irrelevant for RCD-bytte.

#### 7. Huskeregel

30 mA + RCD i notat → **jordfeilautomat** — les funksjon, ikke bare ikon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Eldre symbol + **30 mA / RCD** i tekst → RCD, ikke MCB.
- **Ord som avslører riktig svar:** «30 mA», «RCD», «funksjon og merking», «ikke bare ikonform».
- **Distraktorer som ofte lurer:** MCB (likt ikon), gG (sikring), PLS (industri).
- **Slik eliminerer du feil svar:** Steg 1: Les notat/merking. Steg 2: 30 mA = RCD. Steg 3: Strikk MCB og PLS.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/elektriske-symboler` — Elektriske symboler  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L3  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K16

**Spørsmål:** To ledere **krysser** på tegningen **uten nodeprikk** (punkt). Hva betyr det normalt i koblingsskjema?

**Alternativer:**
- Ledere er **alltid** koblet ved kryss
- Det er alltid **PE-forbindelse**
- **Parallell kurs** er opprettet
- **Ingen elektrisk forbindelse** ved krysset — kobling krever **nodeprikk** eller tydelig T

#### 1. Riktig svar

**Ingen elektrisk forbindelse** ved krysset — kobling krever **nodeprikk** eller tydelig T

#### 2. Hvorfor riktig svar er riktig

I koblingsskjema betyr **kryss uten nodeprikk** normalt at ledere **ikke** er elektrisk forbundet — de «passerer forbi» hverandre uten kontakt. **Nodeprikk** (fylt sirkel/punkt) eller **tydelig T-kobling** markerer **felles punkt** der strøm kan deles. Dette er **standard tegneregler** — klassisk eksamensfelle å anta kobling ved ethvert kryss.

#### 3. Hva konseptet betyr

**Forbindelsessymboler** skiller **koblet punkt** fra **ukoblet kryss**. Phase 1 introduserte strømvei; Phase 2 tester **tegningslesing**. Feil tolkning gir feil forståelse av **hvor strøm går** — montøren kan tro parallelle grener der det ikke finnes forbindelse, eller motsatt.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen ser to linjer kryss på koblingsskjema og sier «her er de koblet». Montøren peker: **ingen nodeprikk** — linjene krysser bare visuelt. Forbindelse finnes **lenger ned** der nodeprikk er tegnet. Lærlingen unngår feil feilsøk på «felles punkt» som ikke eksisterer.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ledere er **alltid** koblet ved kryss» — absolutt påstand som **ignorerer** nodeprikk-regelen — en av de vanligste symbolfeilene på ELE3030.

#### 6. Hvorfor de andre svarene er feil

- **Ledere er alltid koblet ved kryss** — **Feil tegneregler** — kryss **uten** nodeprikk betyr normalt **ingen** elektrisk forbindelse.
- **Det er alltid PE-forbindelse** — Kryss uten nodeprikk **impliserer ikke** PE — PE merkes **eksplisitt** med PE-symbol eller jordtegn.
- **Parallell kurs er opprettet** — Parallell kobling krever **felles tilknytningspunkt** (node) — **ikke** bare visuelt kryss uten prikk.

#### 7. Huskeregel

**Nodeprikk** = koblet · **Kryss uten prikk** = ikke koblet.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Kryss uten nodeprikk» → ingen elektrisk forbindelse.
- **Ord som avslører riktig svar:** «ingen elektrisk forbindelse», «nodeprikk», «tydelig T».
- **Distraktorer som ofte lurer:** Alltid koblet, PE, parallell uten node.
- **Slik eliminerer du feil svar:** Steg 1: Nodeprikk tegnet? Nei. Steg 2: Velg ingen forbindelse. Steg 3: Strikk «alltid koblet».

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/elektriske-symboler` — Elektriske symboler  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L3  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K17

**Spørsmål:** Koblingsskjema viser: **L → bryter → lampe → N**, **PE** direkte til lampe. Bryteren står **åpen**. Hva skjer med lampen?

**Alternativer:**
- **Lampen får ikke strøm** — bryter i serie bryter strømveien
- Lampen lyser via PE
- Lampen lyser — N leder strøm forbi bryter
- Vern i tavle må stå ut for at lampen slukker

#### 1. Riktig svar

**Lampen får ikke strøm** — bryter i serie bryter strømveien

#### 2. Hvorfor riktig svar er riktig

Symbolrekken **L → bryter → lampe → N** viser **serie-kobling**: strøm må flyte gjennom bryteren for å nå lampen. **Åpen bryter** = brutt strømvei — lampen får **ingen strøm** og lyser ikke. PE er **separat beskyttelsesjord** — den leder **ikke** arbeidsstrøm til lampen under normal drift.

#### 3. Hva konseptet betyr

**Strømvei på tegning** følger symbolrekken. Bryter **i serie** med last **kontrollerer** om lasten får spenning. Phase 1 lærte L → last → N; Phase 2 tester **lesing av symbolrekke** inkludert bryter. N leder **returstrøm**, ikke «forbi» åpen bryter i serie.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren feilsøker lampe som ikke lyser. Koblingsskjema viser bryter i serie — han finner bryter **åpen** (eller defekt). Han lukker bryter eller bytter den — lampen lyser. PE var korrekt koblet, men **irrelevant** for om lampen får arbeidsstrøm.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Lampen lyser via PE» eller «N leder strøm forbi bryter» — kandidater forveksler **PE** og **N** sin rolle, eller tror nøytral «omgår» serie-bryter.

#### 6. Hvorfor de andre svarene er feil

- **Lampen lyser via PE** — PE er **beskyttelsesjord** — leder **ikke** normal arbeidsstrøm til lampen — **feil strømvei-forståelse**.
- **Lampen lyser — N leder strøm forbi bryter** — I **serie** må strøm gjennom bryter — N er **retur**, ikke bypass rundt åpen bryter.
- **Vern i tavle må stå ut for at lampen slukker** — **Lokal bryter** i serie kan slå av lampen **uavhengig** av vern i tavle — vern står normalt **inne**.

#### 7. Huskeregel

Serie: L → bryter → lampe → N. **Åpen bryter** = ingen strøm til lampe.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Symbolrekke med bryter i serie + «bryter åpen» → lampen av.
- **Ord som avslører riktig svar:** «bryter i serie bryter strømveien», «får ikke strøm».
- **Distraktorer som ofte lurer:** PE som strømvei, N bypass, vern må ut.
- **Slik eliminerer du feil svar:** Steg 1: Serie? Ja. Steg 2: Bryter åpen? Brutt vei. Steg 3: Velg ingen strøm.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/elektriske-symboler` — Elektriske symboler  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L3  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K18

**Spørsmål:** Montøren bytter komponent i tavle etter skjema. Han tar **MCB** fra hylla fordi symbolet «så likt ut», men kursen skal ha **RCD-beskyttelse** ifølge enlinje. Hva var feilen?

**Alternativer:**
- Enlinjeskjema trengs aldri ved komponentbytte
- **Forvekslet MCB- og RCD-symbol/funksjon** — ulike vern med ulike formål
- Han skulle regnet **Ib** først
- Han skulle målt **Zs** før bytte

#### 1. Riktig svar

**Forvekslet MCB- og RCD-symbol/funksjon** — ulike vern med ulike formål

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjema viste at kursen skal ha **RCD-beskyttelse**, men montøren valgte **MCB** fordi symbolet lignet. **MCB** (automatsikring) beskytter mot **overstrøm**; **RCD** (jordfeilautomat) beskytter mot **jordfeil/differansestrøm**. De har **ulike formål** og **ulike symboler** — forveksling gir **feil beskyttelse** selv om fysisk størrelse kan ligne.

#### 3. Hva konseptet betyr

**Symbol → fysisk komponent** krever forståelse av **funksjon**, ikke bare utseende. L3 kombinerer grunnlagssymboler og vern-symboler nettopp fordi denne forvekslingen er **vanlig i felt og på eksamen**. Ib og Zs hører **vern/jording-moduler** — ikke denne symboloppgaven.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skulle bytte defekt vern på bad-kurs. Enlinje viste RCD 30 mA — han monterte B16 MCB «for det så likt ut». Kursen mistet jordfeilbeskyttelse. Riktig: bestille og montere **tilsvarende RCD** etter merking og enlinje.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Han skulle regnet Ib» eller «målt Zs» — høres faglig ut, men oppgaven tester **symbolforståelse**, ikke dimensjonering.

#### 6. Hvorfor de andre svarene er feil

- **Enlinjeskjema trengs aldri ved komponentbytte** — Enlinje **skal** brukes ved komponentbytte for å bekrefte **riktig verntype** — påstanden er feil.
- **Han skulle regnet Ib først** — Ib-beregning hører **vern-dimensjonering** — **ikke** kjernen i denne symbolforvekslings-oppgaven.
- **Han skulle målt Zs før bytte** — Zs hører **jording-modulen** — **irrelevant** for MCB vs. RCD-forveksling.

#### 7. Huskeregel

**MCB ≠ RCD** — overstrøm vs. jordfeil. Les enlinje og symbol **før** bytte.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Så likt ut» + enlinje sier RCD → symbolforveksling.
- **Ord som avslører riktig svar:** «forvekslet MCB- og RCD-symbol/funksjon», «ulike formål».
- **Distraktorer som ofte lurer:** Ib, Zs (feil modul), «enlinje unødvendig».
- **Slik eliminerer du feil svar:** Steg 1: Symbol/feil komponent? Ja. Steg 2: Strikk Ib/Zs. Steg 3: Velg MCB/RCD-forveksling.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/elektriske-symboler` — Elektriske symboler  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L3  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K19

**Spørsmål:** Hvorfor skal **PE** være med på koblingsskjema for **klasse I-stikk**?

**Alternativer:**
- PE er valgfritt i bolig
- PE er **reserve fase** ved høy last
- **PE gir feilstrømvei** til jord — skal kobles til jordterminal, **ikke** byttes med N
- PE erstatter RCD

#### 1. Riktig svar

**PE gir feilstrømvei** til jord — skal kobles til jordterminal, **ikke** byttes med N

#### 2. Hvorfor riktig svar er riktig

**PE (beskyttelsesjord)** skal være med på koblingsskjema fordi den viser **feilstrømvei til jord** — ved isolasjonssvikt i klasse I-utstyr leder PE feilstrøm trygt bort slik at vern kan utløse. Montøren skal koble PE til **jordterminal** på stikk — **aldri** bytte PE og N. Symbol L/N/PE på tegning guider **riktig klemme**.

#### 3. Hva konseptet betyr

**L, N og PE** har **ulike roller** i koblingsskjema. L = fase, N = nøytral retur, PE = beskyttelse — **ikke** strømførende under normal drift. Klasse I-stikk **krever** PE for sikkerhet. Dyp Zs-beregning hører jording-modulen; her testes **symbol → riktig klemme** og **funksjon**.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen kobler stikk: L og N OK, men kobler **grønn/gul kabel til N-klemme** «for det var ledig». Montøren stopper: PE skal til **PE-terminal** — koblingsskjema viste tydelig PE-symbol til jordklemme. Feilkobling gir **farlig** anlegg uten feilstrømvei.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «PE er reserve fase» eller «PE erstatter RCD» — kandidater forveksler **PEs beskyttelsesrolle** med strømføring eller vern.

#### 6. Hvorfor de andre svarene er feil

- **PE er valgfritt i bolig** — PE er **påkrevd** for **klasse I-stikk** — **ikke** valgfritt.
- **PE er reserve fase ved høy last** — PE er **ikke** reserve fase — den leder **feilstrøm**, ikke arbeidsstrøm ved overlast.
- **PE erstatter RCD** — PE og RCD har **ulike funksjoner** — PE alene **erstatter ikke** jordfeilvern (RCD).

#### 7. Huskeregel

PE = **feilstrømvei til jord** · koble til jordterminal · **aldri** bytt med N.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Hvorfor PE på skjema» → feilstrømvei, riktig klemme.
- **Ord som avslører riktig svar:** «feilstrømvei», «jordterminal», «ikke byttes med N».
- **Distraktorer som ofte lurer:** Valgfritt, reserve fase, erstatter RCD.
- **Slik eliminerer du feil svar:** Steg 1: PE = beskyttelse. Steg 2: Strikk strømføring/RCD-erstatning. Steg 3: Velg feilstrømvei.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/elektriske-symboler` — Elektriske symboler  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L3  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K20

**Spørsmål:** Eksamen viser **bolig-scenario** med symboler for **stikk, lampe og bryter**. Ett svaralternativ viser **motorstarter / star-delta**. Hva gjør kandidaten?

**Alternativer:**
- Velger motorstarter — garasje har ofte motor
- Velger **PLS-trinn** — moderne bolig
- Velger **frekvensomformer**
- **Avviser industridistraktor** — oppgaven er enkel bolig/næring, ikke motorstyring

#### 1. Riktig svar

**Avviser industridistraktor** — oppgaven er enkel bolig/næring, ikke motorstyring

#### 2. Hvorfor riktig svar er riktig

ELE3030-modulen `kretsskjemaer-symboler` dekker **bolig og næring** — stikk, lampe, bryter, enkel vern. **Motorstarter, star-delta, PLS og frekvensomformer** er **industridistraktorer** utenfor modulscope. Kandidaten **avviser** slike alternativer og velger svar innen **enkel bolig/næring-symbolikk**.

#### 3. Hva konseptet betyr

**Modulgrense** er eksplisitt i Phase 2: ingen motorstyring, PLS eller star-delta. Eksamen bruker **industrial-looking distraktorer** for å teste om kandidaten holder seg til **pensum**. Symboloppgaven handler om **stikk/lampe/bryter** — ikke maskinstyring.

#### 4. Praktisk eksempel fra elektrikerfaget

Kandidaten leser bolig-scenario med stikk og lampe. Ett alternativ nevner **star-delta motorstarter** — hun eliminerer det umiddelbart: «Dette er bolig, ikke motoranlegg.» Hun velger svar om **serie bryter–lampe** eller tilsvarende innen pensum.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Velger motorstarter — garasje har ofte motor» — kandidater **overgenererer** fra garasje/port til **industrinivå** utenfor ELE3030.

#### 6. Hvorfor de andre svarene er feil

- **Velger motorstarter — garasje har ofte motor** — Garasjeport kan ha motor, men **motorstarter/star-delta** er **utenfor** bolig/næring-pensum på denne modulen — **industridistraktor**.
- **Velger PLS-trinn — moderne bolig** — PLS er **industri/automasjon** — **ikke** standard bolig-symboloppgave.
- **Velger frekvensomformer** — VFD er **industri/motorstyring** — **utenfor** modulscope for enkel bolig-scenario.

#### 7. Huskeregel

Bolig-scenario → **stikk/lampe/bryter** · avvis **motor/PLS/VFD/star-delta**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Bolig-scenario + industri-alternativ → **eliminer industridistraktor**.
- **Ord som avslører riktig svar:** «avviser industridistraktor», «enkel bolig/næring», «ikke motorstyring».
- **Distraktorer som ofte lurer:** Motorstarter, PLS, frekvensomformer (høres «moderne» ut).
- **Slik eliminerer du feil svar:** Steg 1: Bolig eller industri? Bolig. Steg 2: Motor/PLS/VFD? Eliminer. Steg 3: Velg pensum-innen svar.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/elektriske-symboler` — Elektriske symboler  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L3  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K21

**Spørsmål:** Enlinjeskjema viser **én kurs B20** som grener til **to stikk** i stua. Hvordan er stikkene koblet elektrisk?

**Alternativer:**
- **Parallelt** på samme kurs — begge får spenning fra B20
- Serie — det andre stikket virker bare når første er i bruk
- Hvert stikk har eget hovedvern på enlinje
- Stikk kobles kun via styrestrømsskjema

#### 1. Riktig svar

**Parallelt** på samme kurs — begge får spenning fra B20

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjemaet viser **én kurslinje** fra B20 som **grener** til to stikk-symboler — dette er standard tegning for **parallellkobling** på samme gruppevern. Begge uttak får **samme fasespenning** (typisk 230 V L–N) fra B20 når vernet står inne. Grenen på enlinje betyr at stikkene deler **samme kursidentitet** (K-nr., vern, kabel) — ikke at de er koblet i serie slik at ett uttak må «passe strøm» til det andre. Dette er normal praksis i bolig: flere stikk på én kurs for å dekke et rom.

#### 3. Hva konseptet betyr

**Parallell vs. serie** på enlinjeskjema leses ut fra **hvordan symboler henger på kursgrenen**. Parallell = flere laster koblet til **samme spenningspunkt** langs kursen. Serie = laster i **samme strømvei** — uvanlig for stikk i bolig fordi spenningen ville deles og feilsøking blir vanskelig. Enlinje viser **logisk kobling**, ikke nødvendigvis fysisk rekkefølge i vegg — montøren tolker **gren-struktur**, ikke romstørrelse.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren skal legge til tredje stikk på stue-kurs K6/B20. Enlinje viser to eksisterende stikk **parallelt** på samme gren — han kobler nytt stikk **på samme kurs** i siste skjøteboks, ikke i serie mellom eksisterende uttak. Hadde stikkene vært i serie, ville det andre uttaket mistet spenning når første var brutt — det observeres aldri i normal boliginstallasjon.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Serie — det andre stikket virker bare når første er i bruk» — kandidater tenker **julelys i serie** eller **gammel juletrekontakt**, ikke standard stikk-kurs. Enlinje med **én B20 og to grener** = parallell.

#### 6. Hvorfor de andre svarene er feil

- **Serie — det andre stikket virker bare når første er i bruk** — Serie-kobling av stikk i bolig er **praktisk uvanlig** og gir **spenningsfall** mellom uttak; enlinje med **felles gren fra ett vern** tegner **parallell**, ikke serie.
- **Hvert stikk har eget hovedvern på enlinje** — Enlinjen viser **ett B20** for begge stikk — de deler **samme gruppevern**, ikke egne hovedvern per uttak.
- **Stikk kobles kun via styrestrømsskjema** — Stikk på **kraftkurs** vises på **enlinjeskjema**; styrestrømsskjema gjelder **bryterlogikk og spoler**, ikke grunnleggende stikk-parallellkobling.

#### 7. Huskeregel

Én kurs, flere grener på enlinje → **parallelt** · serie-stikk = unntak, ikke standard bolig.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Én B20, to stikk-symboler på samme gren → parallellkobling.
- **Ord som avslører riktig svar:** «parallelt», «samme kurs», «begge får spenning fra B20».
- **Distraktorer som ofte lurer:** Serie (julelys-logikk), eget vern per stikk, styreskjema for kraft.
- **Slik eliminerer du feil svar:** Steg 1: Hvor mange vern? Ett B20. Steg 2: Gren-struktur? Parallell. Steg 3: Strikk serie og styreskjema.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/elektriske-symboler` — Elektriske symboler  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L3  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K22

**Spørsmål:** **Trappelys** i blokk **lyser ikke**. **B16** står **inne**. Montøren har målt **230 V L–N** på kurs ved tavle. Enlinjeskjema viser kurs «Trappelys felles». Hvilket dokument bør han slå opp **neste**?

**Alternativer:**
- Plantegning for å finne trapp
- **Styrestrømsskjema / detaljkobling** — trappbrytere og trappautomat
- Prisliste for nye lamper
- Zs-tabell for kursen

#### 1. Riktig svar

**Styrestrømsskjema / detaljkobling** — trappbrytere og trappautomat

#### 2. Hvorfor riktig svar er riktig

Symptombildet er **klassisk kraft OK, styre feil**: B16 står inne, det er **230 V ved tavle** på kursen, men lampen lyser ikke. Enlinjeskjema bekrefter at kurs «Trappelys felles» **finnes og er spenningssatt** — neste steg er å finne **hvor strømveien brytes i styrelederen**. Trappelys styres av **trappbrytere og trappautomat** (endevender-logikk) — dette vises i **styrestrømsskjema** eller **detaljkobling**, ikke i enlinje alene. Bytte B16 uten diagnose er feil når vern og spenning allerede er OK.

#### 3. Hva konseptet betyr

**Kraft vs. styre** er L4-kjerne: enlinjeskjema viser **kurs, vern og hovedstrøm** til last; styrestrømsskjema viser **bryterkrets, trappautomat, spoler og kontakter** som **slår lasten av/på**. Når vern er inne og spenning finnes ved tavle, men last ikke virker, ligger feilen typisk **nedstrøms i styre** — brutt leder, defekt bryter, feil trappautomat eller løs kobling i trappesjakten.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren måler 230 V på B16 utgang — trappelys mørkt. Enlinje sier «Trappelys felles K11/B16». Han åpner **styrestrømsskjema** i tavlemappen: trappbryter etasje 1 og 3, trappautomat i sikringsskap. Han finner **defekt trappautomat** — bytter den, lys virker. B16 var aldri problemet; dokumentvalg styrte feilsøkingen.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Plantegning for å finne trapp» — plantegning hjelper **fysisk lokalisering**, men løser ikke **hvorfor kurs med spenning ikke lyser**. «Bytt B16» (implisitt i blind vern-bytte) når vern står inne og spenning er OK.

#### 6. Hvorfor de andre svarene er feil

- **Plantegning for å finne trapp** — Plantegning viser **hvor trappen er i bygget** — **ikke** bryterkobling, trappautomat eller styrelogikk for trappelys.
- **Prisliste for nye lamper** — Prisliste er **innkjøpsdokument** — gir **ingen** teknisk feilsøkingsinformasjon om styrekrets.
- **Zs-tabell for kursen** — Zs-beregning hører **jording-modulen** — brukes ved **verifikasjon av beskyttelsesmetode**, ikke ved valg av dokument for trappbryter-feilsøking.

#### 7. Huskeregel

Vern inne + spenning ved tavle + ingen lys → **styrestrømsskjema** · ikke bytt vern blindt.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Kraft OK (vern inne, 230 V) + last virker ikke → styre-dokument.
- **Ord som avslører riktig svar:** «trappbrytere», «trappautomat», «styrestrømsskjema», «detaljkobling».
- **Distraktorer som ofte lurer:** Plantegning (hvor ≠ hvorfor), Zs (feil modul), prisliste.
- **Slik eliminerer du feil svar:** Steg 1: Spenning ved tavle? Ja. Steg 2: Vern ute? Nei. Steg 3: Tenk styre → velg styreskjema.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/styrestromsskjema` — Styrestrømsskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K23

**Spørsmål:** Eier trykker **dørklokke** — **ingen lyd**. **Ringespole-kurs** har **intakt vern** og spenning ved tavle. Hva er mest sannsynlig fokus for feilsøking?

**Alternativer:**
- Bytt hoved-RCD for hele huset
- Dimensjoner **star-delta** for ringespole
- Regn **motorstrøm** for klokke
- **Styrekrets** — trykkknapp, ledning eller ringespole — **ikke** hovedstrøm-vern i tavle

#### 1. Riktig svar

**Styrekrets** — trykkknapp, ledning eller ringespole — **ikke** hovedstrøm-vern i tavle

#### 2. Hvorfor riktig svar er riktig

Dørklokke består av **trykkknapp (sender)** og **ringespole (mottaker)** koblet via **styreledere** — ofte lavspenning eller enkel 230 V styre avhengig av type. Oppgaven sier **intakt vern og spenning ved tavle** på ringespole-kurs — hovedstrøm til kursen er **OK**. Ingen lyd ved trykk peker mot **brudd eller feil i styreleder, knapp eller spole** — ikke hoved-RCD, star-delta eller motorstrøm. Dørklokke er **ikke motoranlegg** — industridistraktorer er utenfor pensum.

#### 3. Hva konseptet betyr

**Styrekrets for enkel funksjon** (dørklokke, ringeklokke) skiller **signal/aktivering** fra **kraftforsyning**. Enlinje kan vise at kurs finnes; feilsøking går **langs styreleder** fra tavle/koblingsboks til knapp og spole. Montøren sjekker **kontinuitet, kobling og komponent** — ikke dimensjonering av motor eller bytte av hoved-RCD uten grunn.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier trykker dørklokke — ingen lyd. Montøren bekrefter vern inne og spenning på ringespole-kurs i tavle. Han sporer **styreleder** fra koblingsboks til utendørs knapp og ringespole — finner **brudd i kabel** i vegg ved inngangsdør. Reparerer leder — klokke ringer. Hoved-RCD og star-delta var aldri relevant.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt hoved-RCD» ved **lokal funksjonsfeil** med OK vern — overdiagnostisering. «Star-delta» og «motorstrøm» høres faglig ut men er **motor-distraktorer** for enkel dørklokke.

#### 6. Hvorfor de andre svarene er feil

- **Bytt hoved-RCD for hele huset** — Vern er **intakt** og spenning finnes — **ingen grunn** til RCD-bytte for hele huset ved **lokal dørklokke-feil**.
- **Dimensjoner star-delta for ringespole** — Star-delta er **motorstart** — dørklokke har **ringespole**, ikke trefasemotor — **industridistraktor**.
- **Regn motorstrøm for klokke** — Dørklokke er **ikke motorlast** — motorstrømberegning er **irrelevant** og utenfor bolig/næring-pensum for denne oppgaven.

#### 7. Huskeregel

Dørklokke + vern OK + ingen lyd → **styrekrets** (knapp, leder, spole) · avvis motor/RCD-distraktorer.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Enkel funksjon + kraft OK → styrekomponenter.
- **Ord som avslører riktig svar:** «styrekrets», «trykkknapp», «ringespole», «ikke hovedstrøm-vern».
- **Distraktorer som ofte lurer:** Hoved-RCD, star-delta, motorstrøm (industri).
- **Slik eliminerer du feil svar:** Steg 1: Motor? Nei. Steg 2: Vern OK? Ja. Steg 3: Eliminer RCD/motor. Steg 4: Velg styrekrets.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/styrestromsskjema` — Styrestrømsskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K24

**Spørsmål:** To **trappbrytere** skal styre **ett trappelys** (trappelys-logikk). Hvilket dokument viser **bryterkoblingen** best?

**Alternativer:**
- **Styrestrømsskjema** / detaljkobling
- Enlinjeskjema alene
- Kursfortegnelse alene
- Samsvarserklæring

#### 1. Riktig svar

**Styrestrømsskjema** / detaljkobling

#### 2. Hvorfor riktig svar er riktig

**Trappelys-logikk** (to trappbrytere styrer ett lys) er **styrelogikk** — hvordan bryter A og B kobles for **endevender-funksjon** (slå av/på fra begge etasjer). Enlinjeskjema viser at kurs «Trappelys» **finnes** med vern og hovedstrøm — men **ikke** hvordan de to bryterne er koblet. **Styrestrømsskjema** eller **detaljkobling** viser **bryterkobling, trappautomat og lederforbindelser** — dette er riktig dokument for spørsmålet «hvordan trappbryter A og B kobles».

#### 3. Hva konseptet betyr

**Dokumentvalg-tabell L4:** Enlinje = kursoversikt · Styre = bryterlogikk · Koblingsskjema = klemmer · Kursfortegnelse = tabell · Samsvar = erklæring. Trappbryter-kobling er **typisk L4-innhold** — montøren må skille «finnes kursen» (enlinje) fra «hvordan styres den» (styreskjema).

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen skal feilsøke trappelys der én bryter ikke virker. Enlinje sier K11 Trappelys/B16 — det hjelper **kursidentitet**. Han slår opp **styrestrømsskjema**: ser at bryter etasje 2 er koblet feil til **felles leder** i stedet for trappautomat — retter kobling. Enlinje alene viste aldri bryterdetalj.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **Enlinjeskjema alene** — «det er jo trappelys på enlinje» — enlinje viser **kurs**, ikke **to-bryter-logikk**. Kursfortegnelse gir tabell, ikke koblingsskjema.

#### 6. Hvorfor de andre svarene er feil

- **Enlinjeskjema alene** — Enlinje viser **kurs og vern** — **ikke** detaljert **bryterkobling** for trappelys-logikk.
- **Kursfortegnelse alene** — Kursfortegnelse er **tabell** (nr, vern, kabel, rom) — **ingen** bryterdiagram eller trappautomat-kobling.
- **Samsvarserklæring** — Samsvarserklæring er **FEL-erklæring** om krav oppfylt — **ikke** teknisk tegning med bryterkobling.

#### 7. Huskeregel

Trappbryter-kobling → **styrestrømsskjema** · enlinje = kurs finnes, ikke hvordan brytere kobles.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Hvordan brytere kobles» → styre, ikke enlinje.
- **Ord som avslører riktig svar:** «styrestrømsskjema», «detaljkobling», «bryterkoblingen».
- **Distraktorer som ofte lurer:** Enlinje (kurs ≠ styre), kursfortegnelse (tabell), samsvar (erklæring).
- **Slik eliminerer du feil svar:** Steg 1: Bryterlogikk? Ja. Steg 2: Strikk enlinje og tabell. Steg 3: Velg styreskjema.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/styrestromsskjema` — Styrestrømsskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L4  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K25

**Spørsmål:** Eksamen: «Lys på **trapp** virker ikke. Vern står.» Ett svar er **«installer frekvensomformer»**. Hva er riktig vurdering av svaret?

**Alternativer:**
- Riktig — trapp trenger alltid VFD
- Riktig — star-delta er minimum
- Riktig — PLS er standard i bolig
- **Feil distraktor** — enkel bolig trappelys: **styre/bryter/trappautomat**, ikke motorstyring

#### 1. Riktig svar

**Feil distraktor** — enkel bolig trappelys: **styre/bryter/trappautomat**, ikke motorstyring

#### 2. Hvorfor riktig svar er riktig

Trappelys i **bolig/blokk** er **enkel belysning** styrt av **bryter, trappautomat eller trappelys-logikk** — ikke motor drevet med **frekvensomformer (VFD)**. «Installer frekvensomformer» er **industridistraktor** — høres teknisk ut, men er **utenfor ELE3030 bolig/næring-pensum** og løser ikke scenarioet «vern står, lys virker ikke» (typisk **styre-feil**). Riktig spor: **styrestrømsskjema**, trappautomat, bryter — modulgrense L4.

#### 3. Hva konseptet betyr

**Modulgrense** i Phase 2: avvis **motor/PLS/VFD/star-delta** i enkle bolig-scenarioer. Eksamen bruker **industrial-looking svar** for å teste om kandidaten holder seg til pensum. Trappelys + vern inne = tenk **styre**, ikke **motorstyring**.

#### 4. Praktisk eksempel fra elektrikerfaget

Kandidaten leser «trappelys virker ikke, vern står». Ett alternativ: «installer frekvensomformer» — hun eliminerer: «Dette er bolig trappelys, ikke motorpumpe.» Hun velger svar om **trappautomat eller styreskjema** — riktig modulforståelse.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Riktig — trapp trenger alltid VFD» eller «PLS er standard i bolig» — kandidater velger **«moderne» industri-svar** under tidspress uten å lese scenario (enkel bolig).

#### 6. Hvorfor de andre svarene er feil

- **Riktig — trapp trenger alltid VFD** — Trappelys i bolig er **belysning**, ikke **motor med hastighetsstyring** — VFD er **feil distraktor**.
- **Riktig — star-delta er minimum** — Star-delta er **motorstart** — **irrelevant** for trappelys i bolig.
- **Riktig — PLS er standard i bolig** — PLS er **industri/automasjon** — **ikke** standard for enkel trappelys i bolig-pensum.

#### 7. Huskeregel

Bolig trappelys → **styre/bryter/trappautomat** · avvis **VFD/PLS/star-delta**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Enkel bolig-scenario + motor/VFD/PLS-alternativ → eliminer.
- **Ord som avslører riktig svar:** «feil distraktor», «ikke motorstyring», «styre/bryter/trappautomat».
- **Distraktorer som ofte lurer:** VFD, star-delta, PLS (høres «proft» ut).
- **Slik eliminerer du feil svar:** Steg 1: Bolig trappelys? Ja. Steg 2: Motor? Nei. Steg 3: Eliminer VFD/PLS/star-delta. Steg 4: Velg feil distraktor-vurdering.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/styrestromsskjema` — Styrestrømsskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L4  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K26

**Spørsmål:** Hvilket spørsmål passer best til **enlinjeskjema** — ikke styrestrømsskjema?

**Alternativer:**
- «Hvordan trappbryter A og B kobles?»
- «Hvilken klemme får N på stikk 3?»
- «Hvilken spole aktiverer ringespolen?»
- **«Hvilke kurser finnes i tavle og hvilket vern beskytter dem?»**

#### 1. Riktig svar

**«Hvilke kurser finnes i tavle og hvilket vern beskytter dem?»**

#### 2. Hvorfor riktig svar er riktig

Enlinjeskjema er **oversiktstegning** for **kursoversikt og vern-hierarki** — inntak → hovedvern → RCD → gruppevern → kurser. Spørsmålet «hvilke kurser finnes og hvilket vern beskytter dem» er **kjernebruk** av enlinje. De andre spørsmålene handler om **bryterkobling** (styre), **klemmer** (koblingsskjema) eller **spole aktivering** (styre) — **ikke** enlinje.

#### 3. Hva konseptet betyr

**Dokumentvalg-tabell:** Enlinje = kurs og vern · Styre = bryter/spole · Koblingsskjema = klemmer · Kursfortegnelse = tabell. L4 lærer å **matche spørsmålstype med dokument** — dette er ren **dokumentvalg-oppgave** uten scenario.

#### 4. Praktisk eksempel fra elektrikerfaget

Ny montør i næringsbygg spør: «Hva finnes i tavle?» — ansvarlig peker på **enlinjeskjema**: «Her ser du alle kurser og vern.» Spør han «hvordan trappbryterne kobles», peker ansvarlig på **styreskjema** — ikke enlinje.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge «Hvordan trappbryter A og B kobles» fordi trappelys **nevnes ofte** — det er **styre**, ikke enlinje. «Hvilken klemme får N» = koblingsskjema.

#### 6. Hvorfor de andre svarene er feil

- **«Hvordan trappbryter A og B kobles?»** — Bryterkobling er **styrelogikk** — vises i **styrestrømsskjema**, ikke enlinjeskjema.
- **«Hvilken klemme får N på stikk 3?»** — Klemmedetalj er **koblingsskjema** — enlinje viser **ikke** individuelle klemmer.
- **«Hvilken spole aktiverer ringespolen?»** — Spole og aktivering er **styrekrets** — **styrestrømsskjema**, ikke enlinje.

#### 7. Huskeregel

Kurser + vern → **enlinje** · bryter/spole → **styre** · klemme → **koblingsskjema**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Passer best til enlinje» → kursoversikt/vern.
- **Ord som avslører riktig svar:** «hvilke kurser», «hvilket vern beskytter».
- **Distraktorer som ofte lurer:** Trappbryter, klemme, spole (styre/kobling).
- **Slik eliminerer du feil svar:** Steg 1: Kursoversikt? Velg kurser+vern. Steg 2: Strikk bryter, klemme, spole.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/styrestromsskjema` — Styrestrømsskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L4  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K27

**Spørsmål:** **Utelys** styres av **fotocelle** som **aktiverer kontaktor/spole** om kvelden. Enlinjeskjema viser kurs «Utebelysning / B16». Lyset kommer ikke på — vern står. Hvor leter montøren **etter skjema**?

**Alternativer:**
- Bare i **prisliste** for armatur
- **Styrestrømsskjema** — fotocelle, spole og kontakt — kraftkurs kan være OK
- Jordingsberegning Zs
- Iz-tabell for kabeldimensjon

#### 1. Riktig svar

**Styrestrømsskjema** — fotocelle, spole og kontakt — kraftkurs kan være OK

#### 2. Hvorfor riktig svar er riktig

Utelys med **fotocelle og kontaktor/spole** har **kraftkurs** (B16 på enlinje) og **styrelogikk** (fotocelle aktiverer spole → kontakt slutter kraft til armatur). Vern står inne — **kraftkurs er sannsynligvis OK**; lyset kommer ikke fordi **styre ikke aktiverer kontaktoren** (defekt fotocelle, spole, kontakt eller styreleder). **Styrestrømsskjema** viser fotocelle, spole, kontakt og kobling — riktig dokument etter enlinje bekreftet kurs.

#### 3. Hva konseptet betyr

**Kontaktor/spole** = klassisk **styre aktiverer kraft**. Enlinje bekrefter **kurs og vern**; styreskjema viser **hvordan fotocelle tenner spole om kvelden**. Zs og Iz hører **jording og vern-moduler** — dimensjonering, ikke feilsøk av fotocelle-logikk.

#### 4. Praktisk eksempel fra elektrikerfaget

Utelys virker ikke om kvelden — vern B16 inne. Montøren leser enlinje: Utebelysning/B16 OK. **Styrestrømsskjema** viser fotocelle → spole → kontakt. Han måler spole — **ingen aktivering**; bytter **defekt fotocelle**. Kraftkurs var aldri problemet.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** **Iz-tabell** eller **Zs** — dimensjoneringsverktøy når oppgaven er **dokumentvalg for fotocelle/kontaktor**. Prisliste gir ingen teknisk feilsøking.

#### 6. Hvorfor de andre svarene er feil

- **Bare i prisliste for armatur** — Prisliste er **innkjøp** — viser **ikke** fotocelle, spole eller kontaktorkobling.
- **Jordingsberegning Zs** — Zs hører **jording-modulen** — **ikke** dokument for styrelogikk ved fotocelle.
- **Iz-tabell for kabeldimensjon** — Iz og kabeldimensjon hører **vern-modulen** — **irrelevant** når vern står og spørsmålet er **hvor finne styreskjema**.

#### 7. Huskeregel

Fotocelle + kontaktor + vern inne → **styrestrømsskjema** · enlinje bekreftet kraft.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Kontaktor/spole + vern inne → styre-dokument.
- **Ord som avslører riktig svar:** «styrestrømsskjema», «fotocelle, spole og kontakt», «kraftkurs kan være OK».
- **Distraktorer som ofte lurer:** Prisliste, Zs, Iz (feil modul).
- **Slik eliminerer du feil svar:** Steg 1: Spole/kontaktor? Styre. Steg 2: Strikk dimensjonering. Steg 3: Velg styreskjema.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/styrestromsskjema` — Styrestrømsskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L4  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K28

**Spørsmål:** Lærlingen sier: «All **styrestrøm** i bolig er **24 V** — derfor trenger vi ikke lese styreskjema.» Hva er riktig?

**Alternativer:**
- **Feil** — mange enkle installasjoner har **230 V bryterstyrt** styre; styreskjema kan fortsatt være nødvendig
- Riktig — 24 V er alltid brukt i Norge
- Riktig — styre finnes bare i industri
- Riktig — enlinjeskjema erstatter alltid styre

#### 1. Riktig svar

**Feil** — mange enkle installasjoner har **230 V bryterstyrt** styre; styreskjema kan fortsatt være nødvendig

#### 2. Hvorfor riktig svar er riktig

Påstanden «all styrestrøm i bolig er 24 V» er **for snever**. Mange enkle boliginstallasjoner har **230 V bryterstyrt** styre — bryter i fase leder til lampe, trappautomat, enkel dørklokke osv. **SELV/PELV** (f.eks. 24 V) brukes i enkelte løsninger, men er **ikke universalregel** for all bolig. **Styreskjema** kan **fortsatt være nødvendig** for service — trappelys-logikk, fotocelle/kontaktor — uavhengig av spenningsnivå. Enlinje **erstatter ikke** styre-detaljer.

#### 3. Hva konseptet betyr

**Styrestrøm i bolig** varierer: **230 V direkte bryterstyring** er vanlig og enkel; **24 V/SELV** finnes i dørklokker, ringeanlegg og moderne løsninger med egne regler. L4 lærer at **styreskjema ikke er «valgfritt overalt»** — montøren leser det når **bryterlogikk, spole eller trappautomat** skal feilsøkes eller endres.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen nekter å lese styreskjema «fordi alt er 24 V». Montøren viser **trappelys** med **230 V trappautomat** i skap — feilsøking krever **styreskjema**. I annet prosjekt er dørklokke 8 V SELV — likevel finnes **detaljkobling** for knapp og spole. Generell påstand om 24 V alene er **feil**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «24 V er alltid brukt i Norge» — **absolutt påstand** som ignorerer **230 V bryterstyrt** standard. «Styre finnes bare i industri» — trappelys og fotocelle er bolig.

#### 6. Hvorfor de andre svarene er feil

- **Riktig — 24 V er alltid brukt i Norge** — **Feil** — **230 V bryterstyrt** styre er **svært vanlig** i enkel bolig — ikke «alltid 24 V».
- **Riktig — styre finnes bare i industri** — Bolig har **trappelys, dørklokke, fotocelle** — alt **styre** — **ikke** bare industri.
- **Riktig — enlinjeskjema erstatter alltid styre** — Enlinje viser **kraftkurs** — **erstatter ikke** bryterlogikk og trappautomat vist i **styreskjema**.

#### 7. Huskeregel

Bolig styre ≠ alltid 24 V · **230 V bryter** er vanlig · les **styreskjema** ved behov.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Absolutt påstand («all», «alltid», «bare industri») → ofte feil.
- **Ord som avslører riktig svar:** «230 V bryterstyrt», «styreskjema kan fortsatt være nødvendig», «feil».
- **Distraktorer som ofte lurer:** 24 V alltid, industri-bare, enlinje erstatter styre.
- **Slik eliminerer du feil svar:** Steg 1: Absolutt? Mistenkelig. Steg 2: 230 V bryter i bolig? Ja. Steg 3: Velg «feil»-alternativet.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/styrestromsskjema` — Styrestrømsskjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L4  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K29

**Spørsmål:** **RCD 1 står ut**. **Bad (B12)** og **vaskerom (B16)** er **spenningsløse** — vern kan stå **inne**. **Kjøkken virker**. Montøren har enlinjeskjema og kursfortegnelse tilgjengelig. Hva er **første steg**?

**Alternativer:**
- Bytt **RCD 1** umiddelbart
- Start med **stikk på kjøkken** — nærmest tavle
- **Les enlinje** — hvilke kurser **RCD 1** dekker; eliminer feil på felles gruppe før komponentbytte
- Megger **hele huset** uten plan

#### 1. Riktig svar

**Les enlinje** — hvilke kurser **RCD 1** dekker; eliminer feil på felles gruppe før komponentbytte

#### 2. Hvorfor riktig svar er riktig

**RCD 1 står ut** betyr at alle kurser **under den RCD-en** er deaktiverte — bad og vaskerom er spenningsløse selv om **gruppevern kan stå inne** (MCB håndtak inne betyr ikke at kurs har spenning når RCD er utløst). Kjøkken virker fordi det ligger **under annen RCD**. Første steg er **skjemaførst**: les enlinje for å bekrefte **hvilke kurser RCD 1 dekker**, og planlegg **eliminering** (f.eks. frakoble last) **før** RCD-bytte. Umiddelbar RCD-bytte uten diagnose er symptombehandling.

#### 3. Hva konseptet betyr

**Feilsøking med skjema L5** kombinerer **L1 RCD-hierarki** med **systematisk eliminasjon**. Enlinje avslører **felles RCD-gruppe** — feil på én kurs kan utløse RCD og gi **flere rom spenningsløse**. Montøren bruker skjema for å **forstå omfang** og **prioritere**, ikke hoppe til komponentbytte eller tilfeldig meggering.

#### 4. Praktisk eksempel fra elektrikerfaget

RCD 1 ut — bad og vaskerom mørkt, kjøkken OK. Montøren leser enlinje: RCD 1 dekker K3 Bad/B12 og K4 Vaskerom/B16. Han **frakobler vaskemaskin** på vaskerom (neste steg K34), slår inn RCD — holder. Skjemaet styrte **hvor** han skulle lete, ikke kjøkken «nærmest tavle».

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt RCD 1 umiddelbart» — RCD kan være **OK** og reagere på **jordfeil på last**. «Start med kjøkken» — kjøkken er **ikke** på RCD 1 når det **virker**. «Megger hele huset uten plan» — måling uten skjemagrunnlag.

#### 6. Hvorfor de andre svarene er feil

- **Bytt RCD 1 umiddelbart** — RCD utløses av **jordfeil/lekkasje** — bytte uten å **identifisere og eliminere feil last** gir **samme utløsning** igjen.
- **Start med stikk på kjøkken — nærmest tavle** — Kjøkken **virker** og er sannsynligvis **under annen RCD** — **irrelevant** for RCD 1-feilsøking.
- **Megger hele huset uten plan** — Meggering uten **skjemabasert plan** er **ineffektivt** og kan **mislede** — måling-prosedyre krever **vitende hvilke kurser** som hører sammen (måling-modul).

#### 7. Huskeregel

RCD ut + flere kurser ute → **les enlinje** (hva dekker RCD?) · eliminer før bytte.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** RCD ut + delvis hus OK → les hierarki på enlinje.
- **Ord som avslører riktig svar:** «les enlinje», «RCD 1 dekker», «eliminer feil», «før komponentbytte».
- **Distraktorer som ofte lurer:** Bytt RCD, kjøkken (virker), megger uten plan.
- **Slik eliminerer du feil svar:** Steg 1: Delvis OK? Les RCD-gruppe. Steg 2: Strikk RCD-bytte og kjøkken. Steg 3: Velg les enlinje.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/feilsoking-skjema` — Feilsøking ved hjelp av skjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K30

**Spørsmål:** **Hele huset er mørkt** — ingen kurser virker. Eier antar «bad-RCD er defekt». Montøren finner **hovedvern/inntak står ut** på enlinjeskjema. Hvor starter feilsøkingen **logisk**?

**Alternativer:**
- Bytt **30 mA RCD på bad** først
- **Hoved/inntak på enlinje** — start **øverst** i hierarki, ikke nederst på bad
- Plantegning for soverom
- Regn **selektivitet** mellom B16 og B20

#### 1. Riktig svar

**Hoved/inntak på enlinje** — start **øverst** i hierarki, ikke nederst på bad

#### 2. Hvorfor riktig svar er riktig

**Hele huset mørkt** = **bredt symptom** — noe **øverst i hierarkiet** er avspente. Enlinjeskjema viser **hovedvern/inntak står ut** — det forklarer **alle kurser ute**. Feilsøking starter **øverst**: hovedvern, inntak, eventuell hovedsikring — **ikke** bad-RCD nederst i hierarkiet. Eiers antagelse om «bad-RCD» stemmer ikke med **total mørke** og **hovedvern ut** på skjema.

#### 3. Hva konseptet betyr

**Hierarkisk feilsøking L5:** Symptom **bredde** bestemmer **startpunkt**. Hovedvern ut → alt ute. Enkelt RCD ut → **delvis** ute. Montøren leser enlinje **top-down** — ikke hoppe til romnivå (bad) når **hele anlegget** er berørt.

#### 4. Praktisk eksempel fra elektrikerfaget

Hele huset mørkt — eier sier «bad-RCD». Montøren åpner enlinje: **hovedbryter står ut**. Han resetter hovedvern — det **løser ut igjen** → leter etter **kortslutning eller overlast før hovedvern**, ikke bytter bad-RCD. Skjemaet ga **riktig startnivå**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt 30 mA RCD på bad» — **lokal løsning** på **globalt symptom**. Selektivitetsberegning når oppgaven er **hierarki og dokumentlesing**.

#### 6. Hvorfor de andre svarene er feil

- **Bytt 30 mA RCD på bad først** — **Hele huset** mørkt peker **ikke** mot **isolert bad-RCD** — start **øverst** i hierarki.
- **Plantegning for soverom** — Plantegning hjelper **romplassering** — **løser ikke** hvorfor **alt** er avspente når **hovedvern står ut**.
- **Regn selektivitet mellom B16 og B20** — Selektivitet er **vern-dimensjonering** — **irrelevant** når **hovedvern/inntak** er problemet.

#### 7. Huskeregel

Alt ute → start **øverst** (hoved/inntak) · delvis ute → les **RCD/gruppe**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Hele huset» + hovedvern ut → top-down.
- **Ord som avslører riktig svar:** «hoved/inntak», «øverst i hierarki», «ikke nederst på bad».
- **Distraktorer som ofte lurer:** Bad-RCD, plantegning, selektivitet.
- **Slik eliminerer du feil svar:** Steg 1: Alt ute? Ja. Steg 2: Hovedvern? Sjekk først. Steg 3: Strikk bad-RCD.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/feilsoking-skjema` — Feilsøking ved hjelp av skjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K31

**Spørsmål:** I **soverom** virker **taklampe**, men **stikk** er døde. **Ett fysisk rom**. Montøren slår opp enlinjeskjema. Hva er riktig **antagelse**?

**Alternativer:**
- Samme vern må alltid dekke lys og stikk i samme rom
- Plantegning viser hvilket vern som skal av
- **Lys og stikk kan være separate kurser** — les enlinje for **to vern**, ikke én
- Må alltid bytte RCD

#### 1. Riktig svar

**Lys og stikk kan være separate kurser** — les enlinje for **to vern**, ikke én

#### 2. Hvorfor riktig svar er riktig

**Ett rom, to symptomer** (lampe OK, stikk død) tyder på **to ulike kurser** — typisk **belysning og stikk splittet** i bolig selv i samme rom. Enlinjeskjema viser ofte «Soverom belysning» = K8/B10 og «Soverom stikk» = K9/B16 under **ulike vern eller RCD**. Montøren skal **ikke anta felles vern** — han leser enlinje for **to kursidentiteter** og identifiserer **stikk-kursen** spesifikt.

#### 3. Hva konseptet betyr

**Logisk kurs vs. fysisk rom** — enlinje viser **elektrisk logikk**, ikke romgrenser. K01/K05 lærte det samme for kjøkken. L5 bruker symptomet **delvis funksjon i rom** til å **avlede splittet kurs** før fysisk feilsøking.

#### 4. Praktisk eksempel fra elektrikerfaget

Soverom: taklampe lyser, stikk død. Montøren leser enlinje — **K9 Soverom stikk/B16** står ut, **K8 Belysning/B10** inne. Han jobber mot **B16**, ikke belysningsvernet. Hadde han antatt «ett vern per rom», hadde han slått av feil kurs.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Samme vern må alltid dekke lys og stikk» — **romlogikk** feil. «Plantegning viser vern» — plantegning viser **hvor**, ikke **hvilken kurs**.

#### 6. Hvorfor de andre svarene er feil

- **Samme vern må alltid dekke lys og stikk i samme rom** — Bolig **splitter ofte** belysning og stikk — **ikke** alltid samme vern per rom.
- **Plantegning viser hvilket vern som skal av** — Plantegning viser **plassering** — **ikke** vernidentitet — bruk **enlinje**.
- **Må alltid bytte RCD** — Symptom (stikk død, lys OK) peker mot **gruppevern/kurs**, ikke **automatisk RCD-bytte** uten diagnose.

#### 7. Huskeregel

Lys OK + stikk død i samme rom → **to kurser** · les enlinje for **stikk-vern**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Delvis funksjon i rom → splittet kurs.
- **Ord som avslører riktig svar:** «separate kurser», «to vern», «les enlinje».
- **Distraktorer som ofte lurer:** Samme vern per rom, plantegning, RCD-bytte.
- **Slik eliminerer du feil svar:** Steg 1: Delvis OK? Tenk to kurser. Steg 2: Strikk plantegning. Steg 3: Velg separate kurser.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/feilsoking-skjema` — Feilsøking ved hjelp av skjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K32

**Spørsmål:** Montøren skal feilsøke **død kurs** uten å ha sett skjema. Kollegaen sier: «Bare bytt vernet — det står jo ut.» Dokumentasjon ligger i **tavlemappen**. Hva bør montøren gjøre?

**Alternativer:**
- **Slå opp enlinje/kursfortegnelse først** — bekreft riktig kurs og hierarki; unngå å bytte feil vern eller overse felles RCD-problem
- Bytt vern uten skjema — raskere
- Skjema **erstatter** spenningsprøver — ikke mål
- Kun plantegning er nødvendig

#### 1. Riktig svar

**Slå opp enlinje/kursfortegnelse først** — bekreft riktig kurs og hierarki; unngå å bytte feil vern eller overse felles RCD-problem

#### 2. Hvorfor riktig svar er riktig

Dokumentasjon i **tavlemappen** skal brukes **før** handling. Enlinje og kursfortegnelse gir **kursidentitet, vern-hierarki og RCD-grupper** — montøren unngår å bytte **feil vern**, overse at **RCD** er egentlig problem, eller jobbe på **nabo-kurs**. «Bytt vern fordi det står ut» uten skjema er **symptombehandling** — typisk feltfeil i L5/L6 top 10. Skjema **supplerer** måling/FSE — **erstatter ikke** spenningsprøver.

#### 3. Hva konseptet betyr

**Skjemaførst-feilsøking** reduserer **feil kurs, feil diagnose og unødvendig komponentbytte**. K05 krever **sporbar og forsvarlig** arbeid — les det som finnes **før** fysisk inngrep. Hastighet uten skjema koster ofte **dobbelt arbeid** og **sikkerhetsrisiko**.

#### 4. Praktisk eksempel fra elektrikerfaget

Vern står ut — kollega sier «bytt den». Montøren leser enlinje: vernet tilhører **K4**, men **RCD 1** står også ut — feilen er **jordfeil på vaskerom**, ikke defekt B16. Bytte B16 alene hadde **ikke løst** problemet. Skjema først sparte feilbytte.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt vern uten skjema — raskere» — appellerer til **hast**, ignorerer **dokumentasjon tilgjengelig**. «Skjema erstatter spenningsprøver» — **farlig misforståelse** av FSE.

#### 6. Hvorfor de andre svarene er feil

- **Bytt vern uten skjema — raskere** — **Raskere** kan gi **feil vern, oversett RCD-problem** og **bryte K05** — dokumentasjon finnes i tavlemappen.
- **Skjema erstatter spenningsprøver — ikke mål** — Skjema viser **hva du skal slå av** — **ikke** at det er trygt uten **spenningsprøver** etter avspenning (FSE).
- **Kun plantegning er nødvendig** — Plantegning gir **ikke** kurs/vern-hierarki — **utilstrekkelig** for død kurs.

#### 7. Huskeregel

Tavlemappen finnes → **enlinje/kursfortegnelse først** · skjema + måling, ikke skjema **eller** måling alene feil.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Dokumentasjon i tavlemappen» + «bytt vern» distraktor → les skjema først.
- **Ord som avslører riktig svar:** «slå opp enlinje/kursfortegnelse», «bekreft riktig kurs», «unngå feil vern».
- **Distraktorer som ofte lurer:** Bytt uten skjema, skjema erstatter måling, plantegning alene.
- **Slik eliminerer du feil svar:** Steg 1: Dokument finnes? Les det. Steg 2: Strikk «raskere uten skjema». Steg 3: Velg slå opp først.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/feilsoking-skjema` — Feilsøking ved hjelp av skjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K33

**Spørsmål:** Hvilken påstand om **skjema og måling** er riktig?

**Alternativer:**
- Skjema gjør **spenningsprøver unødvendige**
- **Skjema først** (finn kurs/vern) → **avspenning og måling** etterpå — skjema og måling **supplerer** hverandre
- Skjema **erstatter** FSE
- Måling uten skjema er alltid best når dokument finnes

#### 1. Riktig svar

**Skjema først** (finn kurs/vern) → **avspenning og måling** etterpå — skjema og måling **supplerer** hverandre

#### 2. Hvorfor riktig svar er riktig

**Skjema og måling har ulike roller**: skjema viser **hvilken kurs og vern** som skal avspennes og hva som hører sammen i hierarkiet; **måling og spenningsprøver** (FSE) bekrefter at det er **trygt å arbeide**. Rekkefølgen er **skjemaførst → avspenning → spenningsprøver/måling** — de **supplerer** hverandre. Skjema **gjør ikke** spenningsprøver unødvendige og **erstatter ikke** FSE.

#### 3. Hva konseptet betyr

**Modulgrense L5 vs. måling-modul:** Kretsskjema-modulen lærer **dokumentbruk og logikk**; måling-modulen eier **prosedyrer**. Kandidaten må forstå **kombinasjonen** — ikke velge «enten skjema eller måling» eller tro skjema alene er nok for sikkerhet.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren leser enlinje — finner K6/B16 for garasje. Han slår av B16 og **låser**. Før han rører klemme: **spenningsprøver** — bekrefter spenningsløs. Skjema ga **riktig vern**; måling ga **sikkerhet**. Hoppet han over spenningsprøver, brøt han FSE selv med «riktig» skjema.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Skjema gjør spenningsprøver unødvendige» — **farlig** og **feil**. «Måling uten skjema alltid best når dokument finnes» — ignorerer **tilgjengelig dokumentasjon**.

#### 6. Hvorfor de andre svarene er feil

- **Skjema gjør spenningsprøver unødvendige** — **Feil og farlig** — FSE krever **verifisering** etter avspenning — skjema **erstatter ikke** spenningsprøver.
- **Skjema erstatter FSE** — FSE er **lov og sikkerhetskrav** — skjema er **teknisk hjelpemiddel** — **kan ikke erstatte** FSE.
- **Måling uten skjema er alltid best når dokument finnes** — Når **dokument finnes**, skal det **brukes først** — deretter måling — **ikke** hoppe over skjema.

#### 7. Huskeregel

**Skjema først** → avspenning → **spenningsprøver/måling** · supplerer, erstatter ikke.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Skjema og måling» → supplerer, rekkefølge.
- **Ord som avslører riktig svar:** «skjema først», «supplerer», «avspenning og måling etterpå».
- **Distraktorer som ofte lurer:** Spenningsprøver unødvendige, erstatter FSE, måling uten skjema alltid best.
- **Slik eliminerer du feil svar:** Steg 1: Erstatter? Nei → strikk unødvendig/FSE-erstatning. Steg 2: Velg supplerer-rekkefølge.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/feilsoking-skjema` — Feilsøking ved hjelp av skjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K34

**Spørsmål:** **RCD 1 står ut** (Bad + vaskerom). **Kursfortegnelse** viser **vaskemaskin på vaskerom-kurs**. Montøren **frakobler maskin**, slår inn **RCD 1** — den **holder**. Hva er riktig **neste steg**?

**Alternativer:**
- Bytt RCD 1 — den er defekt
- **Feil sannsynligvis på maskin eller stikk** — dokumenter funn; deretter **måling/reparasjon** på aktuell kurs (måling-modul)
- Oppdater bare muntlig til eier — papir unødvendig
- Ignorer skjema — maskin var tilfeldig

#### 1. Riktig svar

**Feil sannsynligvis på maskin eller stikk** — dokumenter funn; deretter **måling/reparasjon** på aktuell kurs (måling-modul)

#### 2. Hvorfor riktig svar er riktig

**Skjemabasert eliminasjon** fungerte: kursfortegnelse + enlinje viste **vaskemaskin på vaskerom-kurs** under RCD 1. Frakobling → RCD **holder** = **sterk indikasjon** på jordfeil i **maskin eller tilhørende stikk**, ikke defekt RCD. Neste steg: **dokumentere funn** (K05), deretter **måling/reparasjon** på aktuell kurs — målemetode hører måling-modul, men **diagnose via skjema** testes her.

#### 3. Hva konseptet betyr

**Eliminasjonsmetode L5:** Koble fra dokumentert last → test vern → konkluder. Montøren skal **ikke** bytte RCD når den **holder etter eliminasjon**, og **ikke** ignorere at skjema+kursfortegnelse **ledet** til riktig test. **Dokumentasjon av funn** er del av faglig arbeid — ikke bare muntlig til eier.

#### 4. Praktisk eksempel fra elektrikerfaget

RCD 1 ut — montøren leser kursfortegnelse, frakobler vaskemaskin, RCD holder. Han **noterer i serviceprotokoll**: «Jordfeil eliminert ved frakobling vaskemaskin K4.» Eier får **anbefaling reparasjon/måling** av maskin og stikk — RCD byttes ikke unødvendig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt RCD 1 — defekt» når RCD **holder etter frakobling** — RCD gjorde **jobben**. «Ignorer skjema — tilfeldig» — eliminasjon var **planlagt** via dokumentasjon.

#### 6. Hvorfor de andre svarene er feil

- **Bytt RCD 1 — den er defekt** — RCD **holder** etter frakobling av last — **RCD er sannsynligvis OK** — feil på **maskin/stikk**.
- **Oppdater bare muntlig til eier — papir unødvendig** — K05 krever **dokumentert funn** ved service — **muntlig alene** er **ufullstendig**.
- **Ignorer skjema — maskin var tilfeldig** — Frakobling var **bevisst** basert på **kursfortegnelse** — **ikke** tilfeldig — skjema **styrte** eliminasjonen.

#### 7. Huskeregel

RCD holder etter frakobling dokumentert last → feil på **last** · dokumenter · mål/reparer.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Eliminering vellykket → feil på last, dokumenter, reparer.
- **Ord som avslører riktig svar:** «maskin eller stikk», «dokumenter funn», «måling/reparasjon».
- **Distraktorer som ofte lurer:** Bytt RCD, muntlig alene, ignorer skjema.
- **Slik eliminerer du feil svar:** Steg 1: RCD holder? Ikke bytt RCD. Steg 2: Dokumenter. Steg 3: Velg maskin/stikk.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/feilsoking-skjema` — Feilsøking ved hjelp av skjema  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L5  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K35

**Spørsmål:** Eksamen: «**Hvilken påstand om dokumentasjon er FEIL?**» Fire alternativer. Hvilket svar **møter du mest sannsynlig** som riktig (dvs. den **feil** påstanden)?

**Alternativer:**
- Enlinjeskjema viser **elektrisk kursoversikt**
- Kursfortegnelse er **tabell** med vern og kabel
- Plantegning viser **fysisk plassering**
- **«Samsvarserklæring viser detaljert kobling klemme for klemme»**

#### 1. Riktig svar

**«Samsvarserklæring viser detaljert kobling klemme for klemme»**

#### 2. Hvorfor riktig svar er riktig

Oppgaven er **type 6 — finn feil påstand**. Samsvarserklæring er **FEL-erklæring** om at installasjonen oppfyller krav — den er **ikke** teknisk tegning med **klemme-for-klemme-kobling**. Detaljert kobling ligger i **koblingsskjema** og suppleres av enlinje/kursfortegnelse. De tre andre påstandene er **korrekte** beskrivelser av dokumenttyper — derfor er samsvar-påstanden den **feil** som skal velges som riktig svar (fordi oppgaven spør om FEIL påstand).

#### 3. Hva konseptet betyr

**Dokumenttype-skill L6** tester at kandidaten skiller **erklæring** (samsvar) fra **tegning** (enlinje, kobling, plantegning) og **tabell** (kursfortegnelse). Klassisk eksamensoppgave — les **hva hvert dokument inneholder**, ikke bare at «alt er papir».

#### 4. Praktisk eksempel fra elektrikerfaget

Eier spør: «Kan jeg se hvordan stikk er koblet?» Montøren viser **koblingsskjema** — ikke samsvarserklæring. Samsvar sier **at** anlegget er forskriftsmessig — **ikke hvordan** hver klemme er koblet. Eksamen tester samme skille.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge en av de **korrekte** påstandene (enlinje, kursfortegnelse, plantegning) fordi de «høres riktige ut» — oppgaven spør om **FEIL** påstand, ikke **riktig**.

#### 6. Hvorfor de andre svarene er feil

- **Enlinjeskjema viser elektrisk kursoversikt** — Dette er **korrekt** påstand — **ikke** svaret når oppgaven spør om **FEIL** påstand.
- **Kursfortegnelse er tabell med vern og kabel** — Dette er **korrekt** — kursfortegnelse **er** tabelloppslag — **ikke** den feil påstanden.
- **Plantegning viser fysisk plassering** — Dette er **korrekt** — plantegning = **hvor** i bygget — **ikke** feil påstand i denne oppgaven.

#### 7. Huskeregel

Samsvar = **erklæring** · kobling klemme-for-klemme = **koblingsskjema** · «finn FEIL» = velg den som **ikke** stemmer.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Hvilken påstand er FEIL» → eliminer korrekte, velg feil.
- **Ord som avslører riktig svar:** «samsvarserklæring», «klemme for klemme» — feil kombinasjon.
- **Distraktorer som ofte lurer:** Korrekte påstander om enlinje/plantegning (ser riktige ut).
- **Slik eliminerer du feil svar:** Steg 1: FEIL påstand? Ja. Steg 2: Samsvar = erklæring, ikke kobling. Steg 3: Velg samsvar/klemme-påstanden.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/tegning-eksamen` — Eksamensoppgaver og typiske feil  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L6  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K36

**Spørsmål:** Sensor spør: «Oppgaven handler om **hvilket dokument** montøren skal bruke.» Kandidaten vurderer alternativene. Hvilket svar er **typisk distraktor** som skal **elimineres først**?

**Alternativer:**
- Enlinjeskjema
- Koblingsskjema
- **Jordingsmotstand Zs** — når spørsmålet er **dokumenttype/tegning**
- Styrestrømsskjema

#### 1. Riktig svar

**Jordingsmotstand Zs** — når spørsmålet er **dokumenttype/tegning**

#### 2. Hvorfor riktig svar er riktig

Oppgaven handler om **dokumenttype/tegning** — hvilket **skjema** montøren skal bruke. **Jordingsmotstand Zs** er **beregning/måling** fra **jording-modulen** — ikke et **installasjonstegning-dokument**. L6 sjekkliste steg 4: **eliminer feil modul** først. Enlinje, koblingsskjema og styrestrømsskjema er **alle gyldige tegningstyper** i kretsskjema-pensum — Zs er **ikke** dokumentvalg for «hvilken tegning».

#### 3. Hva konseptet betyr

**Modulgrense L6** — kandidaten må skille **tegning** (kretsskjema-modul) fra **beregning** (jording, vern, måling). Zs, jordelektrode, TN/TT-dybde hører **annen modul**. Ved dokumentoppgaver: eliminer **beregning/måling**-svar **først**.

#### 4. Praktisk eksempel fra elektrikerfaget

Eksamen: «Hvilket dokument for kursidentitet?» Kandidaten ser **Zs** som alternativ — eliminerer umiddelbart: «Zs er jording-beregning, ikke tegning.» Hun velger mellom enlinje, kobling og styre etter **spørsmålstype**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge **enlinjeskjema** som «distraktor» — det er **ofte riktig svar**, ikke distraktor. Zs **høres faglig** ut og lurer kandidater som ikke sjekker **modul**.

#### 6. Hvorfor de andre svarene er feil

- **Enlinjeskjema** — Dette er **gyldig tegning** i kretsskjema-modulen — **ikke** typisk distraktor ved dokumentoppgaver — kan være **riktig svar**.
- **Koblingsskjema** — Gyldig **tegningstype** for klemmedetalj — **ikke** feil modul-distraktor som Zs.
- **Styrestrømsskjema** — Gyldig **tegning** for bryterlogikk — **innenfor** kretsskjema-pensum — **ikke** elimineres som Zs.

#### 7. Huskeregel

Dokumentoppgave → eliminer **Zs/beregning/måling** først · deretter velg riktig **tegningstype**.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Hvilket dokument» → tenk tegning · Zs = feil modul.
- **Ord som avslører riktig svar:** «Jordingsmotstand Zs», «dokumenttype/tegning», «elimineres først».
- **Distraktorer som ofte lurer:** Zs høres faglig · enlinje er ofte riktig, ikke distraktor.
- **Slik eliminerer du feil svar:** Steg 1: Tegning eller beregning? Steg 2: Zs → eliminer. Steg 3: Velg Zs som distraktor.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/tegning-eksamen` — Eksamensoppgaver og typiske feil  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L6  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K37

**Spørsmål:** Oppgave: «Montøren trenger **oversikt over vern og kurser** i nytt næringsbygg.» Kandidaten velger **plantegning** fordi «det er en tegning». Hva er feilen?

**Alternativer:**
- Plantegning er **alltid riktig** for alt
- Enlinjeskjema viser romplassering
- **Plantegning viser hvor** — ikke **elektrisk hierarki**; velg **enlinjeskjema**
- Prisoverslag er bedre

#### 1. Riktig svar

**Plantegning viser hvor** — ikke **elektrisk hierarki**; velg **enlinjeskjema**

#### 2. Hvorfor riktig svar er riktig

**Top 10 feil #1 L6:** «Tegning = kretsskjema» — kandidaten velger **plantegning** fordi det er **en tegning**, men oppgaven spør om **oversikt over vern og kurser** = **elektrisk hierarki**. Dette er **enlinjeskjema** sitt formål. Plantegning viser **hvor** stikk og armaturer sitter i bygget — **ikke** inntak → vern → kurs-struktur. Feilen er **impulssvar under tidspress** uten å lese **spørsmålstype**.

#### 3. Hva konseptet betyr

**Spørsmålstype først L6-sjekkliste:** Kursoversikt/vern → enlinje · Plassering → plantegning · Klemme → koblingsskjema. «Det er en tegning» er **utilstrekkelig** — må velge **riktig tegningstype**.

#### 4. Praktisk eksempel fra elektrikerfaget

Ny montør i næringsbygg får plantegning fra arkitekt — ser stikk tegnet inn, men **ingen vern**. Han ber om **enlinjeskjema** fra installatør — der ser han alle kurser og B-vern. Plantegning alene ga **ikke** tavleoversikt.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Plantegning er alltid riktig for alt» — **absolutt påstand**. «Enlinjeskjema viser romplassering» — **omvendt** feil (enlinje = elektrisk, ikke rom).

#### 6. Hvorfor de andre svarene er feil

- **Plantegning er alltid riktig for alt** — Plantegning er **riktig for plassering** — **ikke** for **vern og kursoversikt** — **for bred** påstand.
- **Enlinjeskjema viser romplassering** — Enlinje viser **elektrisk hierarki** — **ikke** primært romplassering — **feil** dokumentbeskrivelse.
- **Prisoverslag er bedre** — Prisoverslag er **økonomi** — **ingen** teknisk kursoversikt — **irrelevant**.

#### 7. Huskeregel

Vern og kurser → **enlinjeskjema** · «det er en tegning» ≠ riktig tegning.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Vern og kurser» + plantegning distraktor → enlinje.
- **Ord som avslører riktig svar:** «elektrisk hierarki», «plantegning viser hvor», «velg enlinjeskjema».
- **Distraktorer som ofte lurer:** Plantegning (tegning ≠ kretsskjema), prisoverslag.
- **Slik eliminerer du feil svar:** Steg 1: Vern/kurser? Enlinje. Steg 2: Strikk plantegning. Steg 3: Velg plantegning-feilen.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/tegning-eksamen` — Eksamensoppgaver og typiske feil  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L6  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K38

**Spørsmål:** Hvilket tema hører **primært** til en **annen modul** — ikke kretsskjemaer?

**Alternativer:**
- Enlinjeskjema vs. plantegning
- **B/C/D-karakteristikk og In/Iz-valg**
- Symbol for RCD
- Kursfortegnelse ved overlevering

#### 1. Riktig svar

**B/C/D-karakteristikk og In/Iz-valg**

#### 2. Hvorfor riktig svar er riktig

**Vern-selektivitet og dimensjonering** — B/C/D-karakteristikk, In (vern mærkestrøm) og Iz (ledertålig strøm) — eies av **vern-modulen**. Kretsskjema-modulen kan **lese In på tegning** og forstå **symbol for MCB/RCD**, men **dimensjonere og velge karakteristikk** er **utenfor** kretsskjema-pensum. Modulgrense-tabell L6.

#### 3. Hva konseptet betyr

**Modulinndeling ELE3030** — kandidaten må vite **hva kretsskjema dekker** (tegningstyper, dokumentvalg, symbollesing) vs. **vern** (dimensjonering) vs. **jording** (Zs). K38 er ren **modulgrense-oppgave**.

#### 4. Praktisk eksempel fra elektrikerfaget

Lærlingen spør: «Skal jeg regne Iz for B16 på enlinje?» — lærer: «Enlinje **viser** B16 — **dimensjonering** gjør du i vern-modulen. Her lærer du **lese** tegningen.» Eksamen tester samme grense.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** Velge **symbol for RCD** — det **hører til L3** kretsskjema. In/Iz **høres også faglig ut** — riktig svar for **annen modul**.

#### 6. Hvorfor de andre svarene er feil

- **Enlinjeskjema vs. plantegning** — Dette er **kjerne** kretsskjema-modulen — **ikke** annen modul.
- **Symbol for RCD** — **Symbolforståelse L3** — **innenfor** kretsskjema-pensum.
- **Kursfortegnelse ved overlevering** — **Dokumentasjon L2** — **innenfor** kretsskjema-modulen.

#### 7. Huskeregel

In/Iz, B/C/D-karakteristikk → **vern-modul** · kretsskjema = **lese tegning**, ikke dimensjonere.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Annen modul» → vern, jording, måling — ikke tegning.
- **Ord som avslører riktig svar:** «B/C/D-karakteristikk», «In/Iz-valg».
- **Distraktorer som ofte lurer:** Enlinje vs plantegning (innenfor pensum), RCD-symbol (L3).
- **Slik eliminerer du feil svar:** Steg 1: Dimensjonering? Vern-modul. Steg 2: Velg In/Iz/karakteristikk.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/tegning-eksamen` — Eksamensoppgaver og typiske feil  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L6  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K39

**Spørsmål:** Montøren fant **løs klemme** på kurs identifisert via enlinje. Han strammet og **målte OK**. Eier takker — montøren kjører videre uten papir. Hva mangler **faglig**?

**Alternativer:**
- Ingenting — feil er fikset
- Bytt alltid hoved-RCD etter reparasjon
- Tegn ny **plantegning** for huset
- **Dokumenter reparasjon og verifikasjon** — serviceprotokoll / oppdater merking ved behov (K05, FEL § 12)

#### 1. Riktig svar

**Dokumenter reparasjon og verifikasjon** — serviceprotokoll / oppdater merking ved behov (K05, FEL § 12)

#### 2. Hvorfor riktig svar er riktig

Feil **funnet og utbedret** + **målt OK** er **ikke ferdig faglig** uten **dokumentasjon**. K05 og FEL § 12 krever **sporbarhet**: serviceprotokoll, notat om funn (løs klemme), verifikasjon og ev. **oppdatert merking/dokumentasjon** ved behov. Enlinje **identifiserte kurs** — reparasjon og måling **verifiserte** — **papir** fullfører **L5/L6-kjeden**. Kjøre videre uten papir er **ufullstendig faglig arbeid**.

#### 3. Hva konseptet betyr

**Skjema + reparasjon + måling + dokumentasjon** — fire ledd i service. Kretsskjema-modulen stopper ikke ved «det virker» — **dokumentasjonsplikt** testes. Verifikasjonsdetaljer (hvilken måling) hører måling/NEK-moduler — her: **plikten til å dokumentere**.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren strammer løs klemme på K4/B20 identifisert via enlinje — måler OK. Han fyller **serviceprotokoll**: dato, kurs, funn, tiltak, måleresultat. Eier har **spor** ved neste service. Uten protokoll: «Hva ble gjort i fjor?» — **ukjent**.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Ingenting — feil er fikset» — **symptom løst ≠ faglig ferdig**. «Bytt hoved-RCD» — **unødvendig** etter løs klemme.

#### 6. Hvorfor de andre svarene er feil

- **Ingenting — feil er fikset** — **Feil funnet ≠ ferdig** uten **dokumentert reparasjon og verifikasjon** (K05).
- **Bytt alltid hoved-RCD etter reparasjon** — **Ingen generell regel** om RCD-bytte etter **løs klemme** — **symptombehandling** uten grunn.
- **Tegn ny plantegning for huset** — Plantegning **endres ikke** ved **løs klemme i tavle** — **irrelevant** dokumentasjon her.

#### 7. Huskeregel

Reparert + målt OK → **dokumenter** (serviceprotokoll) · ikke kjør videre uten papir.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** «Kjører videre uten papir» → dokumentasjon mangler.
- **Ord som avslører riktig svar:** «dokumenter reparasjon», «serviceprotokoll», «K05», «FEL § 12».
- **Distraktorer som ofte lurer:** Ingenting mangler, bytt RCD, ny plantegning.
- **Slik eliminerer du feil svar:** Steg 1: Fikset? Ja. Steg 2: Dokumentert? Nei → velg dokumenter.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/tegning-eksamen` — Eksamensoppgaver og typiske feil  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L6  
**Kompetansemål:** K05  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)

---
### Spørsmål K40

**Spørsmål:** Eksamenssammensatt oppgave: «**Ingen lys i trapp**, vern **inne**, **230 V ved tavle** på kurs. Hva er **beste kombinasjon** av dokument og handling?»

**Alternativer:**
- **Styrestrømsskjema** → feilsøk bryter/trappautomat — **ikke** bytt vern blindt
- Plantegning → finn trapp → ferdig
- Bytt B16 → alltid løser trapp
- Regn Zs → deretter jordelektrode

#### 1. Riktig svar

**Styrestrømsskjema** → feilsøk bryter/trappautomat — **ikke** bytt vern blindt

#### 2. Hvorfor riktig svar er riktig

**Sammensatt L6-scenario** kombinerer **symptom + dokument + handling**. Trappelys mørkt, **vern inne**, **230 V ved tavle** = **kraft OK, styre feil** (L4/L5). Riktig kombinasjon: **styrestrømsskjema** for bryter/trappautomat, **feilsøk styre** — **ikke** bytt vern blindt. Plantegning finner **trapp** fysisk, løser ikke **hvorfor** lys ikke lyser. Zs/jordelektrode = **jording-modul** — irrelevant. «Bytt B16» = symptombehandling når vern og spenning er OK.

#### 3. Hva konseptet betyr

L6 **top 10** og **sammensatte oppgaver** tester **hele kjeden**: les symptom → velg dokument → riktig handling. K40 binder **L4 styre** med **L5 feilsøking** og **L6 eksamensstrategi** — eliminer feil modul og feil handling.

#### 4. Praktisk eksempel fra elektrikerfaget

Trappelys ute — B16 inne, 230 V ved tavle. Montøren åpner **styrestrømsskjema**, finner **defekt trappautomat**, bytter den — lys OK. Hadde han byttet B16 eller bare funnet trappen på plantegning, hadde han **kastet tid** og komponenter.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Bytt B16 — alltid løser trapp» — **absolutt påstand** ignorert **230 V ved tavle**. «Plantegning → ferdig» — **lokalisering ≠ reparasjon**. Zs/jordelektrode — **feil modul**.

#### 6. Hvorfor de andre svarene er feil

- **Plantegning → finn trapp → ferdig** — Plantegning **lokaliserer trapp** — **løser ikke** trappelys-feil når **spenning finnes** — **ufullstendig** handling.
- **Bytt B16 → alltid løser trapp** — Vern **inne** og **230 V ved tavle** — **B16 er sannsynligvis OK** — blindt vern-bytte er **feil**.
- **Regn Zs → deretter jordelektrode** — Zs og jordelektrode hører **jording-modulen** — **irrelevant** for trappelys med **OK spenning ved tavle**.

#### 7. Huskeregel

Trapp + vern inne + 230 V → **styreskjema + feilsøk styre** · eliminer vern-bytte og jording.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Sammensatt: symptom (kraft OK) + beste dokument+handling.
- **Ord som avslører riktig svar:** «styrestrømsskjema», «bryter/trappautomat», «ikke bytt vern blindt».
- **Distraktorer som ofte lurer:** Plantegning ferdig, bytt B16, Zs/jordelektrode.
- **Slik eliminerer du feil svar:** Steg 1: 230 V + vern inne? Styre. Steg 2: Strikk vern-bytte og Zs. Steg 3: Velg styreskjema + feilsøk.

#### 9. Kobling til teori-leksjon

**Leksjon:** `kretsskjemaer-symboler/tegning-eksamen` — Eksamensoppgaver og typiske feil  
**Utvidet teori:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) § L6  
**Kompetansemål:** K08  
**Quiz-kilde:** [QUIZ_DRAFT_KRETSSKJEMA.md](./QUIZ_DRAFT_KRETSSKJEMA.md)
