-- Phase 2 Varme og ventilasjon — module + lesson content
-- Run after apply_all.sql / dev_content.sql (learning_goal teoriprove-elektriker must exist)
-- Source: docs/THEORY_VARME_VENTILASJON_PHASE2.md v1.0.2 · content_version 1.0.2
-- Regenerate: node scripts/generate_phase2_varme_ventilasjon_seed.mjs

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
    'varme-ventilasjon',
    'Varme og ventilasjon',
    'Varmeprinsipper, elektrisk oppvarming, ventilasjonsgrunnlag, styring og regulering, feilsøking og eksamenseliminasjon på ELE3030-nivå (K05/K06/K08).',
    15,
    0.0300,
    TRUE,
    TRUE,
    '{"phase":2,"competence_refs":["K05","K06","K08"],"content_version":"1.0.2","review_status":"approved"}'::jsonb
  )
  ON CONFLICT (learning_goal_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    sort_order = EXCLUDED.sort_order,
    exam_weight = EXCLUDED.exam_weight,
    is_required = EXCLUDED.is_required,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  SELECT id INTO mod_id FROM public.modules WHERE slug = 'varme-ventilasjon';

  -- varme-ventilasjon/varmeprinsipper
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'varmeprinsipper',
    'Varmeprinsipper og energi i bygg',
    'Ledning, konveksjon, stråling, varmetap og energiøkonomi — montørens varmeforståelse.',
    '## Introduksjon

- Forklare **tre varmeoverføringsmåter**: **ledning**, **konveksjon** og **stråling** — med **felt-eksempler**
- Skille **effekt (W)** og **energi (kWh)** i **varmekontekst** — kvalitativt, **ikke** full regning (→ `vekselstrom-effekt`)
- Forstå **setpunkt**, **romtemperatur** og **varmetap** på **oversiktsnivå**
- Kjenne **forskjellen mellom romoppvarming og tørr/varme i våtrom** (varmekabel vs. panelovn)
- Forklare **energiøkonomi** som **mindre unødvendig varme + smartere styring** — **K06**
- Unngå Phase 1-nivå «watt finnes» — fokus på **hvordan varme oppfører seg i bygg**

## Teori

> **Phase 1 intro (`effekt-energi`):** **P = U × I**, **watt**, **kWh** som **enheter**. **Phase 2 her:** **varmeoverføring**, **bygningsmessig sammenheng** og **energiøkonomi** uten å duplisere **Ib-regning**.

**Varmeoverføring — montør-perspektiv:**

| Måte | Hva skjer | Typisk eksempel i felt |
|------|-----------|------------------------|
| **Ledning** | Varme gjennom **fast materiale** | **Gulvvarme** — varm kabel → såle → flis |
| **Konveksjon** | Varme via **bevegelig luft/væske** | **Panelovn** varmer luft → luft stiger → sirkulerer |
| **Stråling** | Varme som **elektromagnetisk bølger** | **Infrarød panelovn** — varmer **objekter/personer** direkte |

**Effekt og energi i varme (kvalitativt — ikke regneoppgave her):**

- **Effekt (W)** = hvor mye varme **nå** · **Energi (kWh)** = effekt **over tid**
- **Høyere effekt** → **raskere oppvarming** — **ikke** automatisk **lavere total energi** uten **styring**
- Montøren forstår at **ovn som står på lenge** bruker **mer energi** — **ikke** regn kWh her

> **Modulgrense — `vekselstrom-effekt` / Phase 1 `effekt-energi`:** Formelen **E = P × t (kWh)** og **alle regneeksempler** (f.eks. «2000 W i 5 timer = 10 kWh») eies av **vekselstrøm** og P1. **varme-ventilasjon-quiz** tester **varmeoverføring, systemvalg og K06-tiltak** — **ikke** identiske kWh-stems.

**Varmetap og inneklima (oversikt):**

- Bygg **mister varme** gjennom **vegger, vinduer, ventilasjon, infiltrasjon**
- **God isolasjon** → **mindre behov for tilført varme** — **K06** på **systemnivå**, ikke **U-verdi-beregning** på ELE3030
- **Inneklima** = **temperatur** + **luftfuktighet** + **luftkvalitet** (CO₂, støv, lukt) — **L3** utdyper ventilasjon

**Energiøkonomi (K06) — prinsipper uten regning:**

| Tiltak | Effekt |
|--------|--------|
| **Lavere setpunkt** (f.eks. 20 °C vs. 23 °C) | **Mindre varmebehov** |
| **Natt-/bortetid senking** | **Kortere/full effekt** færre timer |
| **Sonestyring** | Varme **der det trengs** |
| **Varmegjenvinning** (L3) | **Mindre varmetap** via avtrekk |
| **Unngå «vindu åpent + full ovn»** | **Direkte energisløsing** |

> **Modulgrense — `vekselstrom-effekt` / `installasjon`:** **P = U × I**, **Ib**, **kWh-regning**, **prosent besparelse** og **sum watt → dimensjonering** eies av vekselstrøm/installasjon/vern. **varme-ventilasjon** eier **varmeprinsipper**, **systemvalg** og **K06-tiltak kvalitativt**.

> **Modulgrense — Phase 1 `effekt-energi`:** P1 introduserte **watt og kWh**. Phase 2-quiz her tester **ledning/konveksjon/stråling**, **gulvvarme vs panelovn**, **ventilasjon** — **ikke** «hva er en watt» alene.

**Integrasjon med andre moduler:**

| Spørsmål | I denne modulen | Utdypes i |
|----------|-----------------|-----------|
| «Hvor mange ampere tåler kursen?» | **Pek** — modulgrense | `vekselstrom-effekt`, `installasjon` |
| «Symbol for ovn på skjema?» | **Ikke** | `kretsskjemaer-symboler` |
| «Hvor mye luft må inn (m³/h)?» | **Prinsipp** — modulgrense | L3 / **VVS** |
| «COP på varmepumpe?» | **Modulgrense** | **Utenfor ELE3030** |
| «Måle isolasjon på varmekabel?» | **Pek** | `maaling-feilsoking` |
| «Dimmer på belysning?» | **Modulgrense** | `belysning` |

## Forklaring

Montøren som bare tenker **«monter ovn og skru på»** uten **varmeoverføring, styring og ventilasjon** skaper **ukomfortable rom**, **høyt forbruk** og **klager** («kalde hjørner», «tåke på bad», «ovnen går hele tiden»). **K05** krever **forståelse av systemet** montøren kobler inn i. **K06** krever at du kan **forklare energitiltak**, ikke bare «elektrisk varme er dyrt».

**Scenario 1 — Stue med panelovn:** Eier klager på **kalde vinduer** selv om ovnen står på **2000 W**. Montøren forklarer at **konveksjon** varmer **luft i rommet**, men **varmetap ved vindu** kan gi **kalde soner** — **ikke** løses med **større ovn alene** uten **plassering** og **eventuelt ekstra tiltak** (tilleggsvarme, tettere vindu — **ikke elektro alene**).

**Scenario 2 — Energiøkonomi:** Eier har **22 °C hele døgnet**. Montøren anbefaler **programmerbar termostat** med **natt senking til 18 °C** — **K06** uten å regne kroner: **færre timer med full effekt** → **lavere forbruk**.

**Konklusjon:** L1 gir **språket** for **L2–L6** — varme er **fysikk + styring + luft**, ikke bare **watt på merkeplate**.

## Viktige begreper

- Tror **høyere watt alltid = lavere total regning**
- Blander **effekt (W)** og **energi (kWh)**
- Tror **strålingsvarme** og **konveksjon** er **det samme**
- Glemmer at **ventilasjon** påvirker **varmetap og inneklima**
- Velger **varmepumpe-COP** når spørsmålet handler om **panelovn**

| Felle | Riktig forståelse |
|-------|-------------------|
| «2000 W ovn bruker alltid 2000 kWh per dag» | **kWh = kW × timer** — avhenger av **drifttid** |
| «Gulvvarme varmer med konveksjon alene» | **Primært ledning** gjennom gulv — **konveksjon** sekundært |
| «Varmetap = dårlig ovn» | **Bygg** og **ventilasjon** — ikke bare **varmekilde** |
| «Energiøkonomi = bytte til lavere watt uten styring» | **Styring og ventilasjon** teller like mye |

## Huskeregler

- **Ledning** = gjennom materiale · **Konveksjon** = via luft · **Stråling** = direkte mot flater/personer
- **W** = effekt **nå** · **kWh** = energi **over tid**
- **Inneklima** = temperatur + fukt + luftkvalitet
- **K06** = **mindre unødvendig drift** + **smartere styring**

## Oppsummering

L1 er **grunnmuren** for modulen. Uten **varmeoverføring og energi-forståelse** blir L2–L6 bare «monter varme». På ELE3030: hvis stem sier **kWh-regning** — sjekk om svaret hører til **`vekselstrom-effekt`**.',
    12,
    1,
    TRUE,
    '{"learning_objectives":["Forklare tre varmeoverføringsmåter: ledning, konveksjon og stråling — med felt-eksempler","Skille effekt (W) og energi (kWh) i varmekontekst — kvalitativt, ikke full regning (→ `vekselstrom-effekt`)","Forstå setpunkt, romtemperatur og varmetap på oversiktsnivå","Kjenne forskjellen mellom romoppvarming og tørr/varme i våtrom (varmekabel vs. panelovn)","Forklare energiøkonomi som mindre unødvendig varme + smartere styring — K06","Unngå Phase 1-nivå «watt finnes» — fokus på hvordan varme oppfører seg i bygg"],"competence_refs":["K05","K06"],"phase":2,"review_status":"approved","content_version":"1.0.2"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- varme-ventilasjon/elektrisk-oppvarming
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'elektrisk-oppvarming',
    'Elektrisk oppvarming — panelovn, varmekabel og gulvvarme',
    'Panelovn, varmekabel, gulvvarme, frostkabel og våtrom — K05 montering og sikkerhet.',
    '## Introduksjon

- Sammenligne **panelovn**, **vifteovn/konvektor** og **varmekabel/gulvvarme** på **bruksområde, komfort og montasje**
- Kjenne **varmekabel** i **gulv** og **rør** (frostbeskyttelse) — **ikke** full dimensjoneringstabell
- Forstå **termostat** som **nødvendig del** av **varmekabelsystem** — kobling til L4
- Kjenne **krav til avstand, fast mounting og riktig kurs** — **K05** — detalj **Ib/kabel** → `installasjon`
- Skille **tørr varme** (stue/soverom) og **våtromsvarme** (gulvvarme bad) — **sone/IP**
- Unngå **varmepumpe-dybde** — kun **modulgrense**

## Teori

**Elektrisk oppvarming — oversikt:**

| Type | Typisk effekt | Bruk | Montør-notat |
|------|:-------------:|------|--------------|
| **Panelovn (konvektor)** | ca. 500–2000 W ⚠️ [VERIFISER: produsent] | Stue, soverom, hytte | **Fast montering**, **avstand til brennbart** ⚠️ [VERIFISER: NEK 400 / produsent] |
| **Vifteovn** | ca. 1000–2000 W ⚠️ [VERIFISER] | Rask oppvarming, verksted | **Lyd**, **støv**, **sjelden fast løsning** i bolig |
| **Infrarød panel** | ca. 500–1500 W ⚠️ [VERIFISER] | Spot-varme, uteplass, bad | **Stråling** — varmer **objekter** |
| **Varmekabel (gulv)** | typisk ca. 80–150 W/m² ⚠️ [VERIFISER: såle, isolasjon, produsent] | Bad, entré, kjøkken | **Såle/fordeling**, **termostat med gulvføler** |
| **Varmekabel (rør)** | lav effekt per meter ⚠️ [VERIFISER] | Frostbeskyttelse rør | **Termostat rørtemp** — **ikke romkomfort** |

> **Pensum-linje W/m² (v1.0.1):** Gulvvarme **effekt per m² avhenger av såle, isolasjon og produsent** — quiz tester **systemvalg og føler/termostat**, **ikke** eksakt W/m² uten pensumbekreftelse.

**Panelovn — praktisk:**

- **Konveksjon** dominerer — **plassering under vindu** (tradisjonelt) eller **der kald trekk** er ⚠️ [VERIFISER: anbefaling i pensum]
- **Termostat innebygd** eller **ekstern** — **K06** ved **presis regulering**
- **Fast kabel** — **ikke** skjøteledning som **permanent løsning**
- **Sum effekt** på kurs — **pekes** til `installasjon` / `vekselstrom-effekt` ved **regning**

**Gulvvarme / varmekabel:**

```
Gulvvarme = varmekabel + termostat (+ gulvføler) + riktig såle/isolasjon
```

- **Varmekabel** **under flis/såle** — **ledning** opp gjennom gulv
- **Gulvføler** i **gulv** — **ikke** samme som **romføler** i termostat (L4)
- **Våtrom:** **IP**, **jordfeilvern**, **sone 0/1/2** for stativ og utstyr ⚠️ [VERIFISER: NEK 400-7-701 — sonenummer kun i quiz hvis pensum krever]
- **Overheating-beskyttelse** — **integrert** i **godkjent termostat/system** ⚠️ [VERIFISER: produsent + NEK]
- **Skjøting av kabel** — **kun** etter **produsent/NEK** — **K05**

**Varmekabel i rør (frost):**

- **Beskyttelse** av **vannrør** — **ikke** romoppvarming
- **Egen termostat** (rørtemp) — **feilsøking** L5

> **Modulgrense — `installasjon` / `vern-selektivitet`:** **Dimensjonering av kabel**, **In**, **Iz**, **B16 vs B20** og **antall kurser** eies av installasjon/vern. **varme-ventilasjon** eier **systemtype, termostat, plassering og K05-montasje**.

> **Modulgrense — varmepumpe:** **COP, SCOP, inverter, kuldekjøring** — **ikke pensum**. Distraktor i quiz: «Varmepumpe er alltid billigere» uten **kontekst**.

**Integrasjon:**

| Spørsmål | Her | Annen modul |
|----------|-----|-------------|
| «Hvilken varme i bad?» | **Gulvvarme + sone** | — |
| «Ib for 3× 2000 W?» | **Pek** | `vekselstrom-effekt` |
| «Symbol varmekabel?» | **Ikke** | `kretsskjemaer-symboler` |
| «Varmepumpe vs panelovn COP?» | **Modulgrense** | — |

## Forklaring

Feil valg gir **brannfare** (panelovn for nær gardin), **kort levetid** (varmekabel uten såle), **reklamasjon** (gulv for varmt/kaldt), og **trippede vern** (for mange ovner på **én kurs**). **K05** = **riktig produkt, montasje og sone**. **K08** = **merke effekt og type** i **dokumentasjon** ⚠️ [VERIFISER: FDV/kursfortegnelse].

**Scenario 1 — Nytt bad:** Eier vil ha **gulvvarme** under **flis**. Montøren planlegger **varmekabel**, **termostat med gulvføler**, **egnet kurs** (peker **dimensjonering** → `installasjon` / `vekselstrom-effekt`), **sone/IP for stativ/termostat** ⚠️ [VERIFISER: NEK 400-7-701 soner].

**Scenario 2 — Hytta (modulgrense-eksempel):** **2000 W panelovn** + **500 W bad-gulvvarme**. Montøren **identifiserer** at **sum effekt og kursdimensjonering** må vurderes — **beregning hører til `installasjon` / `vekselstrom-effekt`**, ikke varme-quiz. **varme-ventilasjon-quiz:** «**Hvilke systemer** og **hva må dokumenteres**» — **ikke** «tåler 10 A kurs 2500 W?».

**Scenario 3 — Frost i rør:** **Varmekabel på vannrør** i **uoppvarmet kjeller** — **termostat på rørtemp**, **ikke** romtermostat. **Feil:** koble **gulvvarme-termostat** til **rørkabel** — **L5**.

## Viktige begreper

- Tror **varmekabel** kan **klippes og skjøtes fritt**
- Blander **gulvvarme** og **panelovn** uten **bruksområde**
- Glemmer **gulvføler** ved **gulvvarme**
- Velger **varmepumpe** som **svar på ren varmekabel-oppgave**
- Tror **vifteovn** er **standard boligløsning** for **fast installasjon**

| Felle | Riktig |
|-------|--------|
| «Gulvvarme trenger ikke termostat» | **Termostat + føler** er **system** |
| «Panelovn kan stå inntil gardin» | **Avstand til brennbart** — **K05** |
| «Varmekabel i rør = gulvvarme» | **Frostbeskyttelse** ≠ **romvarme** |
| «All elektrisk varme = varmepumpe» | **Panelovn/kabel** er **direkteelektrisk** |

## Huskeregler

- **Panelovn** = **konveksjon**, **fast montering**, **avstand**
- **Gulvvarme** = **kabel + såle + termostat + gulvføler**
- **Våtrom** = **sone/IP/jordfeil** ⚠️ [VERIFISER]
- **Sum W / Ib** → **`vekselstrom-effekt`** / **`installasjon`**

## Oppsummering

L2 er **kjernen for K05** i modulen — **hva montøren monterer** i **norske boliger**. **Regning** og **vern** er **alltid modulgrense**.',
    12,
    2,
    TRUE,
    '{"learning_objectives":["Sammenligne panelovn, vifteovn/konvektor og varmekabel/gulvvarme på bruksområde, komfort og montasje","Kjenne varmekabel i gulv og rør (frostbeskyttelse) — ikke full dimensjoneringstabell","Forstå termostat som nødvendig del av varmekabelsystem — kobling til L4","Kjenne krav til avstand, fast mounting og riktig kurs — K05 — detalj Ib/kabel → `installasjon`","Skille tørr varme (stue/soverom) og våtromsvarme (gulvvarme bad) — sone/IP","Unngå varmepumpe-dybde — kun modulgrense"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.2"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- varme-ventilasjon/ventilasjon-grunnlag
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'ventilasjon-grunnlag',
    'Ventilasjon — tilluft, avtrekk og inneklima',
    'Tilluft, avtrekk, balansert ventilasjon, varmegjenvinning og inneklima.',
    '## Introduksjon

- Forklare **tilluft**, **avtrekk** og **balansert ventilasjon** — **uten luftmengdeberegning**
- Forstå **inneklima**: **temperatur**, **luftfuktighet**, **luftkvalitet** (CO₂, lukt, fukt)
- Kjenne **typiske avtrekksrom**: **bad, wc, kjøkken** — **tilluft** til **oppholdsrom**
- Forklare **varmegjenvinning** på **prinsipnivå** — **K06** — **ikke** effektivitetsberegning
- Skille **mekanisk** og **naturlig** ventilasjon — **montør-oversikt**
- Unngå **kanaldimensjonering** og **m³/h-tabeller** — **modulgrense**

## Teori

**Ventilasjonsprinsipper:**

| Begrep | Betydning | Typisk i felt |
|--------|-----------|---------------|
| **Tilluft** | **Frisk luft inn** | Ventiler, **tilluftsventil**, **balansert anlegg** |
| **Avtrekk** | **Luft ut** | **Kjøkkenhette**, **bad/wc-vifte**, **sentral avtrekk** |
| **Balansert ventilasjon** | **Tilluft + avtrekk** styrt | **Boligaggregat**, **VVS-kanal** — elektriker kobler **motor/styring** |
| **Naturlig ventilasjon** | **Trykk-/temperaturdrevet** | **Spalteventiler**, **mekanisk avtrekk** supplement |

**Inneklima — det montøren møter:**

| Faktor | Hvorfor det betyr noe | Elektriker-vinkel |
|--------|----------------------|-------------------|
| **Temperatur** | Komfort, **kondens** | **Varme + ventilasjon** sammen |
| **Luftfuktighet** | **Mugg**, **tåke på speil** | **Avtrekk bad** + **tilfredsstillende luftskifte** |
| **Luftkvalitet** | **CO₂**, **lukt**, **partikler** | **Tilluft/avtrekk** — **ikke** måleprosedyre (→ `maaling-feilsoking`) |

**Typisk bolig — luftvei (forenklet):**

```
Tilluft (soverom/stue) → oppholdsrom → avtrekk (bad/kjøkken) → ut
```

- **Undertrykk i bad** (avtrekk) **uten tilluft** → **trekk fra sprekker** — **dårlig inneklima**
- **Balansert** anlegg **styrer begge** — **varmegjenvinning** mulig

**Varmegjenvinning (K06) — prinsipp:**

- **Avtrekksluft** er **varm** (innendørs vinter)
- **Varmegjenvinner** (roterende veksler, plateveksler) **overfører varme** til **innkommende tilluft**
- **Resultat:** **Mindre energi** til **oppvarming** — **ikke** regn **% gjenvinning** på ELE3030 ⚠️ [VERIFISER: om pensum har enkle tall]
- **Elektriker:** kobler **aggregat**, **styringskabel**, **sikring** — **VVS eier** **kanal og luftmengde**

> **Modulgrense — VVS-prosjektering:** **Luftmengde (m³/h)**, **kanalstørrelse**, **trykkfall**, **akustikk** — **utenfor ELE3030**. Montøren **forstår prinsipp** og **feilsøker enkelt** (L5).

> **Modulgrense — varmepumpe:** **Varmepumpe som ventilasjonsvarme** — **nevnes**, **ikke beregnes**.

**Integrasjon:**

| Spørsmål | Her | Annen modul |
|----------|-----|-------------|
| «Hvorfor avtrekk på bad?» | **Fukt/luftkvalitet** | — |
| «Hva er balansert ventilasjon?» | **Tilluft + avtrekk** | — |
| «Dimensjon kanal 125 mm?» | **Modulgrense** | VVS |
| «Måle luftmengde?» | **Pek** | `maaling-feilsoking` ⚠️ |

## Forklaring

**Dårlig ventilasjon** gir **fuktskader**, **mugg**, **dårlig luft** og **høyere varmebehov** (infiltrasjon). Montøren som **kobler avtrekksvifte** uten **forståelse av luftvei** får **klager** og **tilbakekomst**. **K08:** **merk** **aggregat og kurser** i **dokumentasjon** ⚠️ [VERIFISER].

**Scenario 1 — Bad uten avtrekk:** Eier har **kun vindu** — **kondens** på speil. Montøren anbefaler **mekanisk avtrekk** (vifte) koblet **korrekt** — **fukt ut**, **tilluft** via **ventil/spalte**. **Pensum-linje:** TEK17 stiller krav til **tilfredsstillende luftskifte** — montøren kjenner **behovet for avtrekk i våtrom** ⚠️ [VERIFISER: pensum — **ikke** test §-nummer uten bekreftelse].

**Scenario 2 — Balansert anlegg i ny bolig:** **Aggregat med varmegjenvinning** — elektriker **kobler 230 V**, **styring**, **sikring**; **VVS** **balanserer luftmengder**. Montøren **forstår** at **aggregat stopp** = **dårlig luft + høyere varmetap**.

**Scenario 3 — Kjøkken:** **Avtrekk over komfyr** — **fett/lukt** — **ikke** erstattet av **kun bad-vifte**.

## Viktige begreper

- Tror **avtrekk alene** gir **god ventilasjon** uten **tilluft**
- Blander **varmegjenvinning** og **varmepumpe**
- Prøver **regne m³/h** uten **pensum**
- Glemmer **fukt** som **inneklima-problem**
- Tror **elektriker dimensjonerer kanaler**

| Felle | Riktig |
|-------|--------|
| «Ventilasjon = bare vifte på bad» | **System** — **tilluft + avtrekk + luftvei** |
| «Varmegjenvinning = varmepumpe» | **Gjenbruk av avtrekksvarme** — **ulike system** |
| «Balansert = tilfeldig ubalanse uten styring» | **Balansert** = **koordinert tilluft + avtrekk** — ikke bare «mer avtrekk enn tilluft» |
| «CO₂-måling er elektriker-standard» | **Prinsipp** her — **måling** annen modul |

## Huskeregler

- **Tilluft inn** · **Avtrekk ut** · **Oppholdsrom** mellom
- **Bad/kjøkken** = **avtrekk** · **Fukt** = **inneklima**
- **Varmegjenvinning** = **K06** — **prinsipp, ikke tabell**
- **Kanal/m³/h** = **VVS** — **ikke ELE3030-dybde**

## Oppsummering

L3 gir **luft-forståelsen** som **varme (L1–L2)** og **styring (L4)** bygger på. **VVS-dybde** er **bevisst utelatt**.',
    12,
    3,
    TRUE,
    '{"learning_objectives":["Forklare tilluft, avtrekk og balansert ventilasjon — uten luftmengdeberegning","Forstå inneklima: temperatur, luftfuktighet, luftkvalitet (CO₂, lukt, fukt)","Kjenne typiske avtrekksrom: bad, wc, kjøkken — tilluft til oppholdsrom","Forklare varmegjenvinning på prinsipnivå — K06 — ikke effektivitetsberegning","Skille mekanisk og naturlig ventilasjon — montør-oversikt","Unngå kanaldimensjonering og m³/h-tabeller — modulgrense"],"competence_refs":["K05","K06"],"phase":2,"review_status":"approved","content_version":"1.0.2"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- varme-ventilasjon/styring-og-regulering
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'styring-og-regulering',
    'Styring, termostat og energiøkonomi',
    'Termostat, gulvføler, romføler, tidsprogram og sonestyring — K06 energiøkonomi.',
    '## Introduksjon

- Skille **termostat**, **romføler**, **gulvføler** og **tidsprogram**
- Forklare **setpunkt**, **hysterese** og **natt-/bortesenkning** — **K06**
- Kjenne **sonestyring** (f.eks. **gulvvarme bad** + **panelovn stue**) — **kvalitativt**
- Forstå **styring av ventilasjon** ( **avtrekksvifte**, **aggregat modus**) — **ikke** KNX
- Velge **enkel styring** fremfor **unødvendig kompleksitet**
- Unngå **KNX/DALI/avansert automasjon** — **modulgrense**

## Teori

**Termostat — typer og roller:**

| Type | Måler | Styrer typisk |
|------|-------|---------------|
| **Romtermostat** | **Lufttemperatur** | **Panelovn**, **konvektor** |
| **Gulvtermostat med gulvføler** | **Gulvtemp** (+ ev. rom) | **Gulvvarme** |
| **Programmerbar** | Rom + **klokke** | **Natt/dag**, **uke** — **K06** |
| **Enkel bimetall (gammel)** | Rom | **Panelovn** — **grovere regulering** |
| **Frosttermostat** | **Rør/gulv lav temp** | **Frostkabel** — **ikke komfort** |

**Setpunkt og hysterese (forenklet):**

- **Setpunkt 21 °C** — termostat **slår på** varme **under** (med **hysterese**, f.eks. **0,5 °C**)
- **Hysterese** hindrer **rask ping-pong** av/på — **komfort + levetid**
- **For høyt setpunkt** → **mer energi** — **K06**

**Energiøkonomi via styring (K06):**

| Tiltak | Mekanisme |
|--------|-----------|
| **Natt senking** | **Lavere setpunkt** 22:00–06:00 |
| **Bortemodus** | **Frost/15 °C** i hytte |
| **Sonestyring** | **Kun varme rom i bruk** |
| **Gulvvarme tidsprogram** | **Forvarming før dusj** — **ikke 24/7 full** |
| **Avtrekksvifte med fukt/tid** | **Kortere drift** ved **lav fukt** ⚠️ [VERIFISER: produkttyper] |
| **Varmegjenvinner** | **Alltid på** ved **aggregat** — **K06** |

**Styring ventilasjon (elektriker):**

- **Avtrekksvifte:** **bryter**, **fuktstyrt**, **tid** — **230 V** kobling
- **Balansert aggregat:** **modus** (normal/boost), **filtervarsel** — **styringssignal** ⚠️ [VERIFISER: enkel vs. bus]
- **Ikke KNX:** **Bus-system** for **hele huset** — **distraktor** på ELE3030

> **Modulgrense — KNX/DALI/automasjon:** **Romcontroller på bus**, **integrert smarthus**, **DALI for varme** — **utenfor pensum**. **Enkel termostat** og **relé/vifte** er **pensum**.

**Integrasjon med L2:**

- **Gulvvarme uten gulvføler** → **overhet** eller **dårlig regulering** — **K05-feil**
- **Panelovn + termostat i serie** — **korrekt kobling** — **symbol** → `kretsskjemaer-symboler`

## Forklaring

**Dårlig styring** = **full effekt hele døgnet** = **høy regning** selv med **«effektiv» varme**. **K06** på eksamen: «**Hvilket tiltak sparer mest?**» → ofte **programmerbar termostat** / **soner**, **ikke** «bytt merke på ovn» alene.

**Scenario 1 — Gulvvarme bad:** Termostat med **gulvføler** + **gulvbegrensning (max-temp)** ⚠️ [VERIFISER: produsent og NEK 400-7-712] — **typisk anbefaling ca. 27 °C maks gulv i våtrom** ⚠️ [VERIFISER: pensum/produsent — **ikke** universell fasit]. **Feil:** kun **romføler** uten **gulvbegrensning** → **for varm gulv**.

**Scenario 2 — Hytta:** **Programmerbar termostat** — **15 °C** når **borte**, **21 °C** **fredag kveld** — **K06** uten kWh-regning.

**Scenario 3 — Distraktor på eksamen:** «**KNX-termostat er standard i hytte**» — **feil** — **enkel termostat** er **normalt** pensum.

## Viktige begreper

- Blander **gulvføler** og **romføler**
- Tror **termostat på** = **alltid full effekt**
- Velger **KNX** som **normal styring**
- Glemmer **natt senking** som **K06-tiltak**
- Tror **varmegjenvinning** **slår av** behov for **oppvarming helt**

| Felle | Riktig |
|-------|--------|
| «Termostat sparer strøm ved å gi lavere watt» | **Styrer tid/temp** — **effekt** er **ovn/kabel** |
| «Gulvvarme trenger bare romtermostat» | **Gulvføler/begrensning** ofte **påkrevd** |
| «KNX = termostat» | **Bus-system** — **modulgrense** |
| «Avtrekksvifte skal gå 24/7» | **Behov/fukt/tid** styrer — **K06** |

## Huskeregler

- **Romføler** = luft · **Gulvføler** = gulv — **ulike oppgaver**
- **Program + senking** = **K06**
- **Enkel styring** = **pensum** · **KNX/DALI** = **distraktor**
- **Setpunkt** høyere = **mer energi**

## Oppsummering

L4 kobler **L2 utstyr** til **K06 i praksis**. **Automasjonsdybde** er **bevisst unngått**.',
    12,
    4,
    TRUE,
    '{"learning_objectives":["Skille termostat, romføler, gulvføler og tidsprogram","Forklare setpunkt, hysterese og natt-/bortesenkning — K06","Kjenne sonestyring (f.eks. gulvvarme bad + panelovn stue) — kvalitativt","Forstå styring av ventilasjon ( avtrekksvifte, aggregat modus) — ikke KNX","Velge enkel styring fremfor unødvendig kompleksitet","Unngå KNX/DALI/avansert automasjon — modulgrense"],"competence_refs":["K05","K06"],"phase":2,"review_status":"approved","content_version":"1.0.2"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- varme-ventilasjon/feilsoking-varme-ventilasjon
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'feilsoking-varme-ventilasjon',
    'Feilsøking i varme- og ventilasjonsinstallasjoner',
    'Diagnose av typiske varme- og ventilasjonsfeil i felt.',
    '## Introduksjon

- Gå **symptom → sannsynlig årsak → tiltak** for **vanlige feil**
- Feilsøke **ingen varme**, **for varm gulv**, **ovn går ikke av**, **vifte virker ikke**
- Kjenne **sikker rekkefølge**: **visuell sjekk → spenning → termostat/styring → last** — **måledybde** → `maaling-feilsoking`
- Skille **elektrisk feil**, **styring/feil føler**, **blokkert ventilasjon**
- **Dokumentere** funn — **K08**
- **Ikke** «feilsøk varmepumpe kuldelskrets»

## Teori

**Feilsøkingsmodell (5 steg):**

```
1. Symptom — hva merker bruker?
2. System — ovn / gulvvarme / avtrekk / aggregat?
3. Spenning og sikring — på **berørt kurs**? (måling → maaling-modul)
4. Styring — termostat, føler, klokke, fuktbryter?
5. Mekanisk — blokkert filter, ille luftvei, kabelbrudd?
```

**Typiske feil — varme:**

| Symptom | Sannsynlig årsak | Tiltak (K05) |
|---------|------------------|--------------|
| **Ingen varme panelovn** | **Sikring**, **termostat**, **kabel** | Sjekk **spenning**, **termostat call** |
| **Gulvvarme kald** | **Termostat**, **gulvføler**, **tidsprogram** | Sjekk **innstilling**, **føler** |
| **Gulv for varmt** | **Feil føler**, **feil max temp** | **Justér/produsent** ⚠️ |
| **Ovn går ikke av** | **Fast termostat**, **lukket kontakt** | Bytt/test **termostat** |
| **RCD tripper ved gulvvarme** | **Isolasjonsfeil kabel**, **fukt** | **Stopp**, **mål isolasjon** ⚠️ [VERIFISER: prosedyre → maaling] |
| **Frostkabel virker ikke** | **Termostat frost**, **kabelbrudd** | Sjekk **rørtemp**, **kontinuitet** |

**Typiske feil — ventilasjon:**

| Symptom | Sannsynlig årsak | Tiltak |
|---------|------------------|--------|
| **Vifte går ikke** | **Sikring**, **bryter**, **motor** | **Spenning** til motor |
| **Dårlig trekk** | **Filter**, **tett kanal** | **Rengjør filter** — **kanal** → VVS |
| **Aggregat støy/vibrasjon** | **Filter**, **is i veksler** ⚠️ | **Service** — **VVS** |
| **Kondens i vindu** | **For lite luftskifte** | **Avtrekk/tilluft** — **L3-prinsipp** |

> **Modulgrense — `maaling-feilsoking`:** **Hvordan måle** spenning, isolasjon, **sikker metode** — **ikke dupliser** full **CAT/prosedyre** her.

> **Modulgrense — varmepumpe:** **Kuldemedium, compressor, defrost** — **henvis til VVS** — **distraktor** på ELE3030.

## Forklaring

**Feilsøking uten systemforståelse** → **bytte ovn** når **termostat** er feil → **dyrt og unødvendig**. **K05** krever **strukturert diagnose**. **K08:** **noter** **hva som var feil** i **service/FDV** ⚠️ [VERIFISER].

**Scenario 1 — Gulvvarme «virker ikke»:** Termostat viser **setpunkt 20 °C**, **romtemperatur allerede 22 °C** → termostat **har oppnådd setpunkt** og **slår ikke på** (normal regulering). **Alternativ årsak:** **tidsprogram** i **bortemodus** eller **feil føler** — **systematisk sjekk** før **utskifting av kabel**.

**Scenario 2:** **Bad-vifte stille** — **sikring utløst**. **Visuell:** **fukt i motor** — **utskiftning**. **Elektrisk:** **isolasjon** ⚠️ — **peker maaling-modul**.

**Scenario 3:** **Panelovn lukt brent** — **gardin for nær** — **K05 brannsikkerhet**, **ikke** «ny ovn» uten **flytting**.

## Viktige begreper

- **Bytte utstyr** før **termostat sjekket**
- **Måle** uten **sikkerhetsrekkefølge** (→ maaling-modul)
- **Varmepumpe-feilsøk** i **gulvvarme-oppgave**
- Glemmer **filter** ved **dårlig ventilasjon**
- Tror **RCD-trip** = **bytt RCD** uten **isolasjonssjekk**

| Felle | Riktig |
|-------|--------|
| «Ingen varme = alltid kabelbrudd» | **Termostat/sikring** like ofte |
| «Vifte går tregt = mer spenning» | **Motor/filter/mekanisk** |
| «Gulvvarme feil = grav gulv med en gang» | **Systematisk** — **styring først** |
| «Luftmengde måles alltid av elektriker» | **Modulgrense** |

## Huskeregler

- **Termostat og føler først** ved **varme**
- **Sikring og spenning** — **sikkert** (maaling-modul)
- **Filter og luftvei** ved **ventilasjon**
- **Dokumenter funn** — **K08**

## Oppsummering

L5 er **feltarbeid** — **symptombasert**. **Måling** og **VVS-dybde** er **andre moduler/roller**.',
    12,
    5,
    TRUE,
    '{"learning_objectives":["Gå symptom → sannsynlig årsak → tiltak for vanlige feil","Feilsøke ingen varme, for varm gulv, ovn går ikke av, vifte virker ikke","Kjenne sikker rekkefølge: visuell sjekk → spenning → termostat/styring → last — måledybde → `maaling-feilsoking`","Skille elektrisk feil, styring/feil føler, blokkert ventilasjon","Dokumentere funn — K08","Ikke «feilsøk varmepumpe kuldelskrets»"],"competence_refs":["K05","K08"],"phase":2,"review_status":"approved","content_version":"1.0.2"}'::jsonb
  )
  ON CONFLICT (module_id, slug) DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content = EXCLUDED.content,
    estimated_minutes = EXCLUDED.estimated_minutes,
    sort_order = EXCLUDED.sort_order,
    is_active = EXCLUDED.is_active,
    metadata = EXCLUDED.metadata;

  -- varme-ventilasjon/eksamen-feil-varme
  INSERT INTO public.lessons (
    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata
  ) VALUES (
    mod_id,
    'eksamen-feil-varme',
    'Typiske eksamensoppgaver og feil',
    'Modulgrenser, distraktorer og integrerte scenarioer.',
    '## Introduksjon

- **5-stegs sjekkliste** for varme- og ventilasjonsoppgaver
- **Modulgrense** mot **vekselstrøm, installasjon, belysning, måling, KNX, varmepumpe, VVS**
- **Integrerte scenario** — **bolig bad, hytte, balansert anlegg**
- **Eliminere distraktorer** systematisk

## Teori

**ELE3030 mønster — varme og ventilasjon:**

| Type | Eksempel |
|------|----------|
| **Begreper** | Ledning/konveksjon/stråling, tilluft/avtrekk |
| **Utstyr** | Panelovn vs gulvvarme vs frostkabel |
| **Ventilasjon** | Balansert, varmegjenvinning, inneklima |
| **Styring** | Termostat, gulvføler, natt senking — **K06** |
| **Feilsøking** | Ingen varme, RCD, vifte |
| **Modulgrense** | «Hva hører til annen modul?» |

**5-stegs sjekkliste:**

```
1. Klassifiser: varme / ventilasjon / styring / feil / modulgrense?
2. Er det K05 (montering/valg), K06 (energi) eller K08 (dokumentasjon)?
3. Trenger du watt/Ib/kWh-regning? → vekselstrom/installasjon
4. Eliminer distraktorer: varmepumpe-COP, kanal-dim, KNX, DALI, lux
5. Velg svar med riktig fagbegrep (tilluft, gulvføler, varmegjenvinning)
```

**Modulgrense-tabell:**

| Distraktor | Riktig modul |
|------------|--------------|
| **P = U × I, Ib, kWh-regning, cos φ** | `vekselstrom-effekt` |
| **B16 holder?, sum W → Ib, Iz, kabeldimensjon** | `installasjon`, `vern-selektivitet` |
| **Symbol ovn/varme/trappe** | `kretsskjemaer-symboler` |
| **Multimeter, isolasjonsmåling, CAT** | `maaling-feilsoking` |
| **lm, lx, LED, dimmer** | `belysning` |
| **KNX, DALI, Modbus, smarthus-bus** | **Utenfor ELE3030 varme-ventilasjon** |
| **Luftmengde m³/h, kanal 160 mm, trykkfall** | **VVS — utenfor ELE3030** |
| **COP, SCOP, inverter varmepumpe** | **Utenfor ELE3030** |
| **Varmepumpe kuldekjøring, defrost dybde** | **VVS — distraktor** |

**Quiz-design — modulgrense (v1.0.1):**

| Tema | `varme-ventilasjon`-quiz | Annen modul |
|------|--------------------------|-------------|
| Varmeoverføring, W vs kWh (kvalitativt) | ✅ | Vekselstrøm: **kWh-regning** ❌ |
| Panelovn, gulvvarme, varmekabel | ✅ | — |
| Termostat, gulvføler, natt senking | ✅ | — |
| Tilluft, avtrekk, balansert, varmegjenvinning | ✅ | — |
| Inneklima, fukt, luftkvalitet (prinsipp) | ✅ | — |
| Feilsøking varme/vifte (symptom) | ✅ | Måling: **prosedyre** ❌ |
| «3× 2000 W → Ib?» / «B16 for 2500 W?» | ❌ | `vekselstrom-effekt` / `installasjon` |
| «2000 W × 5 h = ? kWh» | ❌ | `vekselstrom-effekt` |
| «Dimensjon avtrekkskanal» / «m³/h» | ❌ | **VVS** |
| «COP 4,2 vs panelovn» | ❌ | **Modulgrense** |
| «KNX-termostat standard» / DALI | ❌ | **Distraktor** |
| «lm/lx/dimmer på kjøkken» | ❌ | `belysning` |
| «Eksakt W/m² gulvvarme» uten pensum | ❌ | ⚠️ [VERIFISER] før tall-stems |

**Integrert scenario (eksempel):**

«**Nytt bad:** gulvvarme **800 W**, **avtrekksvifte**, **termostat med gulvføler**, eier vil ha **lavt forbruk** og **godt inneklima**.»

| Steg | Vurdering |
|------|-----------|
| **K05** | **Gulvvarme + føler**, **vifte**, **sone/IP** |
| **K06** | **Tidsprogram**, **ikke max temp hele døgnet**, **vifte ved behov** |
| **K08** | **Noter effekt og type** i **dokumentasjon** |
| **Elektrisk (modulgrense)** | **800 W + vifte** → **Ib/vern/dimensjonering** pekes til `installasjon` / `vekselstrom-effekt` — **ikke regn i varme-quiz** |
| **Feil svar** | «**KNX-styring påkrevd**» · «**Regn kanal 125 mm**» · «**Varmepumpe COP**» |

## Forklaring

Eksamen **blander moduler** med **samme ord** (watt, termostat, vifte, energi). **Sjekkliste** og **modulgrense** er **L6-kjerne**.

**Scenario — «Hvilken påstand er feil?»**

- A) **Varmegjenvinning** reduserer **varmetap** via **avtrekksluft**  
- B) **Gulvvarme** i bad krever **termostat med gulvføler** i **typisk løsning**  
- C) **Balansert ventilasjon** har **både tilluft og avtrekk**  
- D) **Elektriker dimensjonerer alltid luftmengde i m³/h** for **boligaggregat**

