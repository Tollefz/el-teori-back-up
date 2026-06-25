# El-Teori — Quiz-utkast Kretsskjemaer og dokumentasjon (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Kretsskjemaer Quiz Production  
**Status:** `DRAFT` — klar for review  
**Kilde:** [THEORY_KRETSSKJEMA_PHASE2.md](./THEORY_KRETSSKJEMA_PHASE2.md) v1.0.1 · [THEORY_KRETSSKJEMA_CORRECTIONS.md](./THEORY_KRETSSKJEMA_CORRECTIONS.md)

**Omfang:** 6 leksjoner × variabel fordeling = **40 spørsmål**

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 7 | `enlinjeskjema` |
| L2 | 7 | `kursfortegnelse-dokumentasjon` |
| L3 | 7 | `elektriske-symboler` |
| L4 | 7 | `styrestromsskjema` |
| L5 | 6 | `feilsoking-skjema` |
| L6 | 6 | `tegning-eksamen` |

**Modul-ID:** `kretsskjemaer-symboler`  
**Leksjon-ID:** `kretsskjemaer-symboler/{lesson_slug}`

**Statistikk:** 28 situasjonsbaserte spørsmål (70 %) · 12 anvendte spørsmål · **K05** = 20 · **K08** = 20  
**Fasitfordeling:** A = 10 · B = 10 · C = 10 · D = 10

**Modulgrense:** Ingen motorstyring · PLS · star-delta · Zs-beregning · Iz-tabell · multimeter/megger-prosedyre · FEL/NEK-hierarki-dybde — henvises til andre moduler. Unngår Phase 1 `kretsskjema-grunnlag` Q17–20-stems (generell skjemadefinisjon).

---

## L1 — Enlinjeskjema

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

### Spørsmål K01 *(scenario)*

Eier melder **ingen strøm på kjøkkenstikk**. Montøren åpner tavle — **tre gruppevern står ut**. Han slår opp **enlinjeskjema**: «Kjøkken stikk» = **K4 / B20** under **RCD 1**; «Kjøkken belysning» = **K5 / B16** under **RCD 2**. Hva er riktig **første faglige handling** med skjemaet?

A) Slå av **K5 / B16** — det er også kjøkken  
B) **Identifiser og bekreft K4 / B20** — vernet som hører til stikk-kursen, ikke nabo-kursen  
C) Bytt **RCD 1** — flere vern står ut  
D) Bruk **plantegning** for å finne hvor stikket sitter

**Riktig svar:** B

**Forklaring:** Skjemaet brukes til **kursidentitet**: K4/B20 er stikk-kursen. Vern som allerede står ut er avspente — montøren skal **identifisere riktig vern**, ikke slå av feil kurs. Plantegning viser **hvor**, ikke **hvilken kurs**.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

---

### Spørsmål K02 *(scenario)*

Montøren skal planlegge **utvidelse av gruppefordeling** og må vite **hvilke kurser som finnes**, **vern-hierarki** og **hovedstrømvei** fra inntak. Eier har **plantegning**, **kursfortegnelse** og **enlinjeskjema**. Hvilket dokument er **primært** for elektrisk kursoversikt?

A) **Enlinjeskjema**  
B) Plantegning  
C) Prisoverslag fra entreprenør  
D) Intern HMS-sjekkliste

**Riktig svar:** A

**Forklaring:** **Enlinjeskjema** viser **elektrisk logikk**: inntak → vern → kurser. Plantegning viser **plassering i bygg**. Kursfortegnelse **supplerer** med tabell — enlinje er primær grafisk oversikt.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

---

### Spørsmål K03 *(scenario)*

Lærlingen sammenligner tavle og enlinjeskjema: **B16 for «Bad»** står **fysisk til høyre** for **B20 for «Kjøkken»**, men på tegningen er rekkefølgen **omvendt**. Elektrisk hierarki stemmer ellers. Hva er riktig?

A) Tavlen er feil — rekkefølge skal alltid følge tegningen venstre–høyre  
B) Enlinjeskjema er ugyldig når rekkefølge avviker  
C) **Elektrisk logikk og kursidentitet** på tegning er det viktige — fysisk rekkefølge på skinne **matcher ikke alltid** papiret  
D) Montøren må tegne nytt skjema før service

**Riktig svar:** C

**Forklaring:** Enlinje viser **hierarki og kobling**, ikke nødvendigvis **fysisk plassering** på vern-skinne. Ved tvil: **merking, kursfortegnelse og måling** — ikke anta at venstre–høyre på papir = tavle.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

