-- Phase 2 Vern — module + lesson content
-- Run after apply_all.sql / dev_content.sql (learning_goal teoriprove-elektriker must exist)
-- Source: docs/THEORY_VERN_PHASE2.md v1.0.1 · content_version 1.0.0
-- Regenerate: node scripts/generate_phase2_vern_seed.mjs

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
    'vern-selektivitet',
    'Vern, koordinering og selektivitet',
    'Dypere behandling av overstrømsvern (B/C/D), koordinering In/Iz/Ib, RCD-selektivitet, hoved- vs. gruppevern og konsekvenser av feil vernvalg — utover Phase 1-intro.',
    8,
    0.1000,
    TRUE,
    TRUE,
    '{"phase":2,"competence_refs":["K05"],"content_version":"1.0.0","review_status":"approved"}'::jsonb
  )
  ON CONFLICT (learning_goal_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    sort_order = EXCLUDED.sort_order,
    exam_weight = EXCLUDED.exam_weight,
    is_required = EXCLUDED.is_required,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'vern-selektivitet';

  -- vern-selektivitet/vern-typer
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'vern-typer',
    'Overstrømsvern — typer og karakteristikker',
    'MCB B/C/D, Im vs Ik, overlast vs. kortslutning — karakteristikk etter lasttype.',
    '## Introduksjon

- Skille **MCB-karakteristikker B, C og D** etter lasttype og innledende strømstøt (inrush)
- Tolke merking på automatsikring — f.eks. **B16**, **C20**, **D10** (karakteristikk + In)
- Velge riktig karakteristikk for **boliglast**, **motor** og **transformator** (intro-nivå)
- Forklare forskjellen mellom **overlast** og **kortslutning** i vernperspektiv
- Unngå Phase 1-nivå «B16 betyr 16 A» uten karakteristikk — fokus på **når** vernet utløser

## Teori

Phase 1 introduserte at vern beskytter mot overstrøm. Phase 2 presiserer **hvilken type vern** og **hvilken utløsekarakteristikk** som matcher belastningen.

**Automatsikring (MCB) — hovedbegreper:**

| Symbol | Betydning |
|--------|-----------|
| **In** | Nominell strøm — vernets merkeverdi (f.eks. 16 A i B16) |
| **B / C / D** | **Utløsekarakteristikk** — hvor raskt vernet tåler innledende strømspidser |
| **Irn** | Overlastområde — termisk utløsning (typisk 1,13–1,45 × In for B, avhengig av tid) |
| **Im** | Magnetisk utløser — kortslutningsområde (typisk 3–5 × In for B, høyere for C/D) |

**Symbolskille:** **Im** = vernets magnetiske utløseterskel. **Ik** = kortslutningsstrøm i anlegget/feilpunktet (brukes i L3 og L6 om Zs).

**Karakteristikk B — «bolig» / generell last:**

- Lav terskel for magnetisk utløsning — typisk **3–5 × In**
- Passer **resistive og blandede boliglast** (belysning, stikk, ovn uten stor innrush)
- **Eksamensstandard:** B-vern er vanligste valg i norske boliganlegg når ikke annet spesifiseres

**Karakteristikk C — middels innrush:**

- Magnetisk utløsning typisk **5–10 × In**
- Passer **belysning med store innledende strømmer**, små motorer, noe elektronikk
- Feil valg: C der B holder — ved **samme In og samme feilstrøm If** utløser C **senere** magnetisk enn B (høyere Im). **C på ren boliglast uten innrush-behov** er unødvendig og kan gi **tregere kortslutningsutløsning** enn B — ikke «dårligere vern generelt», men feil tilpasset last

**Karakteristikk D — høy innrush:**

- Magnetisk utløsning typisk **10–20 × In**
- Passer **transformatorer, store motorer, kompressorer** med høy startstrøm
- **Eksamensfelle:** D-vern på vanlig stikkontaktkurs uten behov → kabel kan **brenne** før vern utløser ved kortslutning

**Overlast vs. kortslutning (vernfunksjon):**

| Feiltype | Strømnivå | Utløsningsmekanisme | Tid |
|----------|-----------|---------------------|-----|
| **Overlast** | Litt over In (f.eks. 18 A på B16) | **Termisk** (bimetall) | Sekunder til minutter |
| **Kortslutning** | Svært høy If (hundrevis–tusenvis A) | **Magnetisk** (elektromagnet) | Millisekunder |

FEL § 23 krever at anlegget er beskyttet mot overstrøm. NEK 400 kap. 43 viser **hvordan** vern velges og koordineres — karakteristikk er del av dette.

**Typiske merkingseksempler:**

| Merking | Tolkning |
|---------|----------|
| **B16** | Type B, In = 16 A |
| **C20** | Type C, In = 20 A |
| **D10** | Type D, In = 10 A (høy innrush-toleranse, lavere In) |

⚠️ [VERIFISER: eksakte multiplikatorer for B/C/D mot gjeldende IEC 60898 / NEK 400-tabeller ved seed]

## Forklaring

En **eneste** utløsekurve passer ikke alle laster. Motor og transformator trenger høyere korttidsterskel for **startstrøm** — uten C eller D ville vernet løse ut ved hver oppstart. Boliglast trenger **rask** kortslutningsutløsning — derfor B når innrush er moderat.

Feil karakteristikk gir enten **nuisance tripping** (for lav terskel) eller **utilstrekkelig beskyttelse** (for høy terskel).

Montøren skal sette vern på ny **belysningskurs** (kun LED og stikk i soverom). Kollegaen foreslår **C20** «fordi det er mer robust». Riktig faglig vurdering: dimensjoner **Ib** etter last, velg **In** og kabel etter Iz ≥ In ≥ Ib, velg **B** med mindre lasten har dokumentert høy innrush. C20 uten behov kan gi **for treg** magnetisk utløsning ved kortslutning sammenlignet med B med riktig In.

**Motorexempel (intro):** Kompressor merket startstrøm 7 × In. **B-vern** kan løse ut ved start → vurder **C** eller **D** etter produsent og NEK 400 — **ikke** «bare skru opp In» uten kabelkontroll.

## Viktige begreper

- Tror **B16** bare betyr «16 ampere» — glemmer **B** = karakteristikk
- Velger **D** «for sikkerhets skyld» på all boliglast
- Forveksler **In** (vern) med **Ib** (belastning) og **Iz** (kabel)
- Tror **større vern alltid er tryggere** — oversizing gir dårlig overlastbeskyttelse
- Sier **C og D er like** — D tåler **betydelig høyere** innrush

| Felle | Riktig forståelse |
|-------|-------------------|
| «C20 er alltid bedre enn B16» | Karakteristikk + In må matche **last og kabel** |
| «D på stikkontakt er standard» | Bolig = typisk **B** med mindre spesielt innrush |
| «Overlast og kortslutning løses likt» | Overlast = **termisk**, kortslutning = **magnetisk** |
| «In = max last jeg kan ha» | **Ib** kan være lavere; **Iz** og koordinering avgjør |
| «Vernkarakteristikk er valgfritt» | Feil B/C/D = feil beskyttelse eller nuisance tripping |

## Huskeregler

- **B = bolig/generell** · **C = moderat innrush** · **D = høy innrush**
- Les **hele merkingen** — bokstav + tall
- **Større In er ikke alltid riktig** — sjekk Iz ≥ In ≥ Ib
- Kortslutning skal utløses **raskt** — feil karakteristikk = brannfare

## Oppsummering

Vernkarakteristikk (B/C/D) bestemmer **hvordan** automaten reagerer på strøm — ikke bare **når** nominell grense nås. På ELE3030 møter du typisk scenarioer der montøren må velge riktig bokstav for lasttype, og unngå «D for alt» eller «større vern løser alt». Neste leksjon kobler **In** til kabel (**Iz**) og belastning (**Ib**).',
    12,
    1,
    TRUE,
    '{"learning_objectives":["Skille MCB-karakteristikker B, C og D etter lasttype og innledende strømstøt (inrush)","Tolke merking på automatsikring — f.eks. B16, C20, D10 (karakteristikk + In)","Velge riktig karakteristikk for boliglast, motor og transformator (intro-nivå)","Forklare forskjellen mellom overlast og kortslutning i vernperspektiv","Unngå Phase 1-nivå «B16 betyr 16 A» uten karakteristikk — fokus på når vernet utløser"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- vern-selektivitet/vern-koordinering
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'vern-koordinering',
    'Koordinering In, Iz og Ib',
    'Iz ≥ In ≥ Ib, konsekvenser av for stort og for lite vern, kabelbeskyttelse.',
    '## Introduksjon

- Anvende grunnregelen **Iz ≥ In ≥ Ib** konsekvent
- Forklare konsekvens av **for stort vern** (In > Iz) og **for lite vern** (In < Ib ved normal drift)
- Skille **Ib** (designbelastning), **In** (vernnominell) og **Iz** (kabel strømtålighet)
- Koble vernvalg til kabel dimensjon uten full tabellregning (referanse til P1/NEK-modul)
- Vurdere **oppvarming av kabel** ved overlast når In er for høyt

## Teori

Koordinering mellom kabel og vern er **kjernen i K05** på eksamen. Phase 1 ga intro til Iz ≥ In ≥ Ib. Phase 2 bruker regelen aktivt i **scenario og feilvalg**.

**Definisjoner:**

| Symbol | Hva det er | Typisk kilde |
|--------|------------|--------------|
| **Ib** | Belastningens **driftsstrøm** (hva kursen trenger) | P = U × I × cos φ → I |
| **In** | Vernets **nominelle strøm** (merking B16 → In = 16 A) | Automatsikring |
| **Iz** | Kabelens **strømtålighet** etter tabell + derating | NEK 400 Tillegg 52B |

**Grunnregelen:**

```
Iz ≥ In ≥ Ib
```

**Tolkning i praksis:**

1. Beregn eller estimer **Ib** for kursen
2. Velg **In** ≥ Ib (med margin — vern skal ikke ligge på 100 % kontinuerlig)
3. Velg kabel slik at **Iz** ≥ In
4. Verifiser **kortslutningsutløsning** separat (Zs / Ik min) — jording-modulen og NEK 400 kap. 41

**For stort vern (In for høy i forhold til Iz eller Ib):**

| Problem | Konsekvens |
|---------|------------|
| **In > Iz** | Kabel kan **overopphetes** — vern beskytter ikke kabelen ved overlast |
| **In >> Ib** | Kabel kan bære overlast **lenge** før termisk utløsning — brannfare |
| Eksamen: «B25 på 2,5 mm² med Ib = 14 A, Iz = 21 A» | **In = 25 > Iz = 21** → **UFORSVARLIG** |

**For lite vern (In for lav):**

| Problem | Konsekvens |
|---------|------------|
| **In < Ib** | **Nuisance tripping** — vern løser ved normal drift |
| Eksamen: «B10 på komfyrkurs Ib = 16 A» | Uakseptabelt — kursen kan ikke drives |

**Typisk god praksis (bolig, veiledende):**

- **In** litt over **Ib** (f.eks. Ib = 14 A → B16)
- **Iz** ≥ In med margin (2,5 mm² ref. B1/B2 ≈ 21 A → B16 OK)

⚠️ [VERIFISER: Iz-verdier mot aktuell NEK 400-tabell og forlegning i oppgavetekst]

**Koordinering er ikke «velg største vern»:**

Montøren sier «B20 for sikkerhets skyld» på kurs med Ib = 12 A og 1,5 mm² (lav Iz). Vernet **løser ikke** ved kortslutning raskt nok, eller In > Iz — **to separate feil** som eksamen tester.

## Forklaring

Kabel og vern må **jobbe sammen**. Vernet er kabelens «siste forsvar» ved overlast. Hvis vernet er for stort, er kabelen **forsvarsløs** mot termisk skade. Hvis vernet er for lite, er anlegget **ubrukelig**.

FEL krever forsvarlig vern; NEK 400 gir **tallregelen** montøren slår opp og dokumenterer.

**Varmtvannsbereder 230 V, 3000 W, cos φ ≈ 1:**

Ib = P / U = 3000 / 230 ≈ **13 A**

Montøren velger **B16** og **2,5 mm²** (Iz ≈ 21 A etter tabell for valgt forlegning).

Sjekk: Iz (21) ≥ In (16) ≥ Ib (13) → **OK**

Feil kollegaforslag: **B25** «for margin» uten å sjekke — In = 25 nærmer seg eller overstiger Iz avhengig av forlegning → **avvis**.

## Viktige begreper

- Sjekker bare **In ≥ Ib** og glemmer **Iz ≥ In**
- Tror **B20 alltid OK** på 2,5 mm²
- Forveksler **sikring 20 A** med **automat B20** uten karakteristikk (samme In-prinsipp, ulik standard)
- Glemmer at **oppvarming** er problemet — ikke «strømmen går»
- Bruker **Ib = In** som mål — ingen driftsmargin

| Felle | Riktig forståelse |
|-------|-------------------|
| «In = 20 A, da holder 2,5 mm²» | Må sjekke **Iz** for forlegning — ikke anta |
| «Større vern = tryggere» | **In > Iz** = kabel ubeskyttet |
| «Vern løser ut, så det er OK» | **Nuisance tripping** = In for lavt |
| «Iz er det samme som In» | **Iz** = kabel · **In** = vern |
| «Bare regn P/U, resten ordner seg» | Full kjede: **Ib → In → Iz** |

## Huskeregler

- **Iz ≥ In ≥ Ib** — memorer rekkefølgen
- Regn **Ib** først · velg **In** · verifiser **Iz**
- **In > Iz** = avvis alltid
- Kortslutning krever **egen sjekk** (Zs) — ikke bare denne regelen

## Oppsummering

Iz ≥ In ≥ Ib er **eksamensformelen** for kabel/vern-koordinering. Phase 2 tester om du kan **anvende** den i scenario, ikke bare recitere den. Feil vern størrelse er enten **for stor** (kabel brann) eller **for liten** (tripping). L3 flytter fokus til **hvilken vern** som skal løse når flere vern er i serie.',
    12,
    2,
    TRUE,
    '{"learning_objectives":["Anvende grunnregelen Iz ≥ In ≥ Ib konsekvent","Forklare konsekvens av for stort vern (In > Iz) og for lite vern (In < Ib ved normal drift)","Skille Ib (designbelastning), In (vernnominell) og Iz (kabel strømtålighet)","Koble vernvalg til kabel dimensjon uten full tabellregning (referanse til P1/NEK-modul)","Vurdere oppvarming av kabel ved overlast når In er for høyt"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- vern-selektivitet/selektivitet-grunnlag
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'selektivitet-grunnlag',
    'Selektivitet — grunnprinsipp',
    'Strøm-, tids- og energiselektivitet — lokal feil skal tas av lokal vern.',
    '## Introduksjon

- Forklare **selektivitet** — vernet nærmest feilen skal løse ut først
- Skille **strøms-**, **tids-** og **energiselektivitet** (oversikt)
- Begrunne hvorfor **hele tavle** ikke skal mørklegges ved lokal kortslutning
- Gjenkjenne selektivitetskrav i **bolig og næring** (oversikt)
- Unngå Phase 1-nivå «30 mA før 300 mA» alene — det er **RCD-selektivitet** (L4)

## Teori

**Selektivitet (selectivity)** = koordinert utløsning slik at **minst mulig** av anlegget kobles ut ved feil.

**Mål:**

- **Lokal feil** → **lokal vern** løser
- **Oppstrøms vern** skal **ikke** løse samtidig (ideelt) eller senere (akseptabelt backup)

**Tre mekanismer (oversikt til ELE3030):**

| Type | Prinsipp | Typisk bruk |
|------|----------|-------------|
| **Strømselektivitet** | Oppstrøms vern har **høyere In** eller **høyere terskel** — kortslutningsstrøm i grenseland løser bare gruppevern | MCB-hierarki |
| **Tidsselektivitet** | Oppstrøms vern har **forsinkelse** (tidsforsinkelse, selektiv hovedvern) | Tavle, næring |
| **Energiselektivitet** | Spesialvern begrenser **let-through energy** — industri, kraftige kortslutninger | Utover vanlig bolig |

**Enkel boligmodell:**

```
Inntak/hovedvern (høyere In, evt. forsinkelse)
    └── Gruppevern kurs 1 (lavere In)
    └── Gruppevern kurs 2
    └── ...
```

Ved kortslutning **på kurs 2** skal **gruppevernet for kurs 2** løse — ikke hovedvern (forutsatt riktig koordinering).

**Ikke-selektivt (dårlig):**

- Kortslutning i **ett soverom** → **hele leiligheten** mørk
- Vanskelig **feilsøking** — hvilken kurs feilet?
- Lengre **nedetid** for hele anlegget

**Selektivitet vs. backup:**

- **Selektivt:** Bare gruppevern løser
- **Backup (cascade):** Gruppe + hoved løser — **dårligere**, men hoved skal tåle kortslutning uten skade
- Eksamen: «Hovedvern skal **ikke** løse ved feil på enkeltkurs» = **selektivitetskrav**

**Kobling til karakteristikk (L1):**

Hvis gruppevern er **B16** og hovedvern **B25**, kan strømselektivitet oppnås fordi kortslutningsstrøm **Ik** ved kursfeil er **høy nok** til å nå B16s magnetiske utløser (**Im**), mens B25 **ikke** når Im — **avhengig av Ik, Im og kurser**. Full beregning er utover ELE3030 — **prinsipp** er eksamensnivå.

## Forklaring

Uten selektivitet mister **hele bygningen** strøm ved **en liten feil**. For næring betyr det produksjonsstopp; for bolig at kjøleskap og alarm mister strøm når **stikkontakt kortsluttes**.

Selektivitet begrenser **omfang** og gjør **feilsøking** mulig — du vet hvilken kurs som løste ut.

Leilighet: kortslutning i **stikk på barnerom**. **B16 gruppevern** løser — kun barnerom mister strøm. Resten av leiligheten har strøm. Montøren finner feilen lokalt.

**Uten selektivitet:** **Hovedvern 63 A** løser også → hele leiligheten mørk → eier ringer «alt er borte» → feilsøking tar lengre tid.

## Viktige begreper

- Tror selektivitet = **«minst mulig strøm»** (forveksler med energieffektivitet)
- Sier **«automatisk selektivitet»** finnes uten koordinering — **feil**
- Forveksler **selektivitet** med **redundans** (to vern på samme kurs)
- Glemmer at **tidsforsinkelse** er et selektivitetsverktøy
- Tror **alle vern skal løse** ved kortslutning — **motsatt** av selektivitet

| Felle | Riktig forståelse |
|-------|-------------------|
| «Selektivitet = 30 mA før 300 mA» | Det er **RCD-selektivitet** — egen leksjon (L4) |
| «Større hovedvern = automatisk selektivt» | Krever **koordinering** (In, tid, energi) |
| «Hele huset mørkt er OK» | **Dårlig selektivitet** — lokal feil skal være lokal |
| «Selektivitet gjelder bare industri» | Også **bolig** — MCB + RCD hierarki |
| «Kortslutning løser alltid alt» | **Kun riktig vern** skal løse først |

## Huskeregler

- **Lokal feil → lokal vern**
- Strøm · tid · energi — **tre veier** til selektivitet
- Selektivitet ≠ RCD — men **RCD kan** koordineres selektivt (L4)
- «Alt mørkt» = **rødt flagg** i scenario

## Oppsummering

Selektivitet handler om **omfang** — hvor mye av anlegget som kobles ut. På eksamen tester de om du forstår at **gruppevern** skal ta lokal feil, og at «automatisk selektivitet» uten planlegging er en **distraktor**. RCD-spesifikke hierarkier behandles i L4.',
    10,
    3,
    TRUE,
    '{"learning_objectives":["Forklare selektivitet — vernet nærmest feilen skal løse ut først","Skille strøms-, tids- og energiselektivitet (oversikt)","Begrunne hvorfor hele tavle ikke skal mørklegges ved lokal kortslutning","Gjenkjenne selektivitetskrav i bolig og næring (oversikt)","Unngå Phase 1-nivå «30 mA før 300 mA» alene — det er RCD-selektivitet (L4)"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- vern-selektivitet/selektivitet-rcd
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'selektivitet-rcd',
    'Selektivitet mellom RCD-er',
    '30 mA vs 300 mA, S-type, RCD-hierarki og jordfeil-scenarioer.',
    '## Introduksjon

- Beskrive **300 mA hoved-RCD** vs. **30 mA gruppe-RCD** — ulike formål
- Forklare **tidsforsinkelse (S-type / selektiv RCD)** i vernhierarki
- Løse **scenario** med jordfeil på én kurs — hvilket vern løser?
- Skille **personvern (30 mA)** fra **brannvern (300 mA)** — oversikt
- Unngå Phase 1-gjenkalling uten dybde — **hvorfor** og **når** feil hierarki feiler

## Teori

Phase 1 introduserte: «30 mA gruppe før 300 mA hoved ved jordfeil på kurs.» Phase 2 utdyper **formål**, **tidsforsinkelse** og **feilscenarier**.

I NEK 400:2022 ligger **funksjonelle krav** til beskyttelse mot sjokk i **NEK 400-4-41** (kap. 411). **Valg og montasje** av RCD — inkl. krav til selektiv koordinering mellom jordfeilvern — er i **NEK 400-5-53** (kap. **531** for utstyr, kap. **536** for koordinering/selektivitet).

**RCD — grunnleggende (repeter kort):**

RCD utløser ved **differanse** mellom strøm inn og ut på L/N (typisk IΔn = 30 mA eller 300 mA).

**Typisk bolighierarki:**

| Nivå | IΔn | Formål |
|------|-----|--------|
| **Gruppe-RCD** | **30 mA** | **Personbeskyttelse** — rask utkobling ved jordfeil på utsatte kurser |
| **Hoved-RCD** | **300 mA** (ev. 100 mA) | **Brannbeskyttelse** — oppdager større jordfeil, backup, ikke primær personvern på gruppe |

**Selektivt RCD-opplegg (ideal):**

Jordfeil **på bad-kurs** (under 30 mA RCD):

1. **30 mA gruppe-RCD** løser — kun bad mister strøm
2. **300 mA hoved-RCD** står (feilstrøm under 300 mA terskel, eller tidsforsinkelse)

**Uten selektivitet:**

- Jordfeil på bad → **300 mA hoved** løser først → **hele boligen** mister strøm
- Dårligere personbeskyttelse og feilsøking

**Tidsforsinkelse (S-type / selektiv):**

Hoved-RCD kan ha **forsinket utløsning** (typisk **40 ms** for 30 mA-feil i underordnet vern — ⚠️ [VERIFISER: tider mot aktuell norm]) slik at **underordnet 30 mA RCD** rekker å koble ut først.

**Viktig skille:**

| RCD-type | Ikke forveksle med |
|----------|-------------------|
| 30 mA | «Brann-RCD alene er nok» — **personvern krever 30 mA** der FEL/NEK krever det |
| 300 mA | «Personvern» — **300 mA er for brann/feilbegrensning**, ikke direkte berøringssbeskyttelse |

**Scenario — jordfeilstrøm 25 mA:**

- Oppstår på kurs bak **30 mA RCD** → **30 mA løser** (25 mA > terskel med toleranse — ⚠️ [VERIFISER: utløsegrense 0,5×–1× IΔn])
- **300 mA hoved** løser **ikke** (under 300 mA)

**Scenario — jordfeilstrøm 150 mA (isolasjonssvikt hovedkurs):**

- Kan løse **300 mA hoved** — riktig nivå for **større feil**
- Gruppe-RCD kan også løse hvis i samme gren

**Kombinasjon MCB + RCD:**

Typisk **RCBO** (kombi) på enkeltkurs eller **RCD + MCB** i serie. Selektivitet gjelder **hele kjeden** — feil vern rekkefølge kan gi **total utkobling**.

## Forklaring

30 mA gir **rask utkobling** ved farlig berøringsspenning — 300 mA alene er **for grov** for personvern på de fleste kurser. 300 mA fanger **større jordfeil** og begrenser brann. **Hierarki** sikrer at **minst mulig** kobles ut og **riktig vern** tar riktig feil.

**Nytt bad, våtrom:** Montøren plasserer **30 mA RCBO** på badekurs. **300 mA hoved-RCD** står i inntak. Ved jordfeil i varmekabler på bad skal **RCBO** løse — resten av boligen har strøm. Verifiser **selektivitet** mot produsentdata ved tvil (næring).

**Feil:** Kun **300 mA hoved** på badkurs uten 30 mA der krevd → **brudd på personbeskyttelse** — ikke «selektivitetsproblem» alene, men **lovbrudd**.

## Viktige begreper

- Tror **300 mA erstatter 30 mA** på våtrom
- Sier **«RCD er RCD»** — **IΔn** avgjør formål
- Glemmer **tidsforsinkelse** ved selektiv hoved-RCD
- Tror **jordfeil alltid løser hoved** — feil hierarki
- Forveksler **RCD** med **MCB** selektivitet

| Felle | Riktig forståelse |
|-------|-------------------|
| «300 mA er nok overalt» | **30 mA** der FEL/NEK krever personvern |
| «30 mA hoved er best» | Kan gi **nuisance** + **mister brannnivå** i hierarki |
| «S-type er valgfritt pynt» | **Tidsselektivitet** for koordinering |
| «Jordfeil = alltid alt ut» | **Gruppe-RCD** skal ta lokal jordfeil |
| «RCBO gjør selektivitet unødvendig» | RCBO på kurs + hoved krever fortsatt **plan** |

## Huskeregler

- **30 mA = person** · **300 mA = brann/backup** (oversikt)
- **Lokal jordfeil → lokal RCD**
- **S-type / forsinkelse** = tid-selektivitet mellom RCD
- Sjekk **FEL/NEK** for hvor 30 mA er **påkrevd**

## Oppsummering

RCD-selektivitet er **high-frequency** på ELE3030 — ofte som scenario «hva skjer ved jordfeil på kurs X?». Husk **30 mA før 300 mA** med **formål**, ikke bare som slogan. L5 plasserer dette i **hoved- vs. gruppevern**-strukturen i tavlen.',
    12,
    4,
    TRUE,
    '{"learning_objectives":["Beskrive 300 mA hoved-RCD vs. 30 mA gruppe-RCD — ulike formål","Forklare tidsforsinkelse (S-type / selektiv RCD) i vernhierarki","Løse scenario med jordfeil på én kurs — hvilket vern løser?","Skille personvern (30 mA) fra brannvern (300 mA) — oversikt","Unngå Phase 1-gjenkalling uten dybde — hvorfor og når feil hierarki feiler"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- vern-selektivitet/hoved-gruppe
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'hoved-gruppe',
    'Hovedvern vs. gruppevern',
    'Feilplassering i tavle, enlinjeskjema, Icn og bussfeil vs. kursfeil.',
    '## Introduksjon

- Skille **hovedverns** og **gruppeverns** rolle i fordelingstavle
- Vurdere selektivitet ved **kortslutning i tavle** vs. **kortslutning på kurs**
- Tolke **enlinjeskjema** med vernhierarki (hoved → underfordeling → gruppe)
- Plassere **RCD og MCB** riktig i hierarki (oversikt)
- Koble til Phase 1 `fordelingstavle` og `inntak-kurser` uten å repetere tavleoppbygging

## Teori

**Vernhierarki — typisk bolig:**

```
Nett → Måler → Hovedbryter/hovedvern (In høy, f.eks. 63 A)
              → [300 mA RCD hoved] (valg/struktur)
              → Gruppevern 1 (B16) → [30 mA RCD] → Kurser
              → Gruppevern 2 (B10)
              → ...
```

**Hovedvern — funksjoner:**

- Beskytter **hele installasjonen** mot overbelastning
- **Isolerer** anlegg for vedlikehold (hovedbryter)
- **Koordinerer** med nett/inntak (kabel dimensjon inntak)
- Skal **bryte** kortslutningsstrøm ved feil i tavle — **Icn** (bryteevne) dimensjonert for forventet **Ik** i tavlen. **Rask utkobling på kurs** (Zs / **Ia**) er egen sjekk — se jording-modulen

**Gruppevern — funksjoner:**

- Beskytter **en kurs** eller **gruppe kurser**
- **Selektivt** skal løse ved feil **nedstrøms** uten at hoved løser
- Typisk **lavere In** enn hoved

**Kortslutning i tavle vs. på kurs:**

| Feilplassering | Forventet utløsning |
|----------------|---------------------|
| **På kurs** (stikk, kabel i vegg) | **Gruppevern** for den kursen |
| **Mellom gruppevern og uttak** | **Gruppevern** |
| **I tavle** på kurs-side av gruppevern | **Gruppevern** (kortslutning høy nok) |
| **På hovedsiden** / buss | **Hovedvern** — kan ikke forvente gruppevern selektivt |

**Enlinjeskjema — lesetips til eksamen:**

1. Identifiser **inntak** og **hovedvern** (øverst/venstre)
2. Følg **grener** til **gruppevern**
3. Se **RCD-plassering** — før eller etter MCB, felles eller per kurs
4. Ved feil: «Hvor i skjemaet er feilen?» → bestem **hvilket vern**

**Typisk spørsmål:** «Kortslutning mellom fase og nøytral **i tavle etter B16**» → **B16 løser**, hoved står (ideal selektivitet).

**Underfordeling (næring, intro):**

```
Hoved → Underfordeling hovedvern → Gruppevern
```

Selektivitet kreves **på hvert nivå** — ikke bare bolig.

## Forklaring

Tavlen er **senteret** for vernkoordinering. Hovedvern beskytter **inntakskabel** og **total belastning**. Gruppevern **segmenterer** feil. Uten tydelig hierarki blir **feilsøking** og **drift** dyrere.

Montøren feilsøker: «Hele leiligheten mister strøm når jeg kobler inn microbølgeovn på kjøkken.» Sjekkliste: **Er det jordfeil eller overlast?** Mål **jordfeilstrøm**. Hvis **hoved-RCD 300 mA** løser, men **gruppe-RCD 30 mA** ikke er i kjeden for kjøkken → **feil RCD-plassering** eller **feil i hierarki** — ikke «ovnen er defekt» alene.

## Viktige begreper

- Plasserer **hovedvern** som svar på **kursfeil** i scenario
- Forveksler **hovedbryter** (isolasjon) med **vernfunksjon** alene
- Leser **enlinjeskjema** uten å følge **strømvei**
- Glemmer **RCD** i hierarki — ser bare MCB
- Tror **ett vern** kan dekke alt selektivt uten **undervern**

| Felle | Riktig forståelse |
|-------|-------------------|
| «Hovedvern ved stikkfeil» | **Gruppevern** — med mindre feil er i tavle foran gruppe |
| «RCD alltid etter hoved» | Avhenger av **selektiv plan** — tegn skjema |
| «B16 og B63 er selektive automatisk» | Krever **Ik, Im, tid, In**-vurdering — prinsipp, ikke garanti |
| «Underfordeling = bolig» | Næring — **samme prinsipp** |
| «Hovedvern = størst mulig» | Hoved dimensjoneres etter **inntak og total Ib** |

## Huskeregler

- **Hoved** = hele anlegg · **Gruppe** = en kurs/gruppe
- **Feil på kurs → gruppevern**
- Les **enlinjeskjema** fra inntak nedover
- **RCD** inngår i hierarki — ikke separat «magisk» lag

## Oppsummering

Hoved- og gruppevern er **roller**, ikke bare størrelser. Eksamen tester **plassering i hierarki** — særlig med enlinjeskjema og «hva skjer ved feil her?». L6 samler **typiske feil** og **sjekkliste** for prøven.',
    10,
    5,
    TRUE,
    '{"learning_objectives":["Skille hovedverns og gruppeverns rolle i fordelingstavle","Vurdere selektivitet ved kortslutning i tavle vs. kortslutning på kurs","Tolke enlinjeskjema med vernhierarki (hoved → underfordeling → gruppe)","Plassere RCD og MCB riktig i hierarki (oversikt)","Koble til Phase 1 `fordelingstavle` og `inntak-kurser` uten å repetere tavleoppbygging"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- vern-selektivitet/vern-feil
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'vern-feil',
    'Feil vernvalg — konsekvenser og eksamen',
    'Typiske feil, sjekkliste, FEL § 12 verifikasjon og integrerte eksamensscenarioer.',
    '## Introduksjon

- Identifisere **typiske feil**: oversized vern, feil B/C/D, manglende RCD, dårlig selektivitet
- Kjenne **konsekvenser**: brann, nuisance tripping, manglende beskyttelse, total utkobling
- Gjenkjenne **eksamensdistraktorer** («automatisk selektivitet», «større vern er tryggere»)
- Anvende **sjekkliste for vernvalg** under prøve
- Skille **symptom** (tripping) fra **årsak** (feil vern vs. feil last vs. jordfeil)

## Teori

**Typiske feil vernvalg — oppslagstabell:**

| Feil | Symptom/konsekvens | Eksamen |
|------|-------------------|---------|
| **In > Iz** | Kabel brann ved overlast | «B25 på 2,5 mm², Iz=21» |
| **In << Ib** | Nuisance tripping | «B10 på 16 A last» |
| **D på bolig uten innrush** | Treg kortslutningsutløsning | «D20 på belysning» |
| **B på motor med høy start** | Tripping ved start | «B16 på kompressor» |
| **Kun 300 mA, mangler 30 mA** | Personvern mangler | Våtrom, utendørs |
| **300 mA løser før 30 mA** | Hele huset mørkt | Jordfeil-scenario |
| **«Automatisk selektivitet»** | Ingen plan — cascade | Distraktor |
| **Vern uten kortslutningssjekk** | Zs / **Ia** (Ik min) ikke oppfylt | Zs for høy (jording-modul) |

**Sjekkliste — vernvalg på eksamen (5 steg):**

1. **Hva er feiltypen?** Overlast · kortslutning · jordfeil
2. **Ib?** Regn last (P/U) eller oppgitt
3. **Iz ≥ In ≥ Ib?** Kabel og vern koordinert
4. **B/C/D?** Lasttype og innrush
5. **Selektivitet?** Hvilket vern skal løse — MCB og RCD

**Verifikasjon (FEL § 12):**

Ved ferdigstillelse skal vern **prøves** — funksjon, ikke bare visuell inspeksjon. Feil vern oppdages ved **måling** (loop, RCD-test) — ikke alltid ved første drift.

**Symptom vs. årsak — eksamensstrategi:**

| Symptom bruker beskriver | Mulige årsaker (ikke bare én) |
|--------------------------|-------------------------------|
| «Sikringen løser hele tiden» | Overlast (In for lavt) · jordfeil · feil RCD · delvis kortslutning |
| «Alt mørkt ved liten feil» | Dårlig selektivitet · feil RCD-nivå |
| «Vern løser ikke ved kortslutning» | In > Iz · feil D · Zs for høy |
| «Det lufter brent» | In >> Ib · In > Iz · termisk skade |

**Phase 2-modulens avgrensning:**

| Dekkes her | Dekkes andre steder |
|------------|---------------------|
| Vern B/C/D, In/Ib/Iz, selektivitet | **NEK 400:** full Iz-tabell |
| RCD-hierarki | **Jording:** Zs, PE |
| Feil vern konsekvens | **P1:** intro selektivitet |

## Forklaring

Feil vern er **silent killer** — anlegget kan «virke» til det **ikke** gjør det. Oversized vern **skjuler** overlast inntil kabel er skadet. Undersized vern **maskerer** ikke feil — men gir **driftsproblemer**. Eksamen tester om montøren **gjenkjenner** feilen før den bygges inn.

## Viktige begreper

- Velger **første svar** som nevner «vern» uten å sjekke **In/Iz**
- Biter på **«automatisk selektivitet»**
- Glemmer **RCD** i jordfeil-scenario
- Tror **tripping = for lite vern** alltid — kan være **jordfeil** eller **kortslutning**
- Ignorerer **karakteristikk** (B/C/D) i feilvalg-spørsmål

## Oppsummering

L6 er **integrasjon** — eksamen blander ofte vern, kabel, RCD og selektivitet i **ett scenario**. Modulen gir deg **gjenkjenningsmønstre** og **sjekkliste**, ikke alle tall i hodet. Gå tilbake til L1–L5 for detaljer; på prøven vinner **systematisk eliminering** av distraktorer.',
    10,
    6,
    TRUE,
    '{"learning_objectives":["Identifisere typiske feil: oversized vern, feil B/C/D, manglende RCD, dårlig selektivitet","Kjenne konsekvenser: brann, nuisance tripping, manglende beskyttelse, total utkobling","Gjenkjenne eksamensdistraktorer («automatisk selektivitet», «større vern er tryggere»)","Anvende sjekkliste for vernvalg under prøve","Skille symptom (tripping) fra årsak (feil vern vs. feil last vs. jordfeil)"],"competence_refs":["K05"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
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
SELECT slug, title FROM public.modules WHERE slug = 'vern-selektivitet';

SELECT l.slug, l.title, l.estimated_minutes,
       (l.metadata->>'content_version') AS content_version
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'vern-selektivitet'
ORDER BY l.sort_order;

SELECT COUNT(*) AS vern_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'vern-selektivitet';
-- Expected: 6