**Riktig feil:** **D** — **luftmengde** er **VVS**, **ikke** elektriker **pensum**.

## Viktige begreper

- **Hoppe modul** uten sjekkliste
- **Watt/Ib-regning** i **ren ventilasjons-stem**
- **KNX/varmepumpe** som **normal**
- **Kanal-dimensjon** som **svar**
- **Belysning/dimmer** i **varme-scenario** uten **grunn**

| # | Felle | Riktig |
|:-:|-------|--------|
| 1 | COP = panelovn | **Ulike system** — **modulgrense** |
| 2 | Avtrekk uten tilluft OK alltid | **Luftvei** — **L3** |
| 3 | Termostat = lavere watt | **Styrer tid/temp** |
| 4 | KNX = pensum | **Enkel styring** |
| 5 | m³/h = elektriker | **VVS** |

## Huskeregler

- **Sjekkliste før svar**
- **Regning** → **vekselstrøm/installasjon**
- **Kanal/luftmengde/COP** = **felle**
- **K06** = **styring + varmegjenvinning + senking**

## Oppsummering

L6 er **integrasjon og eksamenstaktikk**. Modulen `varme-ventilasjon` gir **praktisk varme- og ventilasjonsforståelse** for **montør på ELE3030** — **uten** VVS-dimensjonering, **uten** varmepumpe-beregning og **uten** automasjonsdybde.',
    12,
    6,
    TRUE,
    '{"learning_objectives":["5-stegs sjekkliste for varme- og ventilasjonsoppgaver","Modulgrense mot vekselstrøm, installasjon, belysning, måling, KNX, varmepumpe, VVS","Integrerte scenario — bolig bad, hytte, balansert anlegg","Eliminere distraktorer systematisk"],"competence_refs":["K05","K06","K08"],"phase":2,"review_status":"approved","content_version":"1.0.2"}'::jsonb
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
SELECT slug, title FROM public.modules WHERE slug = 'varme-ventilasjon';

SELECT l.slug, l.title, l.estimated_minutes,
       (l.metadata->>'content_version') AS content_version
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'varme-ventilasjon'
ORDER BY l.sort_order;

SELECT COUNT(*) AS varme_ventilasjon_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'varme-ventilasjon';
-- Expected: 6