---

### Spørsmål K04 *(anvendt)*

Montøren skal finne **hvilken klemme N og PE** skal på for **nytt stikk** — detaljert kobling mellom komponenter. Hvilket dokument slår han opp?

A) Enlinjeskjema alene  
B) Kursfortegnelse alene  
C) Samsvarserklæring  
D) **Koblingsskjema**

**Riktig svar:** D

**Forklaring:** **Enlinjeskjema** = oversikt per kurs. **Klemmedetalj** (N/PE på riktig klemme) ligger i **koblingsskjema**. Dette er Phase 2-dybde — ikke generell «hva er et skjema» (Phase 1).

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

---

### Spørsmål K05 *(scenario)*

Enlinjeskjema viser: **RCD 1 (30 mA)** beskytter **K3 Bad / B16** og **K4 Vaskerom / B16**. **RCD 2** dekker kjøkken og stue. **RCD 1 står ut**. Hva kan montøren **konkludere fra skjemaet**?

A) Kun **Bad** er berørt — vaskerom har eget RCD  
B) **Bad og vaskerom** tilhører samme RCD-gruppe og er **spenningsløse** — kjøkken/stue kan fortsatt ha strøm  
C) Alle kurser i huset er ute  
D) **B16 på Bad** har løst ut — RCD er uendret

**Riktig svar:** B

**Forklaring:** Enlinje viser **hva RCD dekker**. RCD ut → alle kurser **under** den RCD-en er deaktiverte. MCB kan stå **inne** selv om kurs er spenningsløse — les **hierarki**, ikke bare «håndtak ut».

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

---

### Spørsmål K06 *(scenario)*

Service på **garasjekurs**: merking på vern er **falmet og uleselig**. Eier vet bare «det er garasjen». Montøren har **kursfortegnelse** og **enlinjeskjema** i tavlemappen. Hva er riktig rekkefølge?

A) **Slå opp kursnavn «Garasje»** i kursfortegnelse/enlinje → identifiser **kursnr. og vern** → bekreft mot merking/tavle før avspenning  
B) Slå av **nederste vern** i tavlen — garasje er ofte sist  
C) Måle alle kurser med multimeter uten skjema  
D) Be eier tegne **ny plantegning** først

**Riktig svar:** A

**Forklaring:** **Kursidentifikasjon** via dokumentasjon før handling. Kursfortegnelse + enlinje kobler **romnavn → vern**. Måling kommer **etter** riktig kurs er funnet (måling-modul).

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

---

### Spørsmål K07 *(anvendt)*

Hvilken påstand om **enlinjeskjema og kursfortegnelse** er riktig?

A) Enlinjeskjema **erstatter** kursfortegnelse fullt ut  
B) Kursfortegnelse **erstatter** behovet for enlinjeskjema  
C) De **supplerer** hverandre — grafisk oversikt og tabelloppslag  
D) Bare **samsvarserklæring** trengs ved overlevering

**Riktig svar:** C

**Forklaring:** **Enlinje** = hierarki og hovedstrøm. **Kursfortegnelse** = rask tabell (nr, vern, kabel, rom). **Samsvarserklæring** er **eget** FEL-dokument — ikke erstatning for teknisk tegning.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/enlinjeskjema`

---

## L2 — Kursfortegnelse og dokumentasjon

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

### Spørsmål K08 *(scenario)*

Ved overlevering av **nytt bad** har eier **signert samsvarserklæring**, men **mangler kursfortegnelse og enlinjeskjema**. Montøren sier: «Samsvar er det viktigste — resten finner neste montør.» Hva er riktig?

A) Montøren har rett — samsvarserklæring dekker alt  
B) **Kursfortegnelse alene** holder hvis merking i tavle er OK  
C) Plantegning **erstatter** kursfortegnelse for bad  
D) **Ufullstendig pakke** — eier trenger **teknisk kursoversikt** (enlinje + kursfortegnelse) for service og sikkerhet, ikke bare samsvarserklæring

**Riktig svar:** D

**Forklaring:** **Samsvarserklæring** = erklæring om krav oppfylt. **Kursfortegnelse + enlinje** = **teknisk innhold** montøren trenger i felt. K05/K08 krever **sporbar dokumentasjon** — ikke minimum «ett ark». (NEK-modulen eier FEL-hierarki-dybde.)

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

---

### Spørsmål K09 *(scenario)*

Montøren feilsøker **stue-stikk**. Merking på vern i tavle: **«K2 Stue»**. **Kursfortegnelse** sier **K2 = Kjøkken / B20**. Enlinjeskjema stemmer med **kursfortegnelsen**. Hva er mest sannsynlig?

A) Kursfortegnelsen er alltid feil når merking avviker  
B) **Merking i tavle følger ikke dokumentasjon** — oppdater merking eller dokumentasjon før service; ikke gjett kurs  
C) Stue og kjøkken er alltid samme kurs  
D) Slå av **alle vern** i tavlen

**Riktig svar:** B

**Forklaring:** **Merking i tavle** skal **matche** kursfortegnelse og enlinje. Avvik = **dokumentasjonsfeil** eller feil merking — farlig ved avspenning. Dette er **praktisk K05-dokumentasjon**, ikke NEK tabelloppslag.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

---

### Spørsmål K10 *(anvendt)*

Hvilket dokument er typisk en **tabell** med kolonner for **kursnr., kursnavn, vern, kabeltype og rom**?

A) **Kursfortegnelse**  
B) Samsvarserklæring  
C) Plantegning  
D) Arbeidstidsliste

**Riktig svar:** A

**Forklaring:** **Kursfortegnelse** = tabelloppslag. **Enlinjeskjema** = grafisk. **Plantegning** = fysisk plassering. Skiller dokument**type**, ikke FEL § 12-hierarki (NEK-modul).

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

---

### Spørsmål K11 *(scenario)*

Montøren har lagt **ny kurs til garasje** med **B16** og oppdatert **kobling i tavle**. Eier spør om papirer er i orden. Hva **må** være oppdatert i dokumentasjonspakken?

A) Kun kvittering fra materialhandelen  
B) Bare muntlig «alt OK» til eier  
C) **Enlinjeskjema, kursfortegnelse og merking i tavle** — konsistent med nytt kurs «Garasje»  
D) Kun **intern HMS-sjekkliste** i bedriften

**Riktig svar:** C

**Forklaring:** Ved **endring** skal **teknisk dokumentasjon** og **fysisk merking** følge anlegget. Målerapport og revidert samsvar kan kreves ved omfang — minimum er **sporbar kobling** kurs ↔ vern.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

---

### Spørsmål K12 *(anvendt)*

Hva er **målerapport / verifikasjonsprotokoll** primært?

A) Erstatning for enlinjeskjema  
B) Plantegning over rom  
C) Prisoverslag  
D) **Dokumentasjon av måleresultater** etter kontroll — bevis på verifikasjon, ikke kursoversikt

**Riktig svar:** D

**Forklaring:** **Målerapport** = **resultater** (isolasjon, RCD-test, kontinuitet). **Enlinje/kursfortegnelse** = **hva som er bygget**. Ulike roller i pakken — detaljer i måling-modulen.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

---

### Spørsmål K13 *(scenario)*

Ansvarlig montør overleverer **intern bedrifts-sjekkliste** (HMS) som eneste papir til eier etter **totalrenovering av el-anlegg**. Eier skal bruke dokumentasjonen ved **fremtidig service**. Hva mangler?

A) Ingenting — internkontroll er nok for eier  
B) **FEL-relevant dokumentasjonspakke** til eier: bl.a. enlinje, kursfortegnelse, samsvarserklæring — intern HMS **erstatter ikke** installasjonstegning  
C) Bare plantegning fra arkitekt  
D) Zs-beregning for hele anlegget

**Riktig svar:** B

**Forklaring:** **Internkontroll** (bedrift) ≠ **overleveringsdokumentasjon** (eier). Kretsskjema-modulen fokuserer på **tegningstyper og praktisk pakke** — NEK-modulen eier **FEL § 12 vs § 10**-hierarki.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

---

### Spørsmål K14 *(scenario)*

Arkitekt har sendt **plantegning** med stikk og lamper tegnet inn i **soverom**. Montøren skal **verifisere hvilket vern** som beskytter soverom-kursen. Hvilket dokument trenger han?

A) **Enlinjeskjema** (ev. supplert med kursfortegnelse)  
B) Plantegning alene  
C) Jordingsberegning Zs  
D) Vern-tabell In/Iz for B-karakteristikk

**Riktig svar:** A

**Forklaring:** Plantegning svarer på **hvor** — ikke **hvilken kurs/vern**. **Enlinje + kursfortegnelse** for kursidentitet. Zs og Iz hører **jording** og **vern** — modulgrense.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/kursfortegnelse-dokumentasjon`

