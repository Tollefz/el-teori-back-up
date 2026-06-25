-- Phase 2 Kretsskjemaer — module + lesson content
-- Run after apply_all.sql / dev_content.sql (learning_goal teoriprove-elektriker must exist)
-- Source: docs/THEORY_KRETSSKJEMA_PHASE2.md v1.0.1 · content_version 1.0.1
-- Regenerate: node scripts/generate_phase2_kretsskjema_seed.mjs

DO $$
DECLARE
  goal_id UUID;
  mod_id UUID;
BEGIN
  SELECT id INTO goal_id FROM public.learning_goals WHERE slug = 'teoriprove-elektriker';
  IF goal_id IS NULL THEN
    RAISE EXCEPTION 'Learning goal not found: teoriprove-elektriker. Run dev_content.sql first.';
  END IF;

  INSERT INTO public.modules (
    learning_goal_id, slug, title, description, sort_order, exam_weight, is_required, is_active, metadata
  ) VALUES (
    goal_id,
    'kretsskjemaer-symboler',
    'Kretsskjemaer og symboler',
    'Enlinjeskjema, kursfortegnelse, elektriske symboler, styrestrømsskjema, dokumentasjon og skjemabasert feilsøking — praktisk tegningsforståelse for montasje og service (K05/K08).',
    10,
    0.0700,
    TRUE,
    TRUE,
    '{"phase":2,"competence_refs":["K05","K08"],"content_version":"1.0.1","review_status":"approved"}'::jsonb
  )
  ON CONFLICT (learning_goal_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    sort_order = EXCLUDED.sort_order,
    exam_weight = EXCLUDED.exam_weight,
    is_required = EXCLUDED.is_required,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'kretsskjemaer-symboler';

  -- kretsskjemaer-symboler/enlinjeskjema
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'enlinjeskjema',
    'Enlinjeskjema',
    'Kursidentitet, vernhierarki, hovedstrømvei og skille mot plantegning og kursfortegnelse.',
    '## Introduksjon

- Forklare **hva et enlinjeskjema er** og **hva det brukes til** (oversikt, kursoversikt, vernhierarki)
- Skille **enlinjeskjema** fra **koblingsskjema**, **plantegning** og **kursfortegnelse**
- Lese **hovedstrømvei** fra inntak via hovedvern/RCD til gruppevern og kurser
- Identifisere **vernmerking (In)**, **kursnavn/nummer**, **kabeltype** og **lasttype** i enkel form
- Peke ut **hvilket vern** som beskytter en gitt kurs — grunnleggende hierarki
- Unngå Phase 1-nivå «skjema viser sammenheng» — fokus på **praktisk lesing** i tavle og felt

## Teori

Phase 1 lærte at kretsskjema er et **abstrakt kart** over elektrisk kobling. **Enlinjeskjema** er den vanligste **oversiktstegningen** i bolig og næring: én linje per kurs, symboler for vern og komponenter, **ikke** detaljert klemme-for-klemme.

> **Phase 1 intro (`kretsskjema-grunnlag` Q17–20):** Kretsskjema vs. plantegning, enkel strømvei L → last → N, «kretsskjema viser elektrisk sammenheng — ikke romplassering». **Phase 2 her:** les **vernhierarki og kursidentitet** på enlinje. Quiz skal teste **hvilke vern/kurs**, **dokumentvalg** og **feilsøking med skjema** — **ikke** generell «hva er et kretsskjema».

**Skjematyper — hva viser hva:**

| Dokument | Viser primært | Brukes når |
|----------|---------------|------------|
| **Enlinjeskjema** | Kursoversikt, vern, hovedstrømvei | Planlegge tavle, finne riktig kurs, feilsøke «hva er koblet til hva» |
| **Koblingsskjema** | Detaljert kobling mellom komponenter | Montere, feilsøke klemmer, verifisere N/PE |
| **Kursfortegnelse** | Tabell: kursnr, vern, kabel, rom, last | Supplerer enlinje — rask oppslag |
| **Plantegning** | **Fysisk plassering** i bygg | Finne **hvor** stikk/lampe sitter — **ikke** erstatning for enlinje |

**Typisk struktur i norsk bolig/næring (TN-C-S, forenklet):**

```
Inntak / hovedsikring
    └── Hovedvern (ev. måler)
            └── Hoved-RCD (30 mA) — hvis i skjema
                    └── Gruppevern B16 / B20 …
                            └── Kurs: «Kjøkken stikk» → kabel → stikk / belysning
```

**Hva du leser av enlinjeskjema:**

| Element | Betydning i praksis |
|---------|-------------------|
| **Symbol for vern** (MCB, RCD) | Hvor vernet sitter i hierarkiet |
| **In / type** (f.eks. B16, 30 mA) | Vernstørrelse og karakteristikk — detaljer i vern-modul |
| **Kursnummer / navn** | «K1 Kjøkken», «K3 Bad» — kobles til kursfortegnelse |
| **Kabelbetegnelse** | f.eks. 3G2,5 — type og tverrsnitt ⚠️ [VERIFISER: notation i oppgaver] |
| **Pil / linje til last** | Hva kursen forsyner (symbol for stikk, lampe, ovn) |

**Enlinje vs. «virkelig tavle»:**

- Rekkefølge på papir **matcher ikke alltid** fysisk rekkefølge på skinne — **elektrisk logikk** er det samme
- Samme kurs kan ha **flere fysiske uttak** — enlinje viser **én logisk kurs**
- **PE og N** vises ofte som felles referanseleder i oversikt — detaljert PEN/N/PE-split i koblingsskjema/jording-modul

**Integrasjon med andre moduler (referanse, ikke duplikat):**

| Spørsmål | Les i skjema | Utdypes i |
|----------|--------------|-----------|
| «Hvilket vern løser?» | Enlinje hierarki | `vern-selektivitet` |
| «Er RCD før eller etter gruppe?» | Symbolplassering | `fel-forskrifter/jordfeil-rcd` |
| «Hva skal jeg måle først?» | Finn kurs → deretter måling | `maaling-feilsoking` |

## Forklaring

Uten enlinjeskjema må montøren **gjette** hvilken kurs som tilhører hvilket rom — feil kurs avspennes, feil vern byttes, feilsøking tar timer. Enlinjeskjema er **felles språk** mellom prosjekterende, montør og senere service.

For **FEL § 12** og **samsvarserklæring** må anlegget kunne **identifiseres og kontrolleres**. Enlinjeskjema + kursfortegnelse er grunnlaget for at eier, tilsyn og neste montør forstår **hva som er bygget** — ikke bare at «det virker nå».

**Oppdrag:** Eier melder «ingen strøm på kjøkkenet». Montøren åpner tavle — tre gruppevern står ut.

**Skjemabasert rutine:**

1. **Finn enlinjeskjema** (i tavle, samsvarsmappen eller digitalt prosjekt)
2. **Identifiser kurs** «Kjøkken stikk» — f.eks. **K4**, beskyttet av **B20** under **RCD 1**
3. **Identifiser riktig vern/kurs** (K4 / B20) — **bekreft** at dette vernet står ut; **ikke** nabo-kurs «Kjøkken belysning» (K5)
4. **Bekreft avspenning** på kjøkkenstikk (måling — se måling-modul)
5. **Feilsøk** med viten om at **hele K4** er én logisk kurs fra B20

Uten skjema: montøren kan slå av **feil kurs**, tro RCD er defekt når **ett gruppevern** har feil, eller jobbe på **live** kurs ved navnforvirring.

## Viktige begreper

- Tror enlinjeskjema viser **romplassering** eller **kabelrute i vegg**
- Forveksler **enlinjeskjema** med **koblingsskjema** («hvor sitter N-klemme?» → koblingsskjema)
- Kan **ikke** peke ut hvilket vern som hører til gitt kursnavn
- Tror **fysisk rekkefølge** på vern **alltid** følger tegningen venstre–høyre
- Sier enlinjeskjema **erstatter** kursfortegnelse — de **supplerer** hverandre
- Velger **plantegning** når oppgaven ber om **elektrisk kursoversikt**

| Felle | Riktig forståelse |
|-------|-------------------|
| «Enlinjeskjema = plantegning» | Enlinje = **elektrisk logikk** · plantegning = **hvor i bygget** |
| «Skjema viser pris og timer» | Skjema = **teknisk** · økonomi = **anbud/prosjekt** |
| «B16 på tegning = alltid fysisk B16 i tavle» | Skjema skal **stemme** — ved avvik: **feil dokumentasjon** eller feil tavle |
| «RCD-symbol uten kontekst = alltid hoved-RCD» | Les **plassering i hierarki** — hoved vs. gruppe |
| «En linje = én fysisk kabel alltid» | Ofte ja i enkel bolig — men **logisk kurs** kan ha greiner; les **notater** |

## Huskeregler

- **Enlinje = oversikt** — vern, kurs, hovedstrøm
- **Plantegning = hvor** · **Enlinje = hva er koblet til hva**
- Finn **kursnummer og vern** før du slår av
- Skjema og tavle **skal stemme** — ved tvil: mål og merk
- Enlinje alene gir sjelden **klemmedetalj** — da trengs koblingsskjema

## Oppsummering

Enlinjeskjema er montørens **oversiktskart** over anlegget. På ELE3030 tester sensor om du kan **lese hierarki og kursidentitet** — ikke tegne komplett anlegg. L1 er grunnlaget for kursfortegnelse (L2), symboler (L3) og feilsøking (L5).',
    12,
    1,
    TRUE,
    '{"learning_objectives":["Forklare hva et enlinjeskjema er og hva det brukes til (oversikt, kursoversikt, vernhierarki)","Skille enlinjeskjema fra koblingsskjema, plantegning og kursfortegnelse","Lese hovedstrømvei fra inntak via hovedvern/RCD til gruppevern og kurser","Identifisere vernmerking (In), kursnavn/nummer, kabeltype og lasttype i enkel form","Peke ut hvilket vern som beskytter en gitt kurs — grunnleggende hierarki","Unngå Phase 1-nivå «skjema viser sammenheng» — fokus på praktisk lesing i tavle og felt"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- kretsskjemaer-symboler/kursfortegnelse-dokumentasjon
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'kursfortegnelse-dokumentasjon',
    'Kursfortegnelse og dokumentasjon',
    'Dokumentpakke ved overlevering, merking vs. kursfortegnelse, samsvar vs. teknisk innhold.',
    '## Introduksjon

- Forklare **hva en kursfortegnelse er** og **hvordan den henger sammen med enlinjeskjema**
- Navngi **sentrale dokumenttyper** i en **dokumentasjonspakke** (enlinje, kursfortegnelse, samsvarserklæring, ev. målerapport)
- Skille **samsvarserklæring** (FEL) fra **kursfortegnelse** (teknisk oversikt)
- Forstå **hvorfor dokumentasjon** er del av **K05 fagmessig utførelse** og **K08 tegninger**
- Vurdere **hva som mangler** i en enkel scenario («overlevering uten skjema»)
- Unngå å blande **internkontroll-skjema** med **installasjonstegning**

## Teori

> **Modulgrense mot NEK 400-modulen (`nek-400-normer` L3):** NEK L3 eier **FEL § 12 vs § 10 vs internkontroll** og **normhierarki**. Kretsskjema L2 eier **tegningstyper og praktisk dokumentasjonspakke** (enlinje, kursfortegnelse, merking i tavle). **Quiz-differensiering:** Kretsskjema = **enlinje + kursfortegnelse + fysisk merking** · NEK = **FEL-hierarki og samsvar vs. internkontroll** — ikke dupliser «samsvar ≠ kursfortegnelse»-stems på begge moduler.

**Dokumentasjonspakke — typisk innhold (bolig/næring, ELE3030-nivå):**

| Dokument | Innhold (kort) | Juridisk / faglig rolle |
|----------|----------------|-------------------------|
| **Enlinjeskjema** | Grafisk kursoversikt | Viser **elektrisk oppbygging** |
| **Kursfortegnelse** | Tabell per kurs | **Oppslag**: nr, navn, vern, kabel, rom, merking |
| **Samsvarserklæring** | Erklæring om at anlegg oppfyller **FEL** | **FEL § 12** — overleveres eier ⚠️ [VERIFISER: signatur og oppbevaring] |
| **Målerapport / protokoll** | Verifikasjonsresultater | Bevis etter **FEL § 12** og NEK 400-6 |
| **Plantegning / installasjonsplan** | Plassering i bygg | **K08** — hvor, ikke nødvendigvis hvordan koblet |

**Kursfortegnelse — typiske kolonner:**

| Kolonne | Eksempel | Hvorfor viktig |
|---------|----------|----------------|
| **Kursnr.** | K1, K2 … | Merking i tavle og skjema |
| **Kursnavn / beskrivelse** | «Bad stikk», «Garasje» | Feilsøking og kommunikasjon med eier |
| **Vern** | B16, B20, 30 mA RCD | Riktig vern ved service |
| **Kabeltype / tverrsnitt** | 3G2,5 | Dokumentasjon av dimensjonering ⚠️ [VERIFISER: detaljnivå i eksamen] |
| **Rom / sone** | Bad, kjøkken | Kobling til plantegning |
| **Merking i tavle** | «K3 Bad» | Skal **stemme** med fysisk merking |

**Samsvarserklæring — hva den er (og ikke er):**

- **Er:** Juridisk/faglig erklæring om at installasjonen er **utført og kontrollert** i tråd med **FEL**
- **Er ikke:** Erstatning for **enlinjeskjema** eller **detaljert koblingsplan**
- **Er ikke:** «Intern HMS-sjekkliste» — det er **internkontroll**, ikke samsvarserklæring
- **Praktisk:** Ved ny installasjon / større endring skal eier kunne få **dokumentasjon** som viser **hva som er gjort**

**FEL § 12 i montørperspektiv (forenklet):**

1. Installasjon skal **tilfredsstille krav** i FEL
2. **Kontroll/verifikasjon** skal utføres
3. **Samsvarserklæring** (og relevant dokumentasjon) skal **overleveres**
4. Montøren må kunne **vise** at arbeidet er **dokumentert** — ikke bare «utført i går»

**K05 + K08 — hvor dokumentasjon hører hjemme:**

| Kompetanse | Dokumentasjon |
|------------|---------------|
| **K05** | Riktig utførelse **og** sporbarhet — hva er bygget, verifisert, merket |
| **K08** | Lese og forstå **tegninger og spesifikasjoner** — enlinje, symboler, kursfortegnelse |

**Oppdatering ved endring:**

- Ny kurs i garasje → **oppdatert enlinje + kursfortegnelse + ny/ revidert samsvarserklæring** ved omfang som krever det ⚠️ [VERIFISER: grense for «mindre endring» vs. ny dokumentasjon]
- **Merking i tavle** skal **følge** kursfortegnelsen — «løs merking» er feil i felt og på eksamen

## Forklaring

Neste montør, eier eller tilsyn har **ikke** vært med på byggeplassen. Dokumentasjon er **minnet** til anlegget. Uten kursfortegnelse og enlinjeskjema blir service **gjetting** — feil kurs kobles, feil vern byttes, **liv og materiell** settes på spill.

Samsvarserklæring finnes fordi samfunnet krever **ansvarlighet**: noen skal kunne **stå inne for** at anlegget oppfyller minstekrav. Det er ikke byråkrati — det er **sikkerhet og rettssikkerhet** for eier og utfører.

**Oppdrag:** Nytt bad. Montøren er ferdig med tavle og kurs. Eier spør: «Har jeg papirer til forsikring?»

**Riktig dokumentasjonspakke (minimum faglig):**

1. **Oppdatert enlinjeskjema** med nytt kurs «Bad» — B16 + RCD, kabel, stikk/spot
2. **Kursfortegnelse** med kursnr., rom «Bad», vern, kabel
3. **Målerapport** — isolasjon, RCD-test, kontinuitet PE ⚠️ [VERIFISER: krav i oppdragstype]
4. **Samsvarserklæring** signert av ansvarlig
5. **Merking** på vern i tavle: «K6 Bad» — **identisk** med kursfortegnelse

**Feil:** Kun muntlig «alt er OK» + kvittering fra materialhandelen. **Ingen** sporbar kobling mellom **Bad-stikk** og **B16 i tavle**.

## Viktige begreper

- Tror **samsvarserklæring** **er** kursfortegnelsen
- Tror **plantegning** **erstatter** enlinjeskjema
- Kan ikke si **hvorfor** kursfortegnelse **supplerer** enlinje (tabell vs. grafikk)
- Glemmer **merking i tavle** som del av dokumentasjon
- Blander **internkontroll** (bedrift) med **FEL-dokumentasjon** (eier/tilsyn)
- Tror dokumentasjon **ikke** er eksamensstoff fordi «det er kontorjobb»

| Felle | Riktig forståelse |
|-------|-------------------|
| «Samsvarserklæring = tegning av kobling» | Samsvar = **erklæring om krav oppfylt** · tegning = **teknisk innhold** |
| «Kursfortegnelse viser romplassering alene» | Kursfortegnelse = **tabell** med vern, kabel, navn — rom er **én kolonne** |
| «Målerapport er valgfritt» | Ved **verifikasjon etter FEL § 12** er måledokumentasjon **sentralt** |
| «Bare nybygg trenger papirer» | **Endringer** kan kreve **oppdatert** dokumentasjon ⚠️ [VERIFISER] |
| «Digitalt på mobil = ikke dokumentasjon» | Form kan variere — **innhold og sporbarhet** teller |

## Huskeregler

- **Enlinje + kursfortegnelse** hører sammen — tabell + tegning
- **Samsvarserklæring** = FEL · **Kursfortegnelse** = teknisk oppslag
- **Merking i tavle** skal matche papir
- Ved endring: **oppdater dokumentasjon** — ikke bare koblingen
- Overlevering uten skjema = **ufullstendig faglig avslutning**

## Oppsummering

L2 handler om **papirer som gjør anlegget forståelig** — ikke om å tegne perfekt CAD. På ELE3030 skal kandidaten **kjenne dokumenttypene**, **skille dem fra hverandre**, og forstå at **dokumentasjon er faglig plikt** under K05/K08.',
    12,
    2,
    TRUE,
    '{"learning_objectives":["Forklare hva en kursfortegnelse er og hvordan den henger sammen med enlinjeskjema","Navngi sentrale dokumenttyper i en dokumentasjonspakke (enlinje, kursfortegnelse, samsvarserklæring, ev. målerapport)","Skille samsvarserklæring (FEL) fra kursfortegnelse (teknisk oversikt)","Forstå hvorfor dokumentasjon er del av K05 fagmessig utførelse og K08 tegninger","Vurdere hva som mangler i en enkel scenario («overlevering uten skjema»)","Unngå å blande internkontroll-skjema med installasjonstegning"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- kretsskjemaer-symboler/elektriske-symboler
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'elektriske-symboler',
    'Elektriske symboler',
    'IEC/NEK-symboler for vern, bryter, stikk, PE og serie/parallell — uten industri-distraktorer.',
    '## Introduksjon

- Gjenkjenne **vanlige symboler** i bolig/næring: spenning, leder, bryter, stikk, lampe, vern, RCD
- Skille **symbol for komponent** fra **symbol for lederfunksjon** (L, N, PE)
- Tolke **enkel strømvei** fra symbolrekke (L → bryter → last → N)
- Forstå at **samme komponent** kan se **litt ulik ut** på eldre vs. nye tegninger — **funksjon** er det samme
- Relatere **symbol** til **fysisk komponent** i tavle og felt
- Unngå **motor-, PLS- og spesialsymboler** utover ELE3030-pensum

> **Leksjonsstruktur v1.0.1 (P1-9):** L3 **kombinerer** grunnlagssymboler (L, N, PE, bryter, stikk, lampe) og **vern/RCD-symboler** i én leksjon — bevisst valg i 6-leksjonsmodellen (ikke splittet `symboler-grunnlag` / `symboler-vern`). Quiz kan vekte vern-symboler uten egen leksjon.

## Teori

Symboler er **standardisert tegnspråk**. Uten dem må hver tegner «finne på» egne figurer — uleselig for neste montør og farlig ved feilkobling.

**Grunnleggende symbolgrupper (ELE3030):**

| Gruppe | Eksempler | Funksjon i skjema |
|--------|-----------|-------------------|
| **Spenningskilde / nett** | Inntak, transformator (symbol) | Hvor kraft kommer inn |
| **Ledere** | L, N, PE (linjer + merking) | Hvilken lederfunksjon |
| **Last** | Lampe, stikk, ovn (forenklet) | Hva som forbruker strøm |
| **Bryter / frakobler** | Bryter, 1-pol, 2-pol | Styring av strøm til last |
| **Vern** | Automatsikring, sikring | Overstrømsbeskyttelse |
| **RCD / jordfeilvern** | RCD-symbol | Differanse-/jordfeilbeskyttelse |
| **Forbindelse** | Node, krysning uten kobling | Viser **elektrisk punkt** |

**L, N og PE i koblingsskjema (repetisjon med dybde):**

| Leder | Symbol / merking | Normal rolle |
|-------|------------------|--------------|
| **L (fase)** | Brun/sort i praksis, **L** på tegning | Forsyner last |
| **N (nøytral)** | Blå, **N** | Retur for arbeidsstrøm |
| **PE (beskyttelsesjord)** | Grønn/gul, **PE** eller jordsymbol | Feilstrømvei — **ikke** bryterleder |

**Vanlige komponenter — symbol → fysisk:**

| Symbol (beskrivelse) | Fysisk komponent | Typisk feil i felt |
|----------------------|------------------|-------------------|
| **Automatsikring** | MCB i tavle | Forveksles med RCD |
| **RCD** | Jordfeilautomat | Forveksles med MCB |
| **Stikkontakt** | Vegg/stikk | N/PE byttet ved montering |
| **Bryter** | Bryter, trappautomat | Feil i **styre** vs. **kraft** (L4) |
| **Lampe** | Armatur | Koblet før/etter bryter |

**Serie vs. parallell i symboltegning (kobling til P1):**

- **Serie:** symbol etter symbol på **samme strømvei** — bryter **må** være i serie med lampe for å slå av
- **Parallell:** grener fra samme L/N — to stikk på samme kurs **parallelt**
- Feil tegning av **node** (prikk) = stor kilde til feilforståelse på eksamen

**Eldre tegninger vs. NEK EN 60617:**

- Eldre skjema kan bruke **avvikende symbol** for RCD, bryter eller jord
- **Faglig strategi:** Les **funksjon** (tekst, In, 30 mA, kursnavn) — ikke panikk ved «annet ikon»
- ⚠️ [VERIFISER: hvilke symbolavvik ELE3030 faktisk bruker i oppgaver]

**Modulgrense — hva vi **ikke** dekker:**

| Tema | Status |
|------|--------|
| Motor, VFD, kompleks starter | ❌ Utenfor scope |
| PLS, ladder, I/O-moduler | ❌ Utenfor scope |
| Industrielle timing-diagrammer | ❌ Utenfor scope |
| Full IEC 60617-bok | ❌ Kun **vanlige** symboler |

## Forklaring

Standardiserte symboler reduserer **feilkobling** og **feiltolkning** mellom tegner og montør. I felt møter du **merking og farge** (L/N/PE) — i skjema møter du **abstraksjon**. Montøren må **oversette** mellom dem uten feil.

Ved feilsøking: riktig **symbolforståelse** avslører om problemet er **før bryter**, **etter vern** eller på **feil leder** — før du tar multimeteret frem.

**Oppdrag:** Montøren skal montere ny **trappelysbryter** etter koblingsskjema. Skjema viser: **L → trappautomat (symbol) → lampe → N**, **PE** direkte til lampeklemme.

**Rutine:**

1. Identifiser **L, N, PE** på tegning — ikke bland med **fysisk kabelfarge** alene uten merking
2. Bekreft at **bryter/trappautomat** er **i serie** med lampe — ikke parallelt feil
3. Monter etter **klemme-rekkefølge** på tegning
4. **Visuell sjekk** mot symbol: ingen **N på PE-klemme**
5. **Mål og dokumenter** (måling-modul) før overlevering

**Feil:** Tolket «to linjer krysser» som kobling uten **nodeprikk** — i skjema betyr **kryss uten prikk** ofte **ikke** elektrisk forbindelse.

## Viktige begreper

- Kan **ikke** skille **MCB**- og **RCD**-symbol
- Tror **PE-symbol** er **valgfritt** på tegning
- Forveksler **bryter** og **vern** (begge «bryter strøm» — ulikt formål)
- Misforstår **node / uten node** ved linjekryss
- Velger **motor-symbol** når oppgaven er **stikk/lampe**
- Tror symbol **viser fysisk størrelse** (stor lampe = stor last)

| Felle | Riktig forståelse |
|-------|-------------------|
| «RCD og MCB ser like ut — samme funksjon» | **RCD** = jordfeil · **MCB** = overstrøm |
| «PE trengs ikke i skjema» | **PE** skal være med i koblingsskjema for klasse I |
| «Kryssende linjer = alltid koblet» | **Nodeprikk** eller **tydelig T-kobling** — ellers ofte **ikke** koblet |
| «Symbol for stikk = bare ett hull» | Fokus på **funksjon** — variant kan variere |
| «Eldre tegning er ugyldig» | Kan være **gyldig anlegg** — les **funksjon og merking** |

## Huskeregler

- **Symbol = funksjon** — ikke romstørrelse
- **L, N, PE** alltid bevisst — aldri bytt på tegning eller i klemme
- **Nodeprikk** = elektrisk forbindelse
- **MCB ≠ RCD** — lær symbolene
- Ved tvil: slå opp **kurs + koblingsskjema** — ikke gjett

## Oppsummering

L3 gir **tegnspråket** for resten av modulen. ELE3030 tester **gjenkjenning og enkel strømvei** — ikke full symbolbok. Når symbolene sitter, blir enlinje (L1) og styrestrøm (L4) **lesbare**.',
    12,
    3,
    TRUE,
    '{"learning_objectives":["Gjenkjenne vanlige symboler i bolig/næring: spenning, leder, bryter, stikk, lampe, vern, RCD","Skille symbol for komponent fra symbol for lederfunksjon (L, N, PE)","Tolke enkel strømvei fra symbolrekke (L → bryter → last → N)","Forstå at samme komponent kan se litt ulik ut på eldre vs. nye tegninger — funksjon er det samme","Relatere symbol til fysisk komponent i tavle og felt","Unngå motor-, PLS- og spesialsymboler utover ELE3030-pensum"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- kretsskjemaer-symboler/styrestromsskjema
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'styrestromsskjema',
    'Styrestrømsskjema',
    'Styre vs. hovedstrøm, trappelys, dørklokke og bryterlogikk i bolig/næring.',
    '## Introduksjon

- Skille **hovedstrøm (kraftkrets)** og **styrestrøm (styrekrets)** i dokumentasjon
- Forklare **hvorfor** styrestrøm ofte tegnes **separat** fra enlinjeskjema
- Gjenkjenne **enkle styrekomponenter** på symbolnivå: bryter, relé/spole, kontakt, trappautomat, tidsur ⚠️ [VERIFISER: pensumliste ELE3030]
- Lese **enkel styrelogikk**: «bryter lukker → spole aktiveres → kontakt lukker → last får spenning»
- Forstå at **ELE3030 ikke krever** motorstarter, PLS eller industridiagram
- Unngå **motorstyring**, **softstarter** og **PLS-ladder** — kun grunnleggende dokumentforståelse

## Teori

**Kraft vs. styre — to lag i anlegget:**

| Krets | Hva den styrer | Typisk i skjema |
|-------|----------------|-----------------|
| **Hovedstrøm / kraft** | Store laster, kurser fra tavle | **Enlinjeskjema** |
| **Styrestrøm / styre** | Signaler som **aktiverer** kontaktorer, tidsur, trappautomat | **Styrestrømsskjema** eller **kombinert koblingsskjema** |

**Eksempler på styrestrøm i bolig/næring (ELE3030-nivå):**

| Anvendelse | Enkel styrelogikk (ord) |
|------------|-------------------------|
| **Trappelys** | Bryter A **eller** B → lampe (trappautomat kan ha **tidsfunksjon**) |
| **Dørklokke / ringespole** | Trykkknapp → ringespole (symbol — **ikke** dimensjonering eller motorstyring) |
| **Portåpner (symbol)** | Trykkknapp → kontaktor/spole som **symbol** — **ikke** motor-dybde |
| **Tidsstyrt belysning** | Tidsur **lukker** krets kl. 22 |
| **Fotocelle ute** | Sensor **aktiverer** kontaktor/spole → belysning |

> **Modulgrense:** Oppgaver om **star-delta**, **frekvensomformer**, **PLS-trinn** og **maskinstyring** hører **ikke** hit — avvis som distraktorer på eksamen.

**Typisk oppbygning i styrestrømsskjema:**

```
Bryter (hånd) → Reléspole (symbol) → (spole magnetiserer) → Hjelpekontakt lukker
                                                      ↓
                                            Kraftkrets får spenning (i kombinert tegning)
```

- **Spole** tegnes ofte som **rektangel** eller **relésymbol**
- **Kontakter** (NO/NC) kan vises **ved siden av** kraftkrets — **ikke** bland uten å lese **merking**
- **Trappautomat** = kombinasjon av **bryterlogikk + tidsfunksjon** i ett produkt — les **produsent/symbolnotat**

**Styrestrømsskjema vs. koblingsskjema:**

| Spørsmål | Best dokument |
|----------|---------------|
| «Hvilke kurser finnes i tavle?» | **Enlinjeskjema** |
| «Hvilken klemme får N på stikk?» | **Koblingsskjema** |
| «Hvordan trappelys styres av to brytere?» | **Styrestrømsskjema** / detaljkobling |
| «Hvor i stua sitter stikket?» | **Plantegning** |

**Spenning i styrekrets (forenklet):**

- Mange enkle installasjoner har **230 V styre** (bryter i fase) — **ikke** «alt styre er 24 V»
- **Selvstendig lavspenning (SELV/PELV)** for styring har **egne regler** — kun oversikt på ELE3030 ⚠️ [VERIFISER: dybde i læreplan]
- **Poeng på eksamen:** Skille **styrelogikk** fra **dimensjonering** — ikke regn motorstrøm her

## Forklaring

Styrekretser **endres oftere** enn hovedtavle (ny bryter, annen trappautomat). Separat **styrestrømsskjema** gjør det mulig å feilsøke **«lampen lyser ikke»** ved å sjekke **bryter → automat → lampe** uten å tegne hele huset på nytt.

For montøren: feil i **styre** gir symptom **«ingenting skjer»** med **intakt vern** — du sløser tid på **å bytte B16** hvis problemet er **defekt trappautomat** eller **brudd i styreleder**.

**Oppdrag:** Trappelys i blokk **lyser ikke**. **B16** i tavle står **inne**. Spenning på kurs **OK** ved tavle (målt).

**Skjemabasert feilsøking:**

1. **Enlinjeskjema:** Finn kurs «Trappelys felles» — B16
2. **Styrestrømsskjema / kobling:** To **trappbrytere** + **trappautomat** i serie med **lampe**
3. **Hypotese:** Brudd **i styreleder** mellom bryter 2 og automat — vern **ikke** utløst
4. **Test:** Mål **spenning før/etter bryter** og **automat** (måling-modul)
5. **Reparasjon:** Bytt **defekt trappautomat** — **ikke** vern

Uten styreskjema: montøren bytter **B16 unødvendig** eller tror **hele kursen er død**.

## Viktige begreper

- Tror **styrestrømsskjema = enlinjeskjema**
- Velger **motorstarter-diagram** i **bolig-trappelys-scenario**
- Kan **ikke** skille **spole** og **kontakt** symbolsk
- Anta **all styre er 24 V** — feil i mange enkle 230 V-bryterløsninger
- Blander **PLS-logikk** inn i **enkel reléstyring**
- Tror **styrestrøm er valgfri dokumentasjon overalt** — ofte **nødvendig** for service

| Felle | Riktig forståelse |
|-------|-------------------|
| «Styrestrøm = hovedstrøm» | **Adskilt formål** — styre **aktiverer**, kraft **forsyner** |
| «PLS-diagram er standard bolig» | **Bryter + automat** — ikke PLS på ELE3030-nivå |
| «Vern utløst = alltid kort i kabel» | Kan være **feil i styre** med **vern inne** |
| «Styrestrømsskjema viser kabel i vegg» | Viser **logikk** — ikke **fysisk rute** |
| «Kontaktor = alltid motor» | Kontaktor kan styre **belysning/gruppe** — uten motor-dybde |

## Huskeregler

- **Kraft = enlinje** · **Styrologikk = styrestrømsskjema**
- **Vern OK + last død** → tenk **styre** først
- **Ingen motor/PLS** på standard ELE3030-styreoppgave
- **Spole aktiverer kontakt** — følg pil/merking
- Les **trappautomat** som **bryter + tid** — ikke mystikk

## Oppsummering

L4 gir **begrepsapparatet** for styre uten industridybde. På ELE3030 er målet å **lese enkel styrelogikk** og **velge riktig dokumenttype** — ikke å prosjektere maskinanlegg.',
    10,
    4,
    TRUE,
    '{"learning_objectives":["Skille hovedstrøm (kraftkrets) og styrestrøm (styrekrets) i dokumentasjon","Forklare hvorfor styrestrøm ofte tegnes separat fra enlinjeskjema","Gjenkjenne enkle styrekomponenter på symbolnivå: bryter, relé/spole, kontakt, trappautomat, tidsur ⚠️ [VERIFISER: pensumliste ELE3030]","Lese enkel styrelogikk: «bryter lukker → spole aktiveres → kontakt lukker → last får spenning»","Forstå at ELE3030 ikke krever motorstarter, PLS eller industridiagram","Unngå motorstyring, softstarter og PLS-ladder — kun grunnleggende dokumentforståelse"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- kretsskjemaer-symboler/feilsoking-skjema
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'feilsoking-skjema',
    'Feilsøking ved hjelp av skjema',
    'Skjemaførst-feilsøking, RCD-hierarki, eliminasjon og modulgrense mot måling.',
    '## Introduksjon

- Bruke **enlinjeskjema** til å finne **riktig kurs og vern** før arbeid
- Kombinere **skjemalesing** med **måleplan** (ikke erstatte måling)
- Systematisk **følge strømvei** fra skjema når symptom er «delvis anlegg ute»
- Identifisere **hvilken del av anlegget** som er berørt ved **selektiv utløsning** — skille **RCD ut** (flere kurser spenningsløse) fra **enkelt MCB utløst**
- Dokumentere **funnet feil** og **oppdatere merking/skjema** ved behov
- Unngå å **feilsøke blindt** uten skjema når dokumentasjon finnes

## Teori

> **Modulgrense mot Måling-modulen (`maaling-feilsoking` L5):** Måling L5 eier **symptom → målevalg / instrument / målepunkt**. **Kretsskjema L5** eier **skjemaførst**-modellen: dokument → vern/kurs → avspenning → **deretter** måling. Quiz her: første handling = **enlinje/kursfortegnelse**; eliminasjon via skjema; **henvisning** til måling-modulen for megger/tang — **ikke** full megger-prosedyre.

**Skjemabasert feilsøkingsmodell (5 steg):**

| Steg | Handling | Dokument |
|:----:|----------|----------|
| 1 | **Kartlegg symptom** — hele huset? ett rom? én kurs? | Eier / visuell tavle |
| 2 | **Slå opp skjema** — enlinje + kursfortegnelse | L1 + L2 |
| 3 | **Identifiser vern/kurs** — hva skal avspenning? | Enlinjeskjema |
| 4 | **Avspenn og verifiser** (FSE) — deretter **mål** | FSE + måling-modul |
| 5 | **Feil lokalisert** — reparer, **verifiser**, **dokumenter** | FEL § 12 |

**Symptom → skjemavalg:**

| Symptom | Første skjema | Hvorfor |
|---------|---------------|---------|
| «Hele huset mørkt» | **Enlinje** — inntak/hovedvern | Start **øverst** i hierarki |
| «Kun bad ute» | **Enlinje** — kurs «Bad» + **RCD-gruppe** | Smal **kursidentifikasjon** |
| «Lys virker, stikk død» (samme rom) | **Enlinje** — ofte **separate kurser** | Ikke anta **samme vern** |
| «Trappelys død, vern inne» | **Styrestrømsskjema** | **Styre-feil** (L4) |
| «Usikker klemme på stikk» | **Koblingsskjema** | **Klemmedetalj** |

**Selektiv utløsning og skjema:**

- **Kun ett gruppevern ut** → feil **sannsynligvis på den kursen** (last/kabel)
- **RCD ut + flere kurser spenningsløse** → **felles RCD** eller **jordfeil** — MCB kan stå **inne** (håndtak på) selv om kursene er deaktiverte; les **hva RCD dekker** på enlinje
- **Hovedvern ut** → **alvorlig feil** eller **feil last** på hoved — **ikke** start med stikk på bad

**Skjema + måling — rekkefølge:**

```
Skjema → riktig kurs/vern → avspenning → måling → konklusjon → reparasjon → ny måling → dokumentasjon
```

- Skjema **erstatter ikke** spenningsprøver eller isolasjonsmåling
- Skjema **reduserer** feil kurs og **sparer tid**

**Vanlige feilspor uten skjema:**

| Uten skjema | Konsekvens |
|-------------|------------|
| Slår av **feil kurs** | Jobber på **live** eller feil rom |
| Bytter **RCD** når **én kurs** har jordfeil | Dyrt, **feil diagnose** |
| «Måler overalt» uten plan | Tidkrevende, **farlig** |
| Glemmer **oppdatere merking** etter omlegging | Neste montør **gjentar feil** |

## Forklaring

Feilsøking er **systematisk eliminering**. Skjema er ** første filter** — du begrenser **hvor** i anlegget du leter. Uten det leter du i **hele bygget** fysisk mens du **ignorerer** informasjonen som allerede finnes på papir.

Integrasjon med **FSE**: skjema hjelper deg **finne riktig bryter** — men **bekrefter aldri** alene at det er trygt å røre ledere.

**Oppdrag:** **RCD 1 står ut**. **B12 (Bad)** og **B16 (Vaskerom)** er **spenningsløse** (vern kan stå **inne**). Kjøkken **virker**.

**Skjemabasert analyse:**

1. **Enlinjeskjema:** RCD 1 dekker **Bad + Vaskerom + ev. vaskemaskin** — **ikke** kjøkken
2. **Hypotese:** **Felles jordfeil/isolasjon** på en av kursene **eller** defekt **felles last**
3. **Eliminasjon:** Frakoble **vaskemaskin** ( dokumentert på kursfortegnelse ) → slå inn RCD
4. **RCD holder** → feil på **maskin eller stikk** — ikke **RCD**
5. **Megger/måling** på aktuell kurs (måling-modul)
6. **Etter reparasjon:** Noter i **serviceprotokoll** — vurder **oppdatert dokumentasjon**

Montøren som **bytter RCD 1** uten skjema og eliminasjon **feiler** faglig.

## Viktige begreper

- Tror **skjema = ferdig feilsøkt** (måling **påkrevd**)
- Starter feilsøking på **stikk** når **hovedvern** står ut
- Kan **ikke** lese **hvilke kurser** som deler **samme RCD**
- Velger **plantegning** for **«hvilket vern skal av»**
- Glemmer **dokumentasjon** etter funn
- Blander **selektivitet (vern-modul)** med **skjemalesing** — relatert, men **ulikt spørsmål**

| Felle | Riktig forståelse |
|-------|-------------------|
| «Skjema viser at kurs er spenningsløs» | **Avspenning + spenningsprøver** — skjema viser **hva du skal slå av** |
| «Hele huset ute → feilsøk bad-RCD først» | Start **hoved/inntak** på enlinje |
| «Vern inne + lys død = kortslutning» | Kan være **styre-feil** (L4) |
| «Måling uten skjema er best» | **Skjema først** når det finnes — deretter **målplan** |
| «Feil funnet = ferdig uten papir» | **Dokumenter** reparasjon og verifikasjon |

## Huskeregler

- **Skjema → riktig vern → avspenn → mål**
- **Flere kurser på samme RCD** → tenk **felles jordfeil / felles RCD**
- **Hele huset** → start **øverst** i enlinje
- **Vern inne, last død** → sjekk **styrestrøm**
- **Reparer → mål på nytt → noter**

## Oppsummering

L5 binder **L1–L4** til **praksis og feilsøking**. Sensor tester om kandidaten **bruker tegning som verktøy** — ikke pynt — og fortsatt **måler og dokumenterer** som K05 krever.',
    12,
    5,
    TRUE,
    '{"learning_objectives":["Bruke enlinjeskjema til å finne riktig kurs og vern før arbeid","Kombinere skjemalesing med måleplan (ikke erstatte måling)","Systematisk følge strømvei fra skjema når symptom er «delvis anlegg ute»","Identifisere hvilken del av anlegget som er berørt ved selektiv utløsning — skille RCD ut (flere kurser spenningsløse) fra enkelt MCB utløst","Dokumentere funnet feil og oppdatere merking/skjema ved behov","Unngå å feilsøke blindt uten skjema når dokumentasjon finnes"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- kretsskjemaer-symboler/tegning-eksamen
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'tegning-eksamen',
    'Eksamensoppgaver og typiske feil',
    'Plantegning vs. enlinje, modulgrenser, feil-påstander og L6 sjekkliste.',
    '## Introduksjon

- Mestre **typiske ELE3030-oppgavetyper** om tegning og dokumentasjon
- Gjenkjenne **distraktorer** (plantegning, pris, jordingsmotstand som «skjema», PLS/motor)
- Løse **sammensatte scenarioer**: symptom + velg dokument + neste steg
- Finne **feil påstand** blant fire alternativer («hvilken er feil om skjema/dokumentasjon?»)
- Anvende **sjekkliste** for dokumenttype under tidspress
- Skille denne modulens tema fra **måling**, **vern**, **jording** og **NEK-tabell**

## Teori

L6 er **integrasjon og eksamensforberedelse** — gjenkjenningsmønstre sensor bruker om igjen.

**Top 10 dokument- og skjemafeil (felt + eksamen):**

| # | Feil | Konsekvens | Riktig |
|---|------|------------|--------|
| 1 | **Plantegning = kretsskjema** | Feil rom / feil kurs | **Enlinje** for elektrisk logikk |
| 2 | **Slå av feil kurs** | Live arbeid / feil rom | **Kursfortegnelse + merking** |
| 3 | **Ingen skjema ved service** | Gjetting | **Be om / finn dokumentasjon** |
| 4 | **Bytte vern uten skjema** | Symptombehandling | **Les hierarki** først |
| 5 | **MCB = RCD** (symbol) | Feil komponent byttes | **L3 symbol** |
| 6 | **Styre = kraft** | Feil feilsøk | **L4 skille** |
| 7 | **Samsvarserklæring = tegning** | Mangler teknisk info | **To ulike dokument** |
| 8 | **Kryss uten node = koblet** | Feil koblingsforståelse | **Nodeprikk / T** |
| 9 | **Skjema uten måling etter reparasjon** | Uverifisert anlegg | **FEL § 12** |
| 10 | **Motor/PLS-svar i bolig** | Feil modul | **Enkel bolig/næring** |

**Seks oppgavetyper på ELE3030 (modulen):**

| Type | Eksempel | Strategi |
|------|----------|----------|
| **1. Dokumentvalg** | «Hvilket dokument viser kursoversikt?» | Enlinje vs. plantegning vs. pris |
| **2. Symbolgjenkjenning** | «Hva er dette symbolet?» | MCB, RCD, stikk, bryter |
| **3. Strømvei** | «Lys slås av av …?» | Serie bryter–lampe |
| **4. Hierarki** | «Hvilket vern for Kjøkken stikk?» | Enlinje + kursfortegnelse |
| **5. Feilsøking + skjema** | «RCD + to kurser ut — første steg?» | Enlinje → eliminasjon |
| **6. Feil påstand** | «Hvilken er feil om samsvarserklæring?» | FEL vs. teknisk tegning |

**5-stegs sjekkliste (eksamensdag — tegning):**

1. **Hva spør oppgaven om?** (dokumenttype / symbol / feilsøk / dokumentasjon)
2. **Er det bolig/næring eller industri?** → ved industri-detalj: **sjekk distraktor**
3. **Trenger jeg oversikt eller detalj?** → enlinje vs. kobling vs. styre
4. **Eliminer** plantegning, pris, arbeidstid, PLS, motorstarter
5. **Velg** og **begrunn** med **ett konkret ord** fra oppgaven (kurs, vern, FEL, symbol)

**Modulgrenser — ikke forveksle:**

| Tema | Denne modulen | Annen modul |
|------|---------------|-------------|
| **Skjema, symboler, dokumentasjon** | ✅ | — |
| **Multimeter, megger, tang** | ❌ (referanse) | `maaling-feilsoking` |
| **In, Iz, Ib, B/C/D-valg** | ❌ | `vern-selektivitet` |
| **Zs, TN/TT, jordelektrode** | ❌ | `jording-potentialutjevning` |
| **NEK tabelloppslag** | ❌ | `nek-400-normer` |
| **Motor/PLS/automasjon** | ❌ | Utenfor ELE3030 her |

## Forklaring

Eksamen tester **dokumentforståelse under tidspress** — akkurat som felt: eier venter, strøm må tilbake, **feil dokument** koster timer. Sjekkliste og oppgavetyper reduserer **impulssvar** («plantegning fordi det er en tegning»).

**Eksamensscenario (sammensatt):** «Ved overlevering mangler eier **kursfortegnelse**, men har **samsvarserklæring**. Montøren sier: **«Det holder — samsvar er det viktigste.»** Hva er riktig vurdering?»

**Sensor forventer:**

1. **Samsvarserklæring** dekker **ikke** behovet for **teknisk kursoversikt**
2. **Kursfortegnelse + enlinje** er **nødvendig** for **service og sikkerhet**
3. **K05/K08** krever **full dokumentasjonspakke** — ikke minimum «ett ark»
4. **FEL § 12** + **god praksis** = **overlever begge** ⚠️ [VERIFISER: eksakt formulering i sensor]

## Viktige begreper

- Velger **jordingsmotstand** når spørsmålet er **dokumenttype**
- Velger **Zs-beregning** når spørsmålet er **enlinjeskjema**
- Svarer **«måle spenning»** når oppgaven er **«hvilket dokument»**
- Lar **absurde industrinalternativer** stå (PLS, frekvensomformer)
- Glemmer **merking i tavle** som dokumentasjonselement
- **Overleser** «hvilken er **feil**» (inverterte spørsmål)

| Felle | Riktig forståelse |
|-------|-------------------|
| «Kretsskjema = romplassering» | **Elektrisk sammenheng** — ikke geometri |
| «Samsvar = tegning» | **Erklæring** vs. **teknisk innhold** |
| «Enlinje viser klemmer» | **Oversikt** — detalj i **koblingsskjema** |
| «Styrestrøm er alltid 24 V» | **Ofte 230 V bryterstyrt** i enkel bolig |
| «Dokumentasjon er kontor, ikke eksamen» | **K05/K08** — **eksamensrelevant** |
| «Skjema gjør måling unødvendig» | **Skjema + måling + FSE** |

## Huskeregler

- **Spørsmålstype først** — dokument? symbol? feilsøk?
- **Eliminer plantegning og pris** i skjemaspørsmål
- **Inverterte spørsmål** — finn **feil** påstand
- **Bolig-scenario** → **ingen motor/PLS**
- **Hele pakken** ved overlevering — ikke «ett ark holder»

## Oppsummering

L6 samler **L1–L5** til eksamensklarhet. Målet er **40 quiz-spørsmål** senere med **70 % scenario** — samme mønster som øvrige Phase 2-moduler. Kandidaten skal **lese tegninger som verktøy**, **dokumentere som plikt**, og **unngå industridistraktorer** utenfor ELE3030.',
    12,
    6,
    TRUE,
    '{"learning_objectives":["Mestre typiske ELE3030-oppgavetyper om tegning og dokumentasjon","Gjenkjenne distraktorer (plantegning, pris, jordingsmotstand som «skjema», PLS/motor)","Løse sammensatte scenarioer: symptom + velg dokument + neste steg","Finne feil påstand blant fire alternativer («hvilken er feil om skjema/dokumentasjon?»)","Anvende sjekkliste for dokumenttype under tidspress","Skille denne modulens tema fra måling, vern, jording og NEK-tabell"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.1"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

END $$;

-- Verification
SELECT slug, title FROM public.modules WHERE slug = 'kretsskjemaer-symboler';

SELECT l.slug, l.title, l.estimated_minutes,
       (l.metadata->>'content_version') AS content_version
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'kretsskjemaer-symboler'
ORDER BY l.sort_order;

SELECT COUNT(*) AS kretsskjema_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'kretsskjemaer-symboler';
-- Expected: 6