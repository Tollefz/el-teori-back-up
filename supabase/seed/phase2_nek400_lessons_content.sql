-- Phase 2 NEK 400 — module + lesson content
-- Run after apply_all.sql / dev_content.sql (learning_goal teoriprove-elektriker must exist)
-- Source: docs/THEORY_NEK400_PHASE2.md v1.0.1 · content_version 1.0.0
-- Regenerate: node scripts/generate_phase2_nek400_seed.mjs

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
    'nek-400-normer',
    'NEK 400 og installasjonsnormer',
    'Forholdet mellom FEL og NEK 400, normstruktur, tabelloppslag og praktisk anvendelse av installasjonsnormen i typiske elektrikeroppgaver.',
    6,
    0.1000,
    TRUE,
    TRUE,
    '{"phase":2,"competence_refs":["K01","K02"],"content_version":"1.0.0","review_status":"approved"}'::jsonb
  )
  ON CONFLICT (learning_goal_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    sort_order = EXCLUDED.sort_order,
    exam_weight = EXCLUDED.exam_weight,
    is_required = EXCLUDED.is_required,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'nek-400-normer';

  -- nek-400-normer/fel-nek-forhold
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'fel-nek-forhold',
    'FEL og NEK 400 — forhold og hierarki',
    'FEL setter minstekrav; NEK 400 viser anerkjent praksis — hierarki og § 10.',
    '## Introduksjon

- Forklare at **FEL setter minstekrav** og **NEK 400 viser anerkjent praksis**
- Skille **lov/forskrift**, **norm** og **internkontroll**
- Beskrive FEL § 10 — at andre løsninger er tillatt ved dokumentert tilsvarende sikkerhet
- Vurdere når NEK 400 er referansen i praksis (nesten alltid ved ny installasjon)
- Unngå eksamensfeller som blander FEL, NEK og bedriftens egne rutiner

## Teori

I norsk elektrofag opererer du med tre lag som ofte forveksles på teoriprøven:

| Lag | Hva det er | Bindende? | Eksempel |
|-----|------------|:---------:|----------|
| **FEL** | Forskrift (lovfestet) | **Ja** — juridisk krav | «Anlegget skal være forsvarlig» |
| **NEK 400** | Norm (anerkjent praksis) | **Metode** — standard vei til FEL | «Slik dimensjonerer du kabel etter tabell» |
| **Internkontroll** | Bedriftens system | **Ja** — for virksomheten | «Vår 5-stegs LOTO-sjekkliste» |

**FEL § 10** sier at installasjon etter **NEK 400** normalt oppfyller FEL. Det betyr ikke at NEK er «valgfritt» — det betyr at NEK er den **forventede metoden**. Avviker du fra NEK, må du **dokumentere** at løsningen gir tilsvarende sikkerhet. Det er sjeldent i vanlig bolig/næring, men viktig å kjenne til på eksamen.

**Hierarki i praksis:**

```
El-tilsynsloven
    └── FEL (hva som SKAL oppfylles)
            └── NEK 400 (hvordan du GJØR det)
                    └── Prosjekterende/montørs valg (kabel, vern, forlegning)
                            └── Internkontroll (rutiner, dokumentasjon)
```

**FEL sier *at* anlegget skal beskyttes mot overstrøm, jordfeil og sjokk.** NEK 400 kap. 41–43 sier *hvordan* — vernvalg, RCD og utkoblingstid; **kap. 52 / Tillegg 52B** gir tabeller for strømføring.

**Internkontroll** (internkontrollforskriften) sier at bedriften skal ha systemer for å etterleve regelverket. Det er **ikke** en erstatning for FEL eller NEK — det er **hvordan bedriften organiserer** etterlevelsen.

## Forklaring

FEL alene kan ikke beskrive hver eneste kabeldimensjon og vernkombinasjon — den ville bli uleselig og umulig å oppdatere. **NEK 400** samler faglig erfaring fra hele bransjen i tabeller, figurer og krav som montøren kan slå opp i.

Uten tydelig skille mellom **krav** (FEL) og **metode** (NEK) ville det være uklart om avvik fra tabell er lovlig. § 10 gir rom for innovasjon, men sikrer at **sikkerhetsnivået aldri senkes** — bare dokumenteres annerledes.

Internkontroll finnes fordi **lov og norm ikke sier hvordan akkurat din bedrift fyller ut risikoskjema kl. 07:00 mandag** — men DSB og Arbeidstilsynet krever at du **kan vise** at dere gjør det systematisk.

Montøren skal legge ny kurs til garasje. Kollegaen sier: «Vi har alltid brukt 2,5 mm² og B16 — det holder.»

**Riktig faglig vurdering:**

1. **FEL § 23** krever beskyttelse mot overstrøm — kabelen skal tåle belastningen
2. **NEK 400 kap. 52** + tabeller sier *hvor mye* 2,5 mm² tåler — avhengig av **forlegning** og **temperatur**
3. Garasje = ofte **kaldere** om vinteren, men kabel i isolert yttervegg kan gi **høyere omgivelsestemperatur** → lavere Iz
4. **Internkontroll:** Bedriften krever kursfortegnelse og dimensjonsnotat før tavlearbeid

**Konklusjon:** «Alltid 2,5 mm²» er **ikke** faglig argument — **tabelloppslag etter NEK 400** er. FEL sier det *skal* være trygt; NEK sier *hvordan* du beviser det.

## Viktige begreper

- Tror NEK 400 er **lov** på lik linje med FEL
- Tror **internkontroll** erstatter FEL-krav
- Sier «NEK er bare anbefaling, jeg kan ignorere den» — NEK er **standardmetode**; avvik krever dokumentasjon
- Forveksler **samsvarserklæring** (FEL) med **kursfortegnelse** (NEK/dokumentasjon)
- Tror FEL og NEK **motstrider** hverandre — de utfyller hverandre

| Felle | Riktig forståelse |
|-------|-------------------|
| «NEK 400 = lov» | NEK er **norm/metode** — FEL er **forskrift** |
| «Internkontroll = ingenting» | Internkontroll er **pålagt system** for etterlevelse |
| «§ 10 betyr NEK er valgfritt» | NEK er **normal vei** — avvik krever **dokumentert** tilsvarende sikkerhet |
| «FEL sier hvordan jeg legger kabel» | FEL sier **at** det skal være forsvarlig — NEK sier **hvordan** |
| «Bedriftens rutine overstyrer NEK» | Rutiner kan være **strengere**, aldri **slappere** enn FEL |

## Huskeregler

- **FEL = must** · **NEK = how** · **Internkontroll = vårt system**
- Samsvarserklæring sier anlegget oppfyller **FEL** — NEK er grunnlaget i praksis
- Avvik fra NEK → dokumenter tilsvarende sikkerhet (§ 10)
- På eksamen: spør «Er dette et **krav** (FEL) eller en **metode** (NEK)?»

## Oppsummering

NEK 400 er montørens **arbeidsbok** for å oppfylle FEL. På teoriprøven tester ELE3030 om du skiller **hva loven krever** fra **hvordan normen viser det** — og om du forstår at «vi har alltid gjort sånn» ikke er et regelverksargument. Lær hierarkiet først; resten av modulen bygger på det.',
    12,
    1,
    TRUE,
    '{"learning_objectives":["Forklare at FEL setter minstekrav og NEK 400 viser anerkjent praksis","Skille lov/forskrift, norm og internkontroll","Beskrive FEL § 10 — at andre løsninger er tillatt ved dokumentert tilsvarende sikkerhet","Vurdere når NEK 400 er referansen i praksis (nesten alltid ved ny installasjon)","Unngå eksamensfeller som blander FEL, NEK og bedriftens egne rutiner"],"competence_refs":["K01","K02"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- nek-400-normer/nek-struktur
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'nek-struktur',
    'NEK 400 — struktur og kapitteloversikt',
    'Navigere i NEK 400s kapittelstruktur og finne krav om beskyttelse og dimensjonering.',
    '## Introduksjon

- Navigere i NEK 400s **hovedstruktur** (NEK 400-1 … 400-8 + spesialdeler)
- Finne krav om **beskyttelse**, **jording**, **dimensjonering** og **våtrom**
- Bruke **innholdsfortegnelse** og **emneindeks** — ikke bla tilfeldig
- Kjenne at NEK 400 er **modulær** — hovednorm + delnormer (NEK 400-7-701 osv.)
- Koble FEL kap. V (sikkerhetskrav) til riktige NEK-kapitler

## Teori

NEK 400:2022 følger **IEC 60364**-strukturen. Den er delt i **hoveddeler** (NEK 400-1 … 400-6) og **spesialnormer** (NEK 400-7, 400-8). Kapittelnummer som **41, 43, 52, 54** brukes fortsatt i faglig språk — de ligger i henholdsvis del 4 og 5.

**Hoveddeler (NEK 400:2022 — oversikt):**

| Del | Typiske kapitler | Innhold |
|-----|------------------|---------|
| **NEK 400-1** | — | Grunnleggende prinsipper, virkeområde |
| **NEK 400-3** | kap. 31 | Valg av systemer, nettform |
| **NEK 400-4** | kap. 41, 42, 43, 44 | Beskyttelse — sjokk, termisk, overstrøm, overspenning |
| **NEK 400-5** | kap. 52, 54 | Ledningssystemer, jording, forlegning, tabeller |
| **NEK 400-6** | — | Verifikasjon og prøving |
| **NEK 400-7 / 400-8** | 7-701, 7-712, 7-722 … | Spesialinstallasjoner og -områder |

**Spesialdeler du møter ofte:**

| Norm | Tema |
|------|------|
| **NEK 400-7-701** | Våtrom — badekar og dusj (soner, IP, SELV) |
| **NEK 400-7-712** | Solcelleanlegg (intro) |
| **NEK 400-7-722** | Forsyning av elektriske kjøretøy (lading) |
| **NEK 400-5 kap. 512 / 522** | Ytre påvirkninger, IP-grad, valg av kapsling |

> **Merk eldre utgaver:** I NEK 400 før 2022 het våtrom ofte **NEK 400-722**. I **NEK 400:2022** er **722 = elbillading** og våtrom er **7-701**. På ELE3030: svar **7-701** for bad/dusj.

**Slik finner du frem:**

1. **Innholdsfortegnelse** — start med spørsmålstype (f.eks. «våtrom» → **7-701**)
2. **Emneindeks** — søk begrep (f.eks. «jordfeilvern», «spenningfall»)
3. **Kryssreferanser** — kap. 52 viser ofte til kap. 43 (vern) og kap. 54 (jording)

**FEL ↔ NEK-kobling (typisk eksamen):**

| FEL (krav) | NEK 400 (metode) |
|------------|------------------|
| § 20–21 Beskyttelse mot sjokk | Kap. 41 |
| § 23 Overstrøm | Kap. 43 |
| § 22 Termiske virkninger / kabel | Kap. 52 / Tillegg 52B |
| § 27 Spenningfall | Kap. 52 + beregning |
| Våtrom | NEK 400-7-701 |

## Forklaring

Modulær struktur gjør at **våtromskrav kan oppdateres** uten å skrive om hele normen. Montøren som skal montere stikk på bad trenger **NEK 400-7-701** — ikke hele normsamlingen.

Tabellene samles i **kap. 52** fordi **strømtålighet alltid avhenger av hvordan kabelen legges** — det er umulig å gi ett tall per tverrsnitt uten forlegningskontekst.

Kunden vil ha **utendørs stikk** på terrasse. Montøren åpner NEK 400:

1. **Ytre påvirkning** → NEK 400-5 kap. 512 / 522 (IP, UV, fukt)
2. **Jordfeilvern** → kap. 41 + FEL § 21 → **30 mA RCD**
3. **Kabel og forlegning** → kap. 52 — utendørs kabel type **PFSP** eller tilsvarende, forlegning som gir tilstrekkelig **Iz**
4. **Dokumentasjon** → kursfortegnelse + verifikasjon

Uten kapitteloversikt hadde montøren kanskje sjekket **bare** kap. 52 (kabel) og glemt **IP-grad** og **RCD** — anlegget ville vært **faglig uforsvarlig** selv med riktig tverrsnitt.

## Viktige begreper

- Tror NEK 400 er **ett kapittel** — den er modulær
- Slår opp **feil delnorm** (f.eks. 712 i stedet for **7-701** for bad, eller **7-722** for elbillading)
- Kan ikke koble **FEL §** til **NEK kapittel**
- Tror **IP-krav** står i kap. 52 (ledningssystemer) — IP hører til **ytre påvirkning / 7-701 / kap. 512**
- Gjetter tabellverdier uten å vite **hvor** tabellen finnes (kap. 52)

| Felle | Riktig forståelse |
|-------|-------------------|
| «Alt om kabel står i kap. 43» | Kap. **43** = vern · Kap. **52** = kabel og tabeller |
| «Våtrom = kap. 41» | Våtrom = **NEK 400-7-701** (soner, IP, SELV) |
| «NEK har bare én bok» | Hovednorm + **delnormer** (7-701, 7-712 …) |
| «Jording står i kap. 52» | Jording = kap. **54** |
| «Verifikasjon er FEL-only» | Verifikasjon = **NEK 400-6** + **FEL § 12** |

## Huskeregler

- **41** = sjokk · **43** = vern · **52** = kabel/tabell · **54** = jording · **701** = våtrom · **722** = elbillading
- FEL sier *hva* · NEK-kapittel sier *hvor du leter*
- Spesialrom → sjekk **400-7xx** først
- Tabelloppslag = nesten alltid **kap. 52** (eller referanse dit)

## Oppsummering

NEK 400 er et **kart**, ikke en roman du leser fra perm 1. Lær hoveddelene — 41, 43, 52, 54, **7-701** — så finner du resten under tidspress på jobb og på ELE3030. Eksamen tester **navigasjon og kobling til FEL**, ikke fotografisk hukommelse av hele normen.',
    12,
    2,
    TRUE,
    '{"learning_objectives":["Navigere i NEK 400s hovedstruktur (NEK 400-1 … 400-8 + spesialdeler)","Finne krav om beskyttelse, jording, dimensjonering og våtrom","Bruke innholdsfortegnelse og emneindeks — ikke bla tilfeldig","Kjenne at NEK 400 er modulær — hovednorm + delnormer (NEK 400-7-701 osv.)","Koble FEL kap. V (sikkerhetskrav) til riktige NEK-kapitler"],"competence_refs":["K01"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- nek-400-normer/normkrav-praksis
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'normkrav-praksis',
    'Normkrav i praksis — hva er obligatorisk?',
    'Skille NEK-krav, FEL-minimum og internkontroll — «skal»-formuleringer i normtekst.',
    '## Introduksjon

- Skille **«skal»** (krav) fra **«bør»** (anbefaling) i normtekst
- Identifisere hva som er **NEK-minimum** vs. **god ekstra praksis**
- Relatere NEK-krav til **verifikasjon** og **dokumentasjon** ved ferdigstillelse
- Forklare at **samsvarserklæring** bekrefter FEL — basert på NEK-metode
- Vurdere når avvik fra NEK krever **særskilt begrunnelse**

## Teori

**Normspråk:**

| Formulering | Betydning på eksamen |
|-------------|----------------------|
| **Skal** | Obligatorisk krav |
| **Bør** | Anbefaling — avvik mulig med begrunnelse |
| **Kan** | Tillatt alternativ |
| **Må** (i FEL) | Juridisk plikt |

I NEK 400 er **«skal»** det du må følge for standard etterlevelse. **«Bør»** brukes der det finnes valg — eksamen kan teste om du kjenner **minimum** vs. **best practice**.

**Hva er obligatorisk ved ny/endret installasjon (typisk):**

| Krav | Kilde | Praksis |
|------|-------|---------|
| Forsvarlig anlegg | FEL | NEK-metode |
| Verifikasjon (kontroll og prøving) | FEL § 12 | Måling, inspeksjon (NEK 400-6) |
| Samsvarserklæring | FEL § 12 | Ved ferdigstillelse/endring |
| Dokumentasjon til eier | FEL § 12 | Erklæring, FDV, tegninger overleveres eier |
| Oppbevaring av dokumentasjon | FEL § 13 | Eier skal oppbevare erklæring og dokumentasjon |
| Riktig vern og kabel | FEL § 22–23 | NEK tabeller |

**NEK vs. «god praksis»:**

- **NEK-minimum:** f.eks. 30 mA RCD der norm krever det, Iz ≥ In, IP i våtrom
- **Strengere praksis:** f.eks. type A RCD overalt (anbefales i nytt anlegg), separat kurs per vaskemaskin — kan være **bedre**, men eksamen spør om **krav**

**Verifikasjon** (FEL § 12) betyr at du **kontrollerer og prøver** at installasjonen oppfyller krav — ikke bare «kobler og håper». **FEL § 9** fastsetter *hvem* som er ansvarlig for at dette skjer (prosjekterende, utførende). **NEK 400-6** beskriver *hva* som skal kontrolleres: visuell inspeksjon, måling (isolasjon, kontinuitet PE, funksjon RCD), dokumentasjon.

**Skill ferdigstillelse og elkontroll:** Verifikasjon ved **ferdigstillelse/endring** (FEL § 12, NEK 400-6) er noe annet enn **periodisk elkontroll** (NEK 405) — sistnevnte er eiers ansvar over anleggets levetid.

## Forklaring

**«Skal»** og verifikasjon finnes fordi **feil som ikke oppdages ved ferdigstillelse**, kan koste liv — feil PE, manglende RCD, for liten kabel. Samsvarserklæringen gir **eier og tilsyn** et bevis på at noen faglig ansvarlig har **vurdert** anlegget.

Dokumentasjon er ikke byråkrati — det er **sporbarhet** når garasje brinner eller noen får støt ti år senere: *Var anlegget bygget etter krav da det ble levert?*

Nytt bad ferdigstilles. Montøren har koblet alt, RCD sitter i tavle, stikk i sone 2 har IP44.

**Obligatorisk før overlevering:**

1. **Visuell kontroll** — riktig IP, riktig sone, merking
2. **Måling** — isolasjon, **kontinuitet PE**, **RCD-funksjon** (testknapp + ev. instrument)
3. **Dokumentasjon** — oppdatert kursfortegnelse / enlinjeskjema
4. **Samsvarserklæring** — ansvarlig søker bekrefter FEL-oppfyllelse

**Ikke nok alene:** «Det ser fint ut» · «RCD testet med testknapp én gang for ett år siden» · muntlig «det funker» uten målerapport der krav finnes.

Kunden spør: «Trenger dere virkelig å måle — det er jo nytt utstyr?» **Ja** — verifikasjon er krav uavhengig av at materiellet er nytt.

## Viktige begreper

- Tror **visuell kontroll alene** er tilstrekkelig verifikasjon
- Forveksler **samsvarserklæring** med **internkontroll-skjema**
- Tror **«bør»** = «skal» — eller motsatt
- Sier **dokumentasjon er valgfritt** for små jobber — FEL § 12 krever kontroll også ved **endring**, uten generelt unntak for «små» jobber
- Tror **NEK-anbefaling** kan ignoreres uten konsekvens for samsvar

| Felle | Riktig forståelse |
|-------|-------------------|
| «Verifikasjon = valgfritt ved nytt» | Verifikasjon er **påkrevd** (FEL § 12) |
| «Samsvarserklæring = internkontroll» | Samsvarserklæring = **FEL § 12** til eier |
| «God praksis = alltid krav» | Eksamen tester **minimum** — «bør» ≠ alltid plikt |
| «Kun tilsyn kan kreve måling» | **Installatør** skal verifisere ved ferdigstillelse |
| «Avvik fra NEK uten papir er OK» | Avvik krever **dokumentert** tilsvarende sikkerhet |

## Huskeregler

- **Skal** = gjør det · **Bør** = anbefalt — på eksamen: minimum = «skal»
- Ferdig installasjon → **verifiser** → **dokumenter** → **erklær samsvar**
- Samsvarserklæring sier **FEL** er oppfylt — NEK er metoden du bygger på
- «Ser bra ut» er **ikke** verifikasjon

## Oppsummering

Normkrav i praksis handler om **hva du må gjøre før du leverer anlegget**. NEK sier *hvordan* installasjonen skal utføres; **FEL § 12** sier du **skal kontrollere og prøve** at den er forsvarlig før den tas i bruk. På teoriprøven: les **skal/bør**, og husk at **dokumentasjon er del av faglig arbeid** — ikke noe du «tar senere».',
    10,
    3,
    TRUE,
    '{"learning_objectives":["Skille «skal» (krav) fra «bør» (anbefaling) i normtekst","Identifisere hva som er NEK-minimum vs. god ekstra praksis","Relatere NEK-krav til verifikasjon og dokumentasjon ved ferdigstillelse","Forklare at samsvarserklæring bekrefter FEL — basert på NEK-metode","Vurdere når avvik fra NEK krever særskilt begrunnelse"],"competence_refs":["K01","K02"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- nek-400-normer/tabelloppslag-iz
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'tabelloppslag-iz',
    'Tabelloppslag — strømtålighet Iz (intro)',
    'Slå opp Iz, skille Iz/In/Ib og unngå vanlige tabellfeil på eksamen.',
    '## Introduksjon

- Slå opp **strømtålighet Iz** for typisk kabel og forlegning
- Skille **Ib**, **In** og **Iz** — og anvende **Iz ≥ In ≥ Ib**
- Forklare at **samme tverrsnitt** kan ha **ulike Iz** avhengig av forlegning
- Unngå gjetting («2,5 mm² = 16 A overalt»)
- Kjenne typiske tabellverdier for **3G1,5** og **3G2,5** i rør (veiledende)

## Teori

**Symboler:**

| Symbol | Betydning |
|--------|-----------|
| **Ib** | Belastningsstrøm — det lasten trekker |
| **In** | Vernets nominelle strøm (f.eks. B16 → In = 16 A) |
| **Iz** | Kabelens **maksimale** strøm etter tabell og forlegning |

**Grunnregel:**

```
Iz ≥ In ≥ Ib
```

Rekkefølgen du sjekker på eksamen:

1. Beregn **Ib** (fra effekt eller kjent last)
2. Velg **In** ≥ Ib (standard vern: 10, 13, 16, 20, 25, 32 A …)
3. Slå opp **Iz** for valgt kabel + **forlegningsmetode**
4. Kontroller **Iz ≥ In** — ellers større kabel eller annen forlegning

**Tabelloppslag (NEK 400 kap. 52):**

Tabellen gir **Iz** i ampere for:

- **Ledermateriale** (typisk kobber)
- **Isolasjon** (PVC, XLPE …)
- **Tverrsnitt** (1,5 / 2,5 / 4 / 6 mm² …)
- **Referansemetode** (A, B, C … — forlegning)

⚠️ [VERIFISER: Eksakte tabellverdier mot NEK 400:2022 Tillegg 52B — tall under er **veiledende** for læring.]

**Veiledende verdier (3-leder kobber, PVC, referansemetode B1/B2):**

| Tverrsnitt | I rør (ref. B) ca. | I fri luft (ref. C) ca. |
|------------|:------------------:|:-----------------------:|
| 1,5 mm² | ~15–18 A | ~19 A |
| 2,5 mm² | ~21 A | ~27 A |
| 4 mm² | ~28 A | ~36 A |
| 6 mm² | ~36 A | ~46 A |

**Viktig:** Disse tallene **endres** med temperatur, gruppering og installasjonsmetode — derfor **tabell**, ikke hukommelse alene.

**Sammenheng med vern:**

- **B16** på kurs med **3G2,5** i rør: Iz ≈ 21 A ≥ 16 A → **OK** for vern
- **B25** på samme kabel: Iz ≈ 21 A < 25 A → **IKKE OK** — kabel beskyttes ikke

## Forklaring

Kabel produseres med samme tverrsnitt, men **oppvarmes forskjellig** avhengig av omgivelser. Kabel **innebygd i isolasjon** kan ikke avgi varme → lavere tillatt strøm. Uten tabeller ville montører **overbelaste** kabler → brann.

**Iz ≥ In** sikrer at vernet utløser **før** kabelen når farlig temperatur ved overlast. Vernet er kabelens «siste forsvar» — kabelen må tåle strøm **til** vernet rekker å slå ut.

Stuekurs: **3G2,5 mm²** i plastrør i isolert vegg, **B16**, maks last **13 A** (3000 W / 230 V).

| Steg | Sjekk | Resultat |
|------|-------|----------|
| Ib | 3000 / 230 | **13 A** |
| In | B16 | **16 A** ≥ 13 A ✓ |
| Iz | Tabell 2,5 mm², ref. B | **~21 A** ≥ 16 A ✓ |

**Konklusjon:** Dimensjonering **OK** for strømføring.

Ny last: kunde kobler **veggovn 4000 W**:

Ib = 4000 / 230 = **17,4 A** → **In = 16 A er for lite** (belastning > vern). Løsning: **dedikert kurs** med høyere In **og** bekreftet Iz — ikke bare «skru opp sikringen».

## Viktige begreper

- Husker **«2,5 = 16 A»** uten tabell og forlegning
- Sammenligner **Ib med Iz** og glemmer **In**
- Velger **In** under Ib fordi «sikringen tåler det kortvarig»
- Tror **3G2,5** betyr 2,5 mm² **totalt** (det er **per leder**)
- Slår opp riktig tverrsnitt med **feil referansemetode**

| Felle | Riktig forståelse |
|-------|-------------------|
| «B16 = alltid OK med 2,5 mm²» | **Iz** må være ≥ 16 A for **den forlegningen** |
| «Iz = In er nok» | Må også ha **Ib ≤ In** |
| «Tabell gjelder uansett temperatur» | Høy omgivelsestemperatur → **redusert Iz** |
| «Større vern = tryggere» | For stort vern → kabel **overopphetes** ved overlast |
| «G2,5 = 2,5 mm² total tverrsnitt» | **3G2,5** = 3 ledere à 2,5 mm² |

## Huskeregler

- **Iz ≥ In ≥ Ib** — sjekk i den rekkefølgen
- **Aldri** øk vern uten å slå opp **Iz**
- **Tabell** (kap. 52) — ikke gjetting
- **3G2,5** = tre ledere, 2,5 mm² hver
- Lang kurs → sjekk også **spenningfall** (FEL § 27) — egen beregning

## Oppsummering

Tabelloppslag er **kjernen** i NEK 400 for montøren. ELE3030 forventer at du kan **Iz ≥ In ≥ Ib** — ikke bare huske «16 ampere og 2,5 millimeter». Lær prosessen; tallene finner du i tabellen på eksamen når den er tillatt, eller oppgaven gir veiledende verdier.',
    12,
    4,
    TRUE,
    '{"learning_objectives":["Slå opp strømtålighet Iz for typisk kabel og forlegning","Skille Ib, In og Iz — og anvende Iz ≥ In ≥ Ib","Forklare at samme tverrsnitt kan ha ulike Iz avhengig av forlegning","Unngå gjetting («2,5 mm² = 16 A overalt»)","Kjenne typiske tabellverdier for 3G1,5 og 3G2,5 i rør (veiledende)"],"competence_refs":["K02"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- nek-400-normer/forlegning-faktorer
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'forlegning-faktorer',
    'Forlegning og derating (intro)',
    'Referansemetoder, omgivelsestemperatur og reduksjon ved gruppering av kabler.',
    '## Introduksjon

- Forklare at **forlegningsmåte** endrer **Iz** for samme kabel
- Kjenne **referansemetoder** A, B, C på oversiktsnivå
- Vurdere **derating** ved høy omgivelsestemperatur og **gruppering** av kabler
- Velge riktig referansemetode før tabelloppslag
- Unngå å slå opp tabell uten å lese **installasjonsforhold**

## Teori

**Forlegning** = hvordan kabelen er lagt — i rør, klamret på vegg, i isolasjon, i jord osv. Kabelens evne til å **avlede varme** avhenger av dette.

**Referansemetoder (forenklet — NEK 400 kap. 52):**

| Metode | Typisk situasjon | Varmeavledning |
|--------|------------------|----------------|
| **A** | Isolert vegg / over isolasjon | Dårligst — **lavest Iz** |
| **B** | Rør i vegg (typisk bolig) | Middels |
| **C** | Fri luft, klamret | Best — **høyest Iz** |
| **D** | I jord / direkte forlegning | Egen tabell |

**Derating — faktorer som reduserer Iz:**

1. **Omgivelsestemperatur** over referanse (f.eks. loft, boiler room)
2. **Gruppering** — flere belastede kabler i samme rør/kanal
3. **Harmoniske strømmer** (intro — industrielast)
4. **Solbestråling** utendørs

**Gruppering (prinsipp):**

Flere kabler i **samme føring** deler varme. NEK gir **reduksjonsfaktorer** i Tillegg 52B/52C — f.eks. 3 kabler i rør → multipliser Iz med faktor < 1.

⚠️ [VERIFISER: Faktorer mot NEK 400:2022 Tillegg 52B/52C — gruppering og temperatur.]

**Prosess:**

1. Identifiser **fysisk forlegning** på stedet
2. Velg **referansemetode** (A/B/C …)
3. Slå opp **grunn-Iz** i tabell
4. Multipliser med **derating-faktorer** (temperatur, gruppering)
5. Resultat = **effektiv Iz** — bruk i **Iz ≥ In ≥ Ib**

## Forklaring

To like kabler med **samme tverrsnitt** kan ha **helt ulik** tillatt strøm fordi den ene ligger **fri i kald kjeller** og den andre ligger **i isolert tak sammen med fem andre kabler**. Uten derating-regler ville kabelen i røret **overopphetes** lenge før vernet utløser — spesielt ved **80 % kontinuerlig last**.

Gruppering finnes fordi **varme akkumuleres** — elektrikeren som «mater én rør til» uten reduksjon, skaper brannrisiko.

Nytt **næringsbygg** — fire **3G2,5 mm²** kurser i **samme stålrør** fra tavle til etasje. Montøren slår opp Iz for **én** kabel alene: 21 A. Setter **B16** på alle.

**Feil:** Fire kabler i **samme rør** → **grupperingsfaktor** jf. Tillegg 52B/52C (f.eks. 0,65 for 4 kurser — veiledende) → effektiv Iz ≈ 21 × 0,65 ≈ **13,7 A**

13,7 A < 16 A → **B16 er for stort** for kabelen i denne gruppen — enten **færre kabler per rør**, **større tverrsnitt**, eller **lavere In**.

**Bolig — varm loft:** Kabel **ref. B** i isolert tak, **35 °C** omgivelse → temperaturderating reduserer Iz. Montøren som bare leser «2,5 = 21 A» uten temperatur, **dimensjonerer for lavt**.

## Viktige begreper

- Slår opp tabell **uten** å velge referansemetode
- Ignorerer **gruppering** i rør med mange kabler
- Tror **fri luft** og **i isolasjon** gir samme Iz
- Glemmer **temperatur** på loft / teknisk rom
- Velger **metode C** (best Iz) når kabelen faktisk ligger **innebygd** (metode A)

| Felle | Riktig forståelse |
|-------|-------------------|
| «Samme kabel = samme Iz overalt» | Iz avhenger av **forlegning** |
| «Rør = alltid ref. B» | Sjekk **faktisk** installasjon — rør i isolert vegg kan være A |
| «Gruppering gjelder bare industri» | **Alle** flere kabler i samme føring |
| «Derating er valgfritt» | **Effektiv Iz** = tabell × faktorer |
| «Utendørs = alltid bedre kjøling» | Sol + lukket kapsling kan gi **høy temperatur** |

## Huskeregler

- **Se stedet først** — deretter referansemetode — deretter tabell
- **Flere kabler i rør** → spør om **grupperingsfaktor**
- **Loft / varmt rom** → spør om **temperaturderating**
- Effektiv Iz = tabell-Iz × **alle relevante faktorer**
- Når i tvil: **større tverrsnitt** eller **færre kabler per føring**

## Oppsummering

Forlegning er grunnen til at NEK 400 **ikke** kan reduseres til én tabell per tverrsnitt. På jobb og på ELE3030: **hvordan kabelen ligger**, avgjør hvor mye strøm den tåler. Lær referansemetoder og derating — det er forskjellen mellom «passer på papiret» og «tåler i virkeligheten».',
    10,
    5,
    TRUE,
    '{"learning_objectives":["Forklare at forlegningsmåte endrer Iz for samme kabel","Kjenne referansemetoder A, B, C på oversiktsnivå","Vurdere derating ved høy omgivelsestemperatur og gruppering av kabler","Velge riktig referansemetode før tabelloppslag","Unngå å slå opp tabell uten å lese installasjonsforhold"],"competence_refs":["K02"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- nek-400-normer/nek-eksamen
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'nek-eksamen',
    'NEK 400 på teoriprøven — typiske oppgavetyper',
    'Gjenkjenne oppgavetyper som krever normforståelse uten full tabell på ELE3030.',
    '## Introduksjon

- Gjenkjenne **oppgavetyper** som krever NEK-forståelse
- Eliminere distraktorer som blander **FEL**, **NEK**, **internkontroll** og **vanlig praksis**
- Løse **scenariooppgaver** uten full tabell (logikk + Iz ≥ In ≥ Ib)
- Kjenne **høyfrekvente temaer**: FEL/NEK-forhold, tabell, forlegning, kapittelplassering, verifikasjon
- Bruke **eksamensstrategi** fra Phase 1 v4 §8 på NEK-spørsmål

## Teori

**Type 1 — Hierarki (FEL / NEK / internkontroll)**

*«Hva er riktig forhold mellom FEL og NEK 400?»*

- Riktig: FEL = krav, NEK = metode
- Feil: NEK er lov · internkontroll erstatter FEL · FEL beskriver tabelloppslag

**Type 2 — Kapittelplassering**

*«Hvor finner du krav til våtrom / kabel / jording?»*

- **701** / 52 / 54 / 41 — se L2
- Feil: alt i kap. 43 · IP i kap. 52 alene

**Type 3 — Ib / In / Iz (med eller uten tabell)**

Oppgaven gir effekt og kabel — du beregner Ib, velger In, sammenligner Iz.

- Feil: gjetting · Ib = In uten last · øke vern uten kabel

**Type 4 — Forlegning / derating**

*«Fire kabler i samme rør — hva påvirker Iz?»*

- Gruppering, temperatur, referansemetode
- Feil: ignorere gruppering · bestefar-regelen «2,5 holder»

**Type 5 — Verifikasjon og dokumentasjon**

*«Hva skal gjøres ved ferdigstillelse?»*

- Måling, erklæring, dokumentasjon — **FEL § 12**, NEK 400-6
- Feil: kun visuell · kun muntlig · «små endringer unntatt» (FEL § 12 krever kontroll ved endring)

**Type 6 — Scenario / «hva er feil?»**

*«Montøren har gjort X — hva er avviket?»*

Les scenario, identifiser brudd på **Iz ≥ In ≥ Ib**, **RCD-krav**, **IP**, **forlegning**.

## Forklaring

Teoriprøven tester NEK 400 **ikke** for å memorere normen, men for å avsløre **montører som jobber på autopilot** — feil vern, feil kabel, feil dokumentasjon. Oppgavene speiler **reelle avvik** DSB og tilsyn ser: for stor sikring, manglende RCD, ingen verifikasjon.

**Spørsmål (typisk form):** *«En montør har byttet B10 til B20 på en kurs med 3G2,5 mm² i plastrør i isolert vegg for å unngå utløsning ved vaskemaskin. Hva er hovedproblemet?»*

**Analyse:**

| Punkt | Vurdering |
|-------|-----------|
| Kabel | 3G2,5 ref. B → Iz ≈ 21 A |
| Vern | B20 → In = 20 A |
| Iz ≥ In | 21 A ≥ 20 A — **kan være oppfylt** for strømføring alene |
| Hovedproblem | **In hevet uten å finne årsak til utløsning** — maskerer mulig overlast (Ib kan ha vært > 10 A). Brudd på **FEL § 23** og god vernpraksis — ikke «skru opp sikringen» som løsning |
| Riktig løsning | Finne **årsak til utløsning** (lekkasje, feil last, jordfeil) — ikke **øke vern** blindt |

**Eksamenspoeng:** Kandidaten som svarer «kabelen tåler kanskje ikke» uten **Iz ≥ In**-språk, scorer lavt. Kandidaten som sier «In økt uten å verifisere Iz og Ib — brudd på koordinering vern/kabel» scorer høyt.

## Viktige begreper

- **FEL vs. NEK** — behandlet som identiske
- **Tabell** — husket tall uten forlegning
- **Kapittel** — feil NEK-del for våtrom/IP/jording
- **Verifikasjon** — undervurdert
- **Internkontroll** — forvekslet med samsvarserklæring
- **«Skal» vs. «bør»** — ikke skilt

| # | Felle | Riktig svarretning |
|---|-------|-------------------|
| 1 | NEK = lov | NEK = **norm/metode** |
| 2 | 2,5 mm² = 16 A alltid | **Tabell + forlegning** |
| 3 | B16 = 16 A last OK | **Ib** kan være under 16 A — **In** er vern, ikke last |
| 4 | Våtrom i kap. 41 | **NEK 400-7-701** |
| 5 | Iz = In nok | **Ib ≤ In** også |
| 6 | Verifikasjon valgfritt | **FEL § 12** |
| 7 | Gruppering irrelevant | **Derating** ved flere kabler |
| 8 | Internkontroll = FEL | **Bedriftssystem** |
| 9 | § 10 = ignorer NEK | NEK = **standard** — avvik dokumenteres |
| 10 | Spenningfall glemt | **FEL § 27** + NEK — egen sjekk ved lang kurs |

## Huskeregler

1. **Les spørsmålstype først** — hierarki / tabell / kapittel / scenario?
2. **FEL = must · NEK = how** — eliminer «NEK er valgfritt» med mindre § 10 er tema
3. **Iz ≥ In ≥ Ib** — skriv det på scratch hvis regnoppgave
4. **Forlegning før tall** — metode A/B/C før du godtar Iz
5. **Spesialrom → 701** · **Kabel → 52** · **Jording → 54**
6. **Ferdig installasjon → verifiser (§ 12) og dokumenter**

## Oppsummering

NEK 400-modulen på ELE3030 handler om **forståelse og prosess** — ikke å ha hele normen i hodet. Mester du **hierarki**, **kapittelkart**, **Iz ≥ In ≥ Ib**, **forlegning** og **verifikasjon**, dekker du de fleste NEK-spørsmålene. Øv på **scenariooppgaver** der du skal finne **montørens feil** — det er den vanligste formen.',
    10,
    6,
    TRUE,
    '{"learning_objectives":["Gjenkjenne oppgavetyper som krever NEK-forståelse","Eliminere distraktorer som blander FEL, NEK, internkontroll og vanlig praksis","Løse scenariooppgaver uten full tabell (logikk + Iz ≥ In ≥ Ib)","Kjenne høyfrekvente temaer: FEL/NEK-forhold, tabell, forlegning, kapittelplassering, verifikasjon","Bruke eksamensstrategi fra Phase 1 v4 §8 på NEK-spørsmål"],"competence_refs":["K01","K02"],"phase":2,"review_status":"approved","content_version":"1.0.0"}'::jsonb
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
SELECT slug, title FROM public.modules WHERE slug = 'nek-400-normer';

SELECT l.slug, l.title, l.estimated_minutes,
       (l.metadata->>'content_version') AS content_version
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'nek-400-normer'
ORDER BY l.sort_order;

SELECT COUNT(*) AS nek400_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'nek-400-normer';
-- Expected: 6