---

## L3 — Elektriske symboler

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

### Spørsmål K15 *(scenario)*

På eldre koblingsskjema ser symbolet ut som **automatsikring**, men det står **«30 mA»** og **«RCD»** i notat. Montøren skal bestille erstatningskomponent. Hva bestiller han?

A) B16 MCB uten jordfeilfunksjon  
B) Hovedsikring gG  
C) **Jordfeilautomat (RCD)** — les **funksjon og merking**, ikke bare ikonform  
D) PLS-modul

**Riktig svar:** C

**Forklaring:** Eldre tegninger kan ha **avvikende symbol**. **30 mA + RCD** = jordfeilvern — ikke overstrømsvern alene. **MCB ≠ RCD** (symbolforståelse, ikke verndimensjonering).

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

---

### Spørsmål K16 *(anvendt)*

To ledere **krysser** på tegningen **uten nodeprikk** (punkt). Hva betyr det normalt i koblingsskjema?

A) Ledere er **alltid** koblet ved kryss  
B) Det er alltid **PE-forbindelse**  
C) **Parallell kurs** er opprettet  
D) **Ingen elektrisk forbindelse** ved krysset — kobling krever **nodeprikk** eller tydelig T

**Riktig svar:** D

**Forklaring:** **Nodeprikk** = felles punkt. Kryss **uten** prikk = ofte **ikke koblet** — klassisk eksamensfelle. Phase 1 introduserte strømvei; Phase 2 tester **tegningslesing**.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

---

### Spørsmål K17 *(scenario)*

Koblingsskjema viser: **L → bryter → lampe → N**, **PE** direkte til lampe. Bryteren står **åpen**. Hva skjer med lampen?

A) **Lampen får ikke strøm** — bryter i serie bryter strømveien  
B) Lampen lyser via PE  
C) Lampen lyser — N leder strøm forbi bryter  
D) Vern i tavle må stå ut for at lampen slukker

**Riktig svar:** A

**Forklaring:** **Serie** bryter–lampe: åpen bryter = brutt strømvei. Phase 1 Q19 handlet om **plassering i L** — her testes **lesing av symbolrekke** på tegning.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

---

### Spørsmål K18 *(scenario)*

Montøren bytter komponent i tavle etter skjema. Han tar **MCB** fra hylla fordi symbolet «så likt ut», men kursen skal ha **RCD-beskyttelse** ifølge enlinje. Hva var feilen?

A) Enlinjeskjema trengs aldri ved komponentbytte  
B) **Forvekslet MCB- og RCD-symbol/funksjon** — ulike vern med ulike formål  
C) Han skulle regnet **Ib** først  
D) Han skulle målt **Zs** før bytte

**Riktig svar:** B

**Forklaring:** **Symbolforståelse** i praksis — feil komponent gir feil beskyttelse. Ib/Zs hører **vern/jording** — ikke denne modulen.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

---

### Spørsmål K19 *(anvendt)*

Hvorfor skal **PE** være med på koblingsskjema for **klasse I-stikk**?

A) PE er valgfritt i bolig  
B) PE er **reserve fase** ved høy last  
C) **PE gir feilstrømvei** til jord — skal kobles til jordterminal, **ikke** byttes med N  
D) PE erstatter RCD

**Riktig svar:** C

**Forklaring:** **Symbol L/N/PE** på tegning — montøren skal **ikke** koble N på PE-klemme. Dyp **jordingsmotstand/Zs** hører jording-modulen; her: **symbol → riktig klemme**.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

---

### Spørsmål K20 *(scenario)*

Eksamen viser **bolig-scenario** med symboler for **stikk, lampe og bryter**. Ett svaralternativ viser **motorstarter / star-delta**. Hva gjør kandidaten?

A) Velger motorstarter — garasje har ofte motor  
B) Velger **PLS-trinn** — moderne bolig  
C) Velger **frekvensomformer**  
D) **Avviser industridistraktor** — oppgaven er enkel bolig/næring, ikke motorstyring

**Riktig svar:** D

**Forklaring:** Modulscope: **ELE3030 bolig/næring** — motor, PLS, star-delta er **distraktorer**. Symboloppgaven handler om **stikk/lampe/bryter**.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

---

### Spørsmål K21 *(anvendt)*

Enlinjeskjema viser **én kurs B20** som grener til **to stikk** i stua. Hvordan er stikkene koblet elektrisk?

A) **Parallelt** på samme kurs — begge får spenning fra B20  
B) Serie — det andre stikket virker bare når første er i bruk  
C) Hvert stikk har eget hovedvern på enlinje  
D) Stikk kobles kun via styrestrømsskjema

**Riktig svar:** A

**Forklaring:** **Parallell** = vanlig for flere uttak på **samme kurs**. Serie ville gi uvanlig spenningsdeling mellom stikk. Les **enlinje-gren**, ikke romstørrelse.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/elektriske-symboler`

---

## L4 — Styrestrømsskjema

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

### Spørsmål K22 *(scenario)*

**Trappelys** i blokk **lyser ikke**. **B16** står **inne**. Montøren har målt **230 V L–N** på kurs ved tavle. Enlinjeskjema viser kurs «Trappelys felles». Hvilket dokument bør han slå opp **neste**?

A) Plantegning for å finne trapp  
B) **Styrestrømsskjema / detaljkobling** — trappbrytere og trappautomat  
C) Prisliste for nye lamper  
D) Zs-tabell for kursen

**Riktig svar:** B

**Forklaring:** **Vern inne + spenning ved tavle + ingen lys** → tenk **styre** (bryter, trappautomat, brudd i styreleder) — ikke bytt B16 blindt. Måling av punkter hører måling-modul — **dokumentvalg** testes her.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

---

### Spørsmål K23 *(scenario)*

Eier trykker **dørklokke** — **ingen lyd**. **Ringespole-kurs** har **intakt vern** og spenning ved tavle. Hva er mest sannsynlig fokus for feilsøking?

A) Bytt hoved-RCD for hele huset  
B) Dimensjoner **star-delta** for ringespole  
C) Regn **motorstrøm** for klokke  
D) **Styrekrets** — trykkknapp, ledning eller ringespole — **ikke** hovedstrøm-vern i tavle

**Riktig svar:** D

**Forklaring:** **Kraft = enlinje/vern OK**. **Styre = signal til ringespole**. Ingen motor-dimensjonering — symbolnivå dørklokke (L4). Unngår motor/PLS-distraktorer.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

---

### Spørsmål K24 *(anvendt)*

To **trappbrytere** skal styre **ett trappelys** (trappelys-logikk). Hvilket dokument viser **bryterkoblingen** best?

A) **Styrestrømsskjema** / detaljkobling  
B) Enlinjeskjema alene  
C) Kursfortegnelse alene  
D) Samsvarserklæring

**Riktig svar:** A

**Forklaring:** **Enlinje** viser at kurs «Trappelys» finnes — **styrelogikk** (to brytere) ligger i **styrestrømsskjema**. Skille **kraft vs. styre** er L4-kjerne.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

---

### Spørsmål K25 *(scenario)*

Eksamen: «Lys på **trapp** virker ikke. Vern står.» Ett svar er **«installer frekvensomformer»**. Hva er riktig vurdering av svaret?

A) Riktig — trapp trenger alltid VFD  
B) Riktig — star-delta er minimum  
C) Riktig — PLS er standard i bolig  
D) **Feil distraktor** — enkel bolig trappelys: **styre/bryter/trappautomat**, ikke motorstyring

**Riktig svar:** D

**Forklaring:** **Modulgrense L4:** avvis **motor/PLS/VFD** i bolig-trapp-scenario. Riktig spor: **styrestrømsskjema** og enkel logikk.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

---

### Spørsmål K26 *(anvendt)*

Hvilket spørsmål passer best til **enlinjeskjema** — ikke styrestrømsskjema?

A) «Hvordan trappbryter A og B kobles?»  
B) «Hvilken klemme får N på stikk 3?»  
C) «Hvilken spole aktiverer ringespolen?»  
D) **«Hvilke kurser finnes i tavle og hvilket vern beskytter dem?»**

**Riktig svar:** D

**Forklaring:** **Enlinje** = kursoversikt og vern. **Styre** = bryterlogikk/spole. **Koblingsskjema** = klemmer. Dokumentvalg-tabell fra L4.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

---

### Spørsmål K27 *(scenario)*

**Utelys** styres av **fotocelle** som **aktiverer kontaktor/spole** om kvelden. Enlinjeskjema viser kurs «Utebelysning / B16». Lyset kommer ikke på — vern står. Hvor leter montøren **etter skjema**?

A) Bare i **prisliste** for armatur  
B) **Styrestrømsskjema** — fotocelle, spole og kontakt — kraftkurs kan være OK  
C) Jordingsberegning Zs  
D) Iz-tabell for kabeldimensjon

**Riktig svar:** B

**Forklaring:** **Kontaktor/spole** = styre aktiverer kraft. Enlinje bekrefter **kurs og vern** — **styrelogikk** for fotocelle i styreskjema. Ikke dimensjonering (vern-modul).

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

---

### Spørsmål K28 *(anvendt)*

Lærlingen sier: «All **styrestrøm** i bolig er **24 V** — derfor trenger vi ikke lese styreskjema.» Hva er riktig?

A) **Feil** — mange enkle installasjoner har **230 V bryterstyrt** styre; styreskjema kan fortsatt være nødvendig  
B) Riktig — 24 V er alltid brukt i Norge  
C) Riktig — styre finnes bare i industri  
D) Riktig — enlinjeskjema erstatter alltid styre

**Riktig svar:** A

**Forklaring:** **230 V styre** (bryter i fase) er vanlig i enkel bolig. SELV/PELV har egne regler — oversikt på ELE3030. **Styreskjema** kan være **nødvendig for service** — ikke «valgfritt overalt».

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/styrestromsskjema`

---

## L5 — Feilsøking ved hjelp av skjema

**Leksjon-ID:** `kretsskjemaer-symboler/feilsoking-skjema`

### Spørsmål K29 *(scenario)*

**RCD 1 står ut**. **Bad (B12)** og **vaskerom (B16)** er **spenningsløse** — vern kan stå **inne**. **Kjøkken virker**. Montøren har enlinjeskjema og kursfortegnelse tilgjengelig. Hva er **første steg**?

A) Bytt **RCD 1** umiddelbart  
B) Start med **stikk på kjøkken** — nærmest tavle  
C) **Les enlinje** — hvilke kurser **RCD 1** dekker; eliminer feil på felles gruppe før komponentbytte  
D) Megger **hele huset** uten plan

**Riktig svar:** C

**Forklaring:** **Skjemaførst:** RCD ut + flere kurser spenningsløse → les **hva RCD dekker** (L1/L5). Eliminasjon (f.eks. frakoble last) **før** RCD-bytte. Megger-prosedyre = måling-modul.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/feilsoking-skjema`

---

### Spørsmål K30 *(scenario)*

**Hele huset er mørkt** — ingen kurser virker. Eier antar «bad-RCD er defekt». Montøren finner **hovedvern/inntak står ut** på enlinjeskjema. Hvor starter feilsøkingen **logisk**?

A) Bytt **30 mA RCD på bad** først  
B) **Hoved/inntak på enlinje** — start **øverst** i hierarki, ikke nederst på bad  
C) Plantegning for soverom  
D) Regn **selektivitet** mellom B16 og B20

**Riktig svar:** B

**Forklaring:** **Symptom bredde** → **hierarki øverst**. Hovedvern ut = ikke start på stikk/RCD-gruppe nederst. Selektivitetsberegning = vern-modul.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/feilsoking-skjema`

---

### Spørsmål K31 *(scenario)*

I **soverom** virker **taklampe**, men **stikk** er døde. **Ett fysisk rom**. Montøren slår opp enlinjeskjema. Hva er riktig **antagelse**?

A) Samme vern må alltid dekke lys og stikk i samme rom  
B) Plantegning viser hvilket vern som skal av  
C) **Lys og stikk kan være separate kurser** — les enlinje for **to vern**, ikke én  
D) Må alltid bytte RCD

**Riktig svar:** C

**Forklaring:** **Enlinje** avslører **logiske kurser** — belysning og stikk er ofte **splittet**. Ikke anta felles vern. Neste: identifiser **stikk-kurs** spesifikt.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/feilsoking-skjema`

---

### Spørsmål K32 *(scenario)*

Montøren skal feilsøke **død kurs** uten å ha sett skjema. Kollegaen sier: «Bare bytt vernet — det står jo ut.» Dokumentasjon ligger i **tavlemappen**. Hva bør montøren gjøre?

A) **Slå opp enlinje/kursfortegnelse først** — bekreft riktig kurs og hierarki; unngå å bytte feil vern eller overse felles RCD-problem  
B) Bytt vern uten skjema — raskere  
C) Skjema **erstatter** spenningsprøver — ikke mål  
D) Kun plantegning er nødvendig

**Riktig svar:** A

**Forklaring:** **Skjema reduserer feil kurs og feil diagnose** — erstatter **ikke** måling/FSE. Symptombehandling (bytt vern) uten skjema = typisk feltfeil (L5/L6 top 10).

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/feilsoking-skjema`

---

### Spørsmål K33 *(anvendt)*

Hvilken påstand om **skjema og måling** er riktig?

A) Skjema gjør **spenningsprøver unødvendige**  
B) **Skjema først** (finn kurs/vern) → **avspenning og måling** etterpå — skjema og måling **supplerer** hverandre  
C) Skjema **erstatter** FSE  
D) Måling uten skjema er alltid best når dokument finnes

**Riktig svar:** B

**Forklaring:** **Skjemaførst, måling etter** (modulgrense mot måling-modul). Skjema viser **hva du skal slå av** — ikke at det er trygt å røre ledere uten **spenningsprøver**.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/feilsoking-skjema`

---

### Spørsmål K34 *(scenario)*

**RCD 1 står ut** (Bad + vaskerom). **Kursfortegnelse** viser **vaskemaskin på vaskerom-kurs**. Montøren **frakobler maskin**, slår inn **RCD 1** — den **holder**. Hva er riktig **neste steg**?

A) Bytt RCD 1 — den er defekt  
B) **Feil sannsynligvis på maskin eller stikk** — dokumenter funn; deretter **måling/reparasjon** på aktuell kurs (måling-modul)  
C) Oppdater bare muntlig til eier — papir unødvendig  
D) Ignorer skjema — maskin var tilfeldig

**Riktig svar:** B

**Forklaring:** **Skjemabasert eliminasjon:** kursfortegnelse + enlinje → frakoble dokumentert last → test RCD. Funn skal **dokumenteres** (K05). Målemetode hører måling-modul — **diagnose via skjema** testes her.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/feilsoking-skjema`

---

## L6 — Eksamensoppgaver og typiske feil

**Leksjon-ID:** `kretsskjemaer-symboler/tegning-eksamen`

### Spørsmål K35 *(scenario)*

Eksamen: «**Hvilken påstand om dokumentasjon er FEIL?**» Fire alternativer. Hvilket svar **møter du mest sannsynlig** som riktig (dvs. den **feil** påstanden)?

A) Enlinjeskjema viser **elektrisk kursoversikt**  
B) Kursfortegnelse er **tabell** med vern og kabel  
C) Plantegning viser **fysisk plassering**  
D) **«Samsvarserklæring viser detaljert kobling klemme for klemme»**

**Riktig svar:** D

**Forklaring:** **Type 6 — feil påstand:** samsvarserklæring = **erklæring**, ikke tegning. Enlinje/kobling = **teknisk innhold**. Klassisk L6-oppgave — skiller **dokumenttype**.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/tegning-eksamen`

---

### Spørsmål K36 *(scenario)*

Sensor spør: «Oppgaven handler om **hvilket dokument** montøren skal bruke.» Kandidaten vurderer alternativene. Hvilket svar er **typisk distraktor** som skal **elimineres først**?

A) Enlinjeskjema  
B) Koblingsskjema  
C) **Jordingsmotstand Zs** — når spørsmålet er **dokumenttype/tegning**  
D) Styrestrømsskjema

**Riktig svar:** C

**Forklaring:** **Modulgrense L6:** Zs, jordelektrode, TN/TT-dybde = **jording-modul**. Oppgave om **tegning** → eliminer **beregning/måling**-svar. Sjekkliste steg 4: eliminer feil modul.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/tegning-eksamen`

---

### Spørsmål K37 *(scenario)*

Oppgave: «Montøren trenger **oversikt over vern og kurser** i nytt næringsbygg.» Kandidaten velger **plantegning** fordi «det er en tegning». Hva er feilen?

A) Plantegning er **alltid riktig** for alt  
B) Enlinjeskjema viser romplassering  
C) **Plantegning viser hvor** — ikke **elektrisk hierarki**; velg **enlinjeskjema**  
D) Prisoverslag er bedre

**Riktig svar:** C

**Forklaring:** **Top 10 feil #1:** plantegning ≠ kretsskjema. **Impulssvar** under tidspress — L6 sjekkliste: **spørsmålstype først**.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/tegning-eksamen`

---

### Spørsmål K38 *(anvendt)*

Hvilket tema hører **primært** til en **annen modul** — ikke kretsskjemaer?

A) Enlinjeskjema vs. plantegning  
B) **B/C/D-karakteristikk og In/Iz-valg**  
C) Symbol for RCD  
D) Kursfortegnelse ved overlevering

**Riktig svar:** B

**Forklaring:** **Vern-selektivitet** eier In, Iz, karakteristikk. Kretsskjema kan **lese In på tegning** — ikke **dimensjonere** vern. Modulgrense-tabell L6.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/tegning-eksamen`

---

### Spørsmål K39 *(scenario)*

Montøren fant **løs klemme** på kurs identifisert via enlinje. Han strammet og **målte OK**. Eier takker — montøren kjører videre uten papir. Hva mangler **faglig**?

A) Ingenting — feil er fikset  
B) Bytt alltid hoved-RCD etter reparasjon  
C) Tegn ny **plantegning** for huset  
D) **Dokumenter reparasjon og verifikasjon** — serviceprotokoll / oppdater merking ved behov (K05, FEL § 12)

**Riktig svar:** D

**Forklaring:** **Skjema + reparasjon + måling + dokumentasjon** — L5/L6. Feil funnet ≠ ferdig uten papir. Verifikasjonsdetaljer i måling/NEK — **dokumentasjonsplikt** testes her.

**Kompetansemål:** K05

**Leksjon-ID:** `kretsskjemaer-symboler/tegning-eksamen`

---

### Spørsmål K40 *(scenario)*

Eksamenssammensatt oppgave: «**Ingen lys i trapp**, vern **inne**, **230 V ved tavle** på kurs. Hva er **beste kombinasjon** av dokument og handling?»

A) **Styrestrømsskjema** → feilsøk bryter/trappautomat — **ikke** bytt vern blindt  
B) Plantegning → finn trapp → ferdig  
C) Bytt B16 → alltid løser trapp  
D) Regn Zs → deretter jordelektrode

**Riktig svar:** A

**Forklaring:** **Sammensatt L6-scenario:** symptom + dokument + handling. **Kraft OK, vern inne, ingen lys** = **styre** (L4). Eliminer plantegning, vern-bytte uten diagnose, jording-beregning.

**Kompetansemål:** K08

**Leksjon-ID:** `kretsskjemaer-symboler/tegning-eksamen`

---

## Vedlegg — fasitnøkkel

| ID | Svar | Leksjon | Type | K |
|----|:----:|---------|------|---|
| K01 | B | L1 | scenario | K05 |
| K02 | A | L1 | scenario | K08 |
| K03 | C | L1 | scenario | K05 |
| K04 | D | L1 | anvendt | K08 |
| K05 | B | L1 | scenario | K05 |
| K06 | A | L1 | scenario | K05 |
| K07 | C | L1 | anvendt | K08 |
| K08 | D | L2 | scenario | K05 |
| K09 | B | L2 | scenario | K05 |
| K10 | A | L2 | anvendt | K08 |
| K11 | C | L2 | scenario | K05 |
| K12 | D | L2 | anvendt | K08 |
| K13 | B | L2 | scenario | K05 |
| K14 | A | L2 | scenario | K08 |
| K15 | C | L3 | scenario | K08 |
| K16 | D | L3 | anvendt | K08 |
| K17 | A | L3 | scenario | K08 |
| K18 | B | L3 | scenario | K05 |
| K19 | C | L3 | anvendt | K05 |
| K20 | D | L3 | scenario | K08 |
| K21 | A | L3 | anvendt | K08 |
| K22 | B | L4 | scenario | K05 |
| K23 | D | L4 | scenario | K05 |
| K24 | A | L4 | anvendt | K08 |
| K25 | D | L4 | scenario | K08 |
| K26 | D | L4 | anvendt | K08 |
| K27 | B | L4 | scenario | K05 |
| K28 | A | L4 | anvendt | K08 |
| K29 | C | L5 | scenario | K05 |
| K30 | B | L5 | scenario | K05 |
| K31 | C | L5 | scenario | K05 |
| K32 | A | L5 | scenario | K05 |
| K33 | B | L5 | anvendt | K05 |
| K34 | B | L5 | scenario | K05 |
| K35 | D | L6 | scenario | K08 |
| K36 | C | L6 | scenario | K08 |
| K37 | C | L6 | scenario | K08 |
| K38 | B | L6 | anvendt | K08 |
| K39 | D | L6 | scenario | K05 |
| K40 | A | L6 | scenario | K08 |

**Fasitfordeling:** A = 10 · B = 10 · C = 10 · D = 10  
**Scenario/anvendt:** 28 scenario + 12 anvendt = 70 % situasjonsbasert
