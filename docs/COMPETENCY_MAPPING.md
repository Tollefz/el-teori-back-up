# El-Teori — Kompetansemål-mapping (ELE03-04)

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Kilde:** [Udir ELE03-04 kompetansemål](https://www.udir.no/lk20/ele03-04/kompetansemaal-og-vurdering/kv995)  
**Referanse:** [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md)

---

## Formål

Kvalitetssikre innholdsstrukturen i El-Teori mot **offisielle kompetansemål** i læreplan Vg3 elektrikerfaget (ELE03-04, gyldig fra 1.1.2026).

**Mapping-modell:**

```
Kompetansemål (K01–K20, Udir)
  ↓
Modul / tema (module)
  ↓
Leksjon (lesson)
  ↓
Quiz (questions)
```

**Scope for El-Teori:** Teoriprøve / skriftlig eksamen (ELE3030). Noen kompetansemål er **yrkesfaglige og refleksjonsbaserte** — de mappes, men prioriteres lavere i quiz-volum.

---

## 1. Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Offisielle kompetansemål (Udir) | **20** |
| Planlagte moduler (CONTENT_ARCHITECTURE) | **20** |
| Kompetansemål med full dekning (etter Phase 3) | **14** |
| Kompetansemål med delvis dekning | **4** |
| Kompetansemål uten dedikert modul | **6** (K10, K12, K13, K16–K19) |
| Anbefalte nye moduler | **3–5** |
| Temaer uten direkte kompetansemål | **3** (T01, T02, T03) |

---

## 2. Kjerneelementer → kompetansemål

| Kjerneelement | Kompetansemål |
|---------------|---------------|
| Planlegging, risikovurdering og verifikasjon | K01, K02, K14, K15, K20 |
| Fagmessig utførelse | K04, K05, K06, K07, K08, K09, K10, K11, K12, K13 |
| Energieffektivisering | K06, K09, K15, K18 |
| Lover og forskrifter | K01, K02, K03, K04, K19 |

---

## 3. Mapping per kompetansemål

---

### K01 — Planlegging, gjennomføring og dokumentasjon

**Offisielt mål:**  
Planlegge, gjennomføre og dokumentere arbeidsoppdragene individuelt og i samarbeid med andre i henhold til gjeldende regelverk og bedriftens internkontrollsystem, og begrunne valgene som er gjort.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Planlegging · Lover og forskrifter |
| **Dekningsstatus** | ⚠️ Delvis (Phase 1 starter dekning) |
| **Moduler** | `sikkerhet` · `fel-generelt` · `dokumentasjon-fdv` · `nek-400-normer` |
| **Leksjoner (planlagt)** | `internkontroll-hms` · `fel-innledning` · `fdv-dokumentasjon` * · `samsvarserklaring` * · `arbeidsplanlegging` * |
| **Leksjoner (Phase 1)** | `internkontroll-hms` · `fel-innledning` |
| **Estimert spørsmål** | **25** (5 leksjons-quiz + 5 modul-øving) |
| **Phase** | P1 delvis · P2/P3 full |

**Quiz-fordeling:**
- Leksjons-quiz: 20 (4 per leksjon × 5 leksjoner)
- Modul-øving: 5 (kryss-modul)

*\* = leksjon foreslått, finnes ikke i dagens plan*

```
K01
 ↓
[sikkerhet] [fel-generelt] [dokumentasjon-fdv] [nek-400-normer]
 ↓
internkontroll-hms · fel-innledning · fdv-dokumentasjon · samsvarserklaring · arbeidsplanlegging
 ↓
Quiz: ~25 spørsmål
```

---

### K02 — Risikovurdering og beskyttelse

**Offisielt mål:**  
Risikovurdere anlegg og utstyr med hensyn til beskyttelse mot elektrisk sjokk, overstrøm, overspenning, brann, elektromagnetisk støy og ytre påvirkninger.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Planlegging · Lover og forskrifter |
| **Dekningsstatus** | ⚠️ Delvis — **EMC og overspenning mangler dedikert leksjon** |
| **Moduler** | `sikkerhet` · `fel-forskrifter` · `fel-generelt` |
| **Leksjoner (planlagt)** | `risikovurdering` · `beskyttelse-sjokk` · `overstrom-beskyttelse` · `rom-soner-ip` · `overspenning-beskyttelse` * · `emc-stoy` * |
| **Leksjoner (Phase 1)** | `risikovurdering` · `beskyttelse-sjokk` · `overstrom-beskyttelse` · `rom-soner-ip` |
| **Estimert spørsmål** | **35** |
| **Phase** | P1 delvis · P2 full |

```
K02
 ↓
[sikkerhet] [fel-forskrifter]
 ↓
risikovurdering · beskyttelse-sjokk · overstrom-beskyttelse · rom-soner-ip · overspenning-beskyttelse · emc-stoy
 ↓
Quiz: ~35 spørsmål
```

---

### K03 — Sikkerhet, førstehjelp og HMS

**Offisielt mål:**  
Arbeide med hensyn til sikkerhet ved arbeid i og drift av elektriske anlegg, utføre livreddende førstehjelp, arbeide i tråd med ergonomiske prinsipper, bruke verneutstyr og drøfte hvordan sikkerhetsarbeid kan forebygge ulykker og skader.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Lover og forskrifter |
| **Dekningsstatus** | ⚠️ Delvis — **ergonomi mangler leksjon** |
| **Moduler** | `sikkerhet` · `verneutstyr-forstehjelp` |
| **Leksjoner (planlagt)** | `arbeid-ved-spenning` · `forstehjelp-strom` · `verneutstyr` · `ergonomi-arbeidsmiljo` * · `forebygging-ulykker` * |
| **Leksjoner (Phase 1)** | `arbeid-ved-spenning` · `forstehjelp-strom` · `verneutstyr` |
| **Estimert spørsmål** | **30** |
| **Phase** | P1 delvis · P2 full |

**Merk:** `verneutstyr` og `forstehjelp-strom` finnes både i `sikkerhet` (P1) og `verneutstyr-forstehjelp` (P2) — **duplikasjonsrisiko**. Anbefaling: behold i `sikkerhet` for P1; utvid `verneutstyr-forstehjelp` med dypere innhold i P2.

```
K03
 ↓
[sikkerhet] [verneutstyr-forstehjelp]
 ↓
arbeid-ved-spenning · forstehjelp-strom · verneutstyr · ergonomi-arbeidsmiljo · forebygging-ulykker
 ↓
Quiz: ~30 spørsmål
```

---

### K04 — Verktøy, verneutstyr og vedlikehold

**Offisielt mål:**  
Velge egnet verktøy og verneutstyr til arbeidsoppdragene og gjøre rede for vedlikeholdsrutinene for verktøy og verneutstyr i bedriftens internkontrollsystem.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse · Lover og forskrifter |
| **Dekningsstatus** | ⚠️ Delvis — **verktøyinspeksjon mangler leksjon** |
| **Moduler** | `verneutstyr-forstehjelp` · `sikkerhet` |
| **Leksjoner (planlagt)** | `verneutstyr` · `verktoy-inspeksjon` * · `internkontroll-hms` · `vedlikehold-verktoy` * |
| **Leksjoner (Phase 1)** | `verneutstyr` · `internkontroll-hms` |
| **Estimert spørsmål** | **20** |
| **Phase** | P1 delvis · P2 full |

```
K04
 ↓
[verneutstyr-forstehjelp] [sikkerhet]
 ↓
verneutstyr · verktoy-inspeksjon · internkontroll-hms · vedlikehold-verktoy
 ↓
Quiz: ~20 spørsmål
```

---

### K05 — Fordelingssystemer

**Offisielt mål:**  
Montere og sette i drift ulike fordelingssystemer fra inntak til belastning med tilhørende målearrangement, ekomutstyr og jordingssystem, dimensjonere ledning, kabel og vern og vurdere behov for kompenserende tiltak med hensyn til effektfaktor ved inntak.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse |
| **Dekningsstatus** | ⚠️ Delvis i Phase 1 — full etter Phase 2 |
| **Moduler** | `installasjon` · `jording-potentialutjevning` · `vern-kabel-dimensjonering` · `vekselstrom-effekt` · `ekom-datanettverk` (måler/ekom) |
| **Leksjoner (planlagt)** | `fordelingstavle` · `inntak-kurser` · `jording-potential` · `kabel-dimensjonering` · `vern-selektivitet` · `effektfaktor-inntak` * · `malearrangement` * · `ekom-inntak` * |
| **Leksjoner (Phase 1)** | `fordelingstavle` · `inntak-kurser` · `jording-potential` · `kabel-dimensjonering` · `vern-selektivitet` |
| **Estimert spørsmål** | **45** |
| **Phase** | P1 delvis · P2 full |

```
K05
 ↓
[installasjon] [jording-potentialutjevning] [vern-kabel-dimensjonering] [vekselstrom-effekt] [ekom-datanettverk]
 ↓
fordelingstavle · inntak-kurser · jording-potential · kabel-dimensjonering · vern-selektivitet · effektfaktor-inntak · malearrangement
 ↓
Quiz: ~45 spørsmål
```

---

### K06 — Lys, varme, variabel last og energimerking

**Offisielt mål:**  
Montere, sette i drift og konfigurere ulike brukertilpassede og energieffektive installasjoner for lys, varme og variabel last med styringsutstyr og sensorer, vurdere og iverksette tiltak mot elektromagnetisk støy og gjøre rede for bygningers energikarakter og energimerking av utstyr.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse · Energieffektivisering |
| **Dekningsstatus** | ✅ Dekkes av Phase 2/3-moduler |
| **Moduler** | `belysning` · `varme-ventilasjon` · `energieffektivisering` · `motor-styring` (sensorer) |
| **Leksjoner (planlagt)** | `belysningsplanlegging` * · `dali-led-styring` * · `varmekretser` * · `termostat-sikkerhet` * · `sensorer-styring` * · `emc-stoy` * · `energikarakter` * · `energimerking` * |
| **Estimert spørsmål** | **40** |
| **Phase** | P2/P3 |

```
K06
 ↓
[belysning] [varme-ventilasjon] [energieffektivisering]
 ↓
belysningsplanlegging · dali-led-styring · varmekretser · sensorer-styring · energikarakter · energimerking · emc-stoy
 ↓
Quiz: ~40 spørsmål
```

---

### K07 — Ekom, nettverk, datasikkerhet

**Offisielt mål:**  
Montere og konfigurere nettverkstilknyttet radiobasert og kablet utstyr for brukertilpassede og energieffektive installasjoner og beskrive hvordan datasikkerhet og personvern er ivaretatt.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse · Lover og forskrifter (datasikkerhet) |
| **Dekningsstatus** | ✅ Dekkes av `ekom-datanettverk` (Phase 3) |
| **Moduler** | `ekom-datanettverk` |
| **Leksjoner (planlagt)** | `kraft-vs-ekom` * · `datakabling` * · `tradlost-grunnlag` * · `nettverksoppsett` * · `datasikkerhet-personvern` * |
| **Estimert spørsmål** | **25** |
| **Phase** | P3 |

```
K07
 ↓
[ekom-datanettverk]
 ↓
kraft-vs-ekom · datakabling · tradlost-grunnlag · nettverksoppsett · datasikkerhet-personvern
 ↓
Quiz: ~25 spørsmål
```

---

### K08 — Motorstyring og PLS

**Offisielt mål:**  
Montere, programmere og konfigurere styringssystemer for motor med regulator og sensordata for å oppnå ønsket resultat, og vurdere og iverksette tiltak mot elektromagnetisk støy.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse |
| **Dekningsstatus** | ✅ Dekkes av `motor-styring` (Phase 3) |
| **Moduler** | `motor-styring` · `kretsskjemaer-symboler` (skjema) |
| **Leksjoner (planlagt)** | `motor-grunnlag` * · `startmetoder` * · `pls-grunnfunksjoner` * · `regulator-sensor` * · `emc-motor` * |
| **Estimert spørsmål** | **30** |
| **Phase** | P3 |

```
K08
 ↓
[motor-styring]
 ↓
motor-grunnlag · startmetoder · pls-grunnfunksjoner · regulator-sensor · emc-motor
 ↓
Quiz: ~30 spørsmål
```

---

### K09 — Lokal energiproduksjon

**Offisielt mål:**  
Montere og konfigurere anlegg for lokal energiproduksjon med energilagring, laststyring og energileveranse til nett og gjøre rede for hvordan dette påvirker anleggets energiøkonomi.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Energieffektivisering · Fagmessig utførelse |
| **Dekningsstatus** | ⚠️ Delvis — `energieffektivisering` dekker intro, **sol/batteri/nett trenger egne leksjoner** |
| **Moduler** | `energieffektivisering` · *(anbefalt utvidelse)* |
| **Leksjoner (planlagt)** | `solceller-grunnlag` * · `batterilagring` * · `laststyring` * · `energiokonomi-nett` * |
| **Estimert spørsmål** | **25** |
| **Phase** | P3 |

```
K09
 ↓
[energieffektivisering]
 ↓
solceller-grunnlag · batterilagring · laststyring · energiokonomi-nett
 ↓
Quiz: ~25 spørsmål
```

---

### K10 — Nød- og reservestrøm

**Offisielt mål:**  
Montere og konfigurere nød- og reservestrømforsyningsanlegg, avbruddsfrie strømforsyningsanlegg og koblingsutstyr for prioriterte laster og gjøre rede for farer forbundet med arbeid på batterianlegg.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse |
| **Dekningsstatus** | ❌ **Ingen modul i CONTENT_ARCHITECTURE** |
| **Moduler (anbefalt ny)** | **`nod-reservestrom`** |
| **Leksjoner (foreslått)** | `nodstrom-krav` · `ups-anlegg` · `prioriterte-laster` · `batterifarer` |
| **Estimert spørsmål** | **20** |
| **Phase** | P3 (ny modul) |

```
K10
 ↓
[nod-reservestrom]  ← MANGLER I DAGENS STRUKTUR
 ↓
nodstrom-krav · ups-anlegg · prioriterte-laster · batterifarer
 ↓
Quiz: ~20 spørsmål
```

---

### K11 — Brannalarm og sikkerhetssystemer

**Offisielt mål:**  
Montere og konfigurere brannalarm og adgangs- og sikkerhetssystemer og vurdere ulike typer detektorer og alarmgivere og plasseringen deres.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse |
| **Dekningsstatus** | ✅ Dekkes av `brannalarm-sikkerhet` (Phase 3) |
| **Moduler** | `brannalarm-sikkerhet` |
| **Leksjoner (planlagt)** | `brannalarm-komponenter` * · `detektorer-plassering` * · `adgangskontroll` * · `stromforsyning-sikkerhet` * |
| **Estimert spørsmål** | **20** |
| **Phase** | P3 |

```
K11
 ↓
[brannalarm-sikkerhet]
 ↓
brannalarm-komponenter · detektorer-plassering · adgangskontroll · stromforsyning-sikkerhet
 ↓
Quiz: ~20 spørsmål
```

---

### K12 — Føringsvei og forlegning

**Offisielt mål:**  
Montere føringsvei og installere ledning, kabel og fiber i henhold til krav til forlegning, og gjøre rede for hvordan forlegning påvirker strømføringsevne og transmisjonsegenskaper.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse |
| **Dekningsstatus** | ❌ **Ingen modul i CONTENT_ARCHITECTURE** |
| **Moduler (anbefalt ny)** | **`foringsvei-forlegning`** |
| **Leksjoner (foreslått)** | `foringsvei-typer` · `forlegning-krav` · `fiber-installasjon` · `stromforingskapasitet` |
| **Estimert spørsmål** | **20** |
| **Phase** | P3 (ny modul) |

```
K12
 ↓
[foringsvei-forlegning]  ← MANGLER I DAGENS STRUKTUR
 ↓
foringsvei-typer · forlegning-krav · fiber-installasjon · stromforingskapasitet
 ↓
Quiz: ~20 spørsmål
```

---

### K13 — Skjøting og terminering

**Offisielt mål:**  
Skjøte og terminere ulike kabler og andre ledende forbindelser ved bruk av egnet metode, verktøy, pressutstyr og tiltrekkingsmoment, og gjøre rede for materialenes mekaniske og kjemiske egenskaper.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Fagmessig utførelse |
| **Dekningsstatus** | ❌ **Ingen modul i CONTENT_ARCHITECTURE** |
| **Moduler (anbefalt ny)** | **`skjoting-terminering`** |
| **Leksjoner (foreslått)** | `skjotemetoder` · `terminering` · `pressutstyr-moment` · `kabelmaterialer` |
| **Estimert spørsmål** | **15** |
| **Phase** | P3 (ny modul) |

```
K13
 ↓
[skjoting-terminering]  ← MANGLER I DAGENS STRUKTUR
 ↓
skjotemetoder · terminering · pressutstyr-moment · kabelmaterialer
 ↓
Quiz: ~15 spørsmål
```

---

### K14 — Feilsøking og vedlikehold

**Offisielt mål:**  
Foreta systematisk feilsøking, reparasjoner og vedlikehold på elektriske anlegg og utstyr og vurdere lønnsomheten til reparasjoner.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Planlegging · Fagmessig utførelse |
| **Dekningsstatus** | ⚠️ Delvis i Phase 1 (`maleteknikk`) — full etter Phase 2 |
| **Moduler** | `feilsoking-verifikasjon` · `maleteknikk` |
| **Leksjoner (planlagt)** | `feilsokingsmetode` * · `maleinstrumenter` · `isolasjonsmotstand` · `reparasjon-lonnsomhet` * · `vedlikehold-rutiner` * |
| **Leksjoner (Phase 1)** | `maleinstrumenter` · `isolasjonsmotstand` · `sikker-maling` |
| **Estimert spørsmål** | **30** |
| **Phase** | P1 delvis · P2 full |

```
K14
 ↓
[feilsoking-verifikasjon] [maleteknikk]
 ↓
feilsokingsmetode · maleinstrumenter · isolasjonsmotstand · reparasjon-lonnsomhet · vedlikehold-rutiner
 ↓
Quiz: ~30 spørsmål
```

---

### K15 — Vurdering av tilstand og kvalitet

**Offisielt mål:**  
Vurdere tilstand og kvalitet på installasjoner og anbefale utbedringer og forbedringer i funksjon, sikkerhet og energieffektivitet.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Planlegging · Energieffektivisering |
| **Dekningsstatus** | ⚠️ Delvis — overlapper K14 og K20 |
| **Moduler** | `feilsoking-verifikasjon` · `energieffektivisering` · `maleteknikk` |
| **Leksjoner (planlagt)** | `tilstandsvurdering` * · `verifikasjon-krav` * · `utbedringsforslag` * · `energieffektiv-forbedring` * |
| **Estimert spørsmål** | **20** |
| **Phase** | P2/P3 |

```
K15
 ↓
[feilsoking-verifikasjon] [energieffektivisering]
 ↓
tilstandsvurdering · verifikasjon-krav · utbedringsforslag · energieffektiv-forbedring
 ↓
Quiz: ~20 spørsmål
```

---

### K16 — Mestring og arbeidsmiljø

**Offisielt mål:**  
Diskutere verdien av å oppleve mestring og stolthet over eget arbeid og av å oppleve tilhørighet og trygghet i et arbeidsmiljø uavhengig av kjønn og kultur.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Tverrfaglig (ikke kjerneelement) |
| **Dekningsstatus** | ❌ Ingen modul — **lav teoriprøve-relevans** |
| **Moduler** | *(ingen)* — valgfri: `yrkesliv-arbeidsmiljo` |
| **Estimert spørsmål** | **0–5** (valgfritt) |
| **Phase** | Utenfor MVP-scope |

**Vurdering:** Refleksjonsbasert mål. Ikke typisk for flervalgsteoriprøve. Kan utelates fra quiz eller dekkes med 2–3 refleksjonsspørsmål i egen seksjon senere.

---

### K17 — Bedriftsdemokrati og arbeidsliv

**Offisielt mål:**  
Reflektere over bedriftsdemokratiets og det organiserte arbeidslivets forutsetninger, verdier og regler og hvordan et regulert arbeidsliv kan bidra til å motvirke arbeidslivskriminalitet, diskriminering og forskjellbehandling.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Tverrfaglig |
| **Dekningsstatus** | ❌ Ingen modul — **lav teoriprøve-relevans** |
| **Moduler** | *(ingen)* |
| **Estimert spørsmål** | **0–5** (valgfritt) |
| **Phase** | Utenfor MVP-scope |

---

### K18 — Etikk og bærekraft

**Offisielt mål:**  
Drøfte etiske dilemmaer ved valg av elektriske produkter og løsninger og diskutere bærekraft og konsekvenser av ressursbruk lokalt, regionalt og globalt.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Energieffektivisering · Tverrfaglig |
| **Dekningsstatus** | ⚠️ Delvis — kan utvides i `energieffektivisering` |
| **Moduler** | `energieffektivisering` · *(valgfri ny: `baerekraft-etikk`)* |
| **Leksjoner (foreslått)** | `baerekraft-valg` * · `etiske-dilemmaer` * · `ressursbruk` * |
| **Estimert spørsmål** | **10** |
| **Phase** | P3 (lav prioritet) |

```
K18
 ↓
[energieffektivisering] [baerekraft-etikk?]
 ↓
baerekraft-valg · etiske-dilemmaer · ressursbruk
 ↓
Quiz: ~10 spørsmål
```

---

### K19 — Avfall og miljø

**Offisielt mål:**  
Håndtere avfall etter eget arbeid på en miljømessig og økonomisk riktig måte, drøfte produkters miljøprestasjon og slette sensitiv informasjon ved avhending.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Lover og forskrifter · Tverrfaglig |
| **Dekningsstatus** | ❌ Ingen modul — **moderat teoriprøve-relevans** |
| **Moduler** | *(valgfri: utvid `baerekraft-etikk` eller `sikkerhet`)* |
| **Leksjoner (foreslått)** | `avfallshandtering` * · `miljoprestasjon` * · `sletting-sensitiv-info` * |
| **Estimert spørsmål** | **10** |
| **Phase** | P3 (lav prioritet) |

---

### K20 — Dokumentasjon og refleksjon

**Offisielt mål:**  
Dokumentere eget arbeid, vurdere arbeidsmetoder, faglige løsninger, kvalitet og estetikk i arbeidsoppdraget, foreslå forbedringer og reflektere rundt mulige endringer.

| Felt | Innhold |
|------|---------|
| **Kjerneelement** | Planlegging |
| **Dekningsstatus** | ✅ Dekkes av `dokumentasjon-fdv` (Phase 3) — overlapper K01 |
| **Moduler** | `dokumentasjon-fdv` · `feilsoking-verifikasjon` |
| **Leksjoner (planlagt)** | `fdv-dokumentasjon` * · `samsvarserklaring` * · `kvalitetsvurdering` * · `forbedringsforslag` * |
| **Estimert spørsmål** | **20** |
| **Phase** | P3 |

```
K20
 ↓
[dokumentasjon-fdv]
 ↓
fdv-dokumentasjon · samsvarserklaring · kvalitetsvurdering · forbedringsforslag
 ↓
Quiz: ~20 spørsmål
```

---

## 4. Modul → kompetansemål (omvendt mapping)

| Modul (slug) | Kompetansemål | Status |
|--------------|---------------|--------|
| `grunnleggende-elektrisitet` | *(støttende — ikke direkte KM)* | Eksamen-grunnlag |
| `vekselstrom-effekt` | K05, K06 (delvis) | Støttet indirekte |
| `kretsskjemaer-symboler` | K05, K08 (delvis) | Støttet indirekte |
| `sikkerhet` | K01, K02, K03, K04 | ✅ Phase 1 |
| `verneutstyr-forstehjelp` | K03, K04 | ⚠️ Overlapper `sikkerhet` |
| `fel-generelt` | K01, K02 | Phase 2 |
| `fel-forskrifter` | K02 | ✅ Phase 1 |
| `nek-400-normer` | K01, K02 | Phase 2 |
| `maleteknikk` | K14, K15 | ✅ Phase 1 |
| `feilsoking-verifikasjon` | K14, K15, K20 | Phase 2 |
| `installasjon` | K05 | ✅ Phase 1 |
| `jording-potentialutjevning` | K05 | Phase 2 |
| `vern-kabel-dimensjonering` | K05 | Phase 2 |
| `belysning` | K06 | Phase 2 |
| `varme-ventilasjon` | K06 | Phase 2 |
| `motor-styring` | K08 | Phase 3 |
| `ekom-datanettverk` | K05, K07 | Phase 3 |
| `brannalarm-sikkerhet` | K11 | Phase 3 |
| `energieffektivisering` | K06, K09, K15, K18 | Phase 3 |
| `dokumentasjon-fdv` | K01, K20 | Phase 3 |

---

## 5. Gap-analyse

### 5.1 Manglende moduler (krever nye temaer)

| Prioritet | Foreslått slug | Kompetansemål | Begrunnelse |
|-----------|----------------|---------------|-------------|
| **P1** | `nod-reservestrom` | K10 | Eget kompetansemål, ingen dekning |
| **P1** | `foringsvei-forlegning` | K12 | Eget kompetansemål, ingen dekning |
| **P2** | `skjoting-terminering` | K13 | Eget kompetansemål, praktisk/teori relevant |
| **P3** | `baerekraft-etikk` | K18, K19 | Valgfri — lav eksamensvekt |
| **P3** | `yrkesliv-arbeidsmiljo` | K16, K17 | Valgfri — utenfor teoriprøve |

**Anbefaling:** Utvid CONTENT_ARCHITECTURE fra **20 → 23 moduler** for full læreplandekning. Behold 20 for Phase 1–2 hvis scope er teoriprøve; legg til K10/K12/K13 i Phase 3.

---

### 5.2 Manglende leksjoner (innen eksisterende moduler)

| Modul | Manglende leksjon | Kompetansemål |
|-------|-------------------|---------------|
| `sikkerhet` | `ergonomi-arbeidsmiljo` | K03 |
| `sikkerhet` | `forebygging-ulykker` | K03 |
| `fel-forskrifter` | `overspenning-beskyttelse` | K02 |
| `fel-forskrifter` / flere | `emc-stoy` | K02, K06, K08 |
| `verneutstyr-forstehjelp` | `verktoy-inspeksjon` | K04 |
| `verneutstyr-forstehjelp` | `vedlikehold-verktoy` | K04 |
| `installasjon` | `effektfaktor-inntak` | K05 |
| `installasjon` | `malearrangement` | K05 |
| `energieffektivisering` | `solceller-grunnlag` · `batterilagring` | K09 |
| `dokumentasjon-fdv` | `fdv-dokumentasjon` · `samsvarserklaring` | K01, K20 |
| `feilsoking-verifikasjon` | `reparasjon-lonnsomhet` | K14 |
| `feilsoking-verifikasjon` | `tilstandsvurdering` | K15 |

**Sum:** ~15 nye leksjoner innen eksisterende moduler.

---

### 5.3 Temaer uten direkte støtte i læreplanen

Disse modulene i CONTENT_ARCHITECTURE har **ikke eget kompetansemål**, men er **berettiget for teoriprøve**:

| Modul | Vurdering | Anbefaling |
|-------|-----------|------------|
| `grunnleggende-elektrisitet` | Grunnlag for alle KM — Ohm, effekt, kretser | **Behold** — merk som `metadata.type: "foundation"` |
| `vekselstrom-effekt` | Understøtter K05/K06 (effektfaktor) | **Behold** — koble til K05/K06 i metadata |
| `kretsskjemaer-symboler` | Understøtter K05/K08 implicit | **Behold** — koble til K05/K08 i metadata |

Disse er **ikke feil**, men skal merkes som støttende temaer, ikke kompetansemål i seg selv.

---

### 5.4 Strukturelle problemer

| Problem | Beskrivelse | Anbefaling |
|---------|-------------|------------|
| **Duplikasjon T04/T05** | `verneutstyr` og `forstehjelp-strom` finnes i både `sikkerhet` og `verneutstyr-forstehjelp` | P1: kun i `sikkerhet`. P2: `verneutstyr-forstehjelp` = avansert/dypere |
| **K05 spredt over 5 moduler** | Fordeling, jording, vern, vekselstrøm, ekom | OK — bruk `metadata.competence_refs: ["K05"]` på alle |
| **EMC mangler** | Nevnt i K02, K06, K08 — ingen felles leksjon | Legg `emc-stoy` i `fel-forskrifter` eller egen mikroleksjon |
| **Phase 2 dekker ikke K10–K13** | 15 moduler når ikke full læreplan | Utvid til 23 moduler i Phase 3 |

---

## 6. Dekningsmatrise

| KM | Phase 1 | Phase 2 (15 mod.) | Phase 3 (20+ mod.) | Teoriprøve-prioritet |
|----|---------|-------------------|---------------------|----------------------|
| K01 | ⚠️ | ⚠️ | ✅ | Høy |
| K02 | ⚠️ | ✅ | ✅ | Høy |
| K03 | ⚠️ | ✅ | ✅ | Høy |
| K04 | ⚠️ | ✅ | ✅ | Medium |
| K05 | ⚠️ | ✅ | ✅ | Høy |
| K06 | ❌ | ✅ | ✅ | Høy |
| K07 | ❌ | ❌ | ✅ | Medium |
| K08 | ❌ | ❌ | ✅ | Medium |
| K09 | ❌ | ❌ | ⚠️ | Medium |
| K10 | ❌ | ❌ | ❌ * | Medium |
| K11 | ❌ | ❌ | ✅ | Medium |
| K12 | ❌ | ❌ | ❌ * | Medium |
| K13 | ❌ | ❌ | ❌ * | Lav–medium |
| K14 | ⚠️ | ✅ | ✅ | Høy |
| K15 | ❌ | ⚠️ | ✅ | Medium |
| K16 | ❌ | ❌ | ❌ | Lav |
| K17 | ❌ | ❌ | ❌ | Lav |
| K18 | ❌ | ❌ | ⚠️ | Lav |
| K19 | ❌ | ❌ | ❌ | Lav |
| K20 | ❌ | ⚠️ | ✅ | Høy |

*\* = krever nye moduler (K10, K12, K13)*

**Phase 1 dekker delvis:** K01, K02, K03, K04, K05, K14 (~6 av 20)  
**Phase 2 (15 moduler) dekker:** +K06, K15 delvis (~12 av 20)  
**Phase 3 (20 moduler) dekker:** +K07, K08, K11, K20 (~16 av 20)  
**Full dekning krever:** +3 moduler (K10, K12, K13) og valgfritt YFL-innhold

---

## 7. Estimert spørsmålsvolum per kompetansemål

| KM | Spørsmål (full pensum) | Phase 1 | Phase 2 | Phase 3 |
|----|------------------------|---------|---------|---------|
| K01 | 25 | 8 | 15 | 25 |
| K02 | 35 | 12 | 28 | 35 |
| K03 | 30 | 12 | 22 | 30 |
| K04 | 20 | 6 | 14 | 20 |
| K05 | 45 | 15 | 38 | 45 |
| K06 | 40 | 0 | 30 | 40 |
| K07 | 25 | 0 | 0 | 25 |
| K08 | 30 | 0 | 0 | 30 |
| K09 | 25 | 0 | 0 | 20 |
| K10 | 20 | 0 | 0 | 0 * |
| K11 | 20 | 0 | 0 | 20 |
| K12 | 20 | 0 | 0 | 0 * |
| K13 | 15 | 0 | 0 | 0 * |
| K14 | 30 | 10 | 25 | 30 |
| K15 | 20 | 0 | 10 | 20 |
| K16–K19 | 0–25 | 0 | 0 | 0–10 |
| K20 | 20 | 0 | 5 | 20 |
| **Sum** | **~420–445** | **~63** | **~187** | **~370** |

*\*K10/K12/K13 krever nye moduler før spørsmål kan planlegges*

---

## 8. Anbefalte tiltak

### Umiddelbart (før seed)

1. **Oppdater CONTENT_ARCHITECTURE** med 3 nye moduler: `nod-reservestrom`, `foringsvei-forlegning`, `skjoting-terminering`
2. **Legg til ~15 manglende leksjoner** i eksisterende moduler (se §5.2)
3. **Marker støttende moduler** (T01–T03) med `metadata.type: "foundation"`
4. **Legg `competence_refs`** (K01–K20) i `modules.metadata` og `lessons.metadata`

### Metadata-konvensjon (utvidet)

```json
// modules.metadata
{
  "competence_refs": ["K05", "K02"],
  "core_element": "fagmessig",
  "type": "standard",
  "coverage_status": "partial"
}

// foundation modules
{ "type": "foundation", "competence_refs": [], "supports": ["K05", "K06"] }
```

### Scope-beslutning

| Alternativ | Moduler | KM-dekning | Anbefalt for |
|------------|---------|------------|--------------|
| A — Teoriprøve MVP | 15 (Phase 2) | ~12/20 KM | Rask lansering |
| B — Full faglig | 23 (+ K10/K12/K13) | ~19/20 KM | Komplett læreplansdekning |
| C — Eksamen + YFL | 25 (+ etikk/arbeidsliv) | 20/20 KM | Bred opplæring |

**Anbefaling for El-Teori:** Start med **Alternativ A** (Phase 2), planlegg **Alternativ B** i Phase 3.

---

## 9. Konklusjon

Innholdsstrukturen i CONTENT_ARCHITECTURE **støtter majoriteten** av ELE03-04 kompetansemål, med tydelige hull:

- **3 kompetansemål uten modul** (K10, K12, K13) — må adresseres for full læreplansdekning
- **4 kompetansemål med lav teoriprøve-relevans** (K16–K19) — kan utelates fra MVP
- **3 støttende temaer** (grunnleggende elektrisitet, vekselstrøm, kretsskjemaer) — berettiget, men ikke direkte i læreplanen
- **~15 leksjoner mangler** innen eksisterende moduler for full KM-dekning

Schemaet trenger **ingen endring** — mapping løses via moduler, leksjoner og `metadata.competence_refs`.

---

## Referanser

- [Udir — Kompetansemål ELE03-04](https://www.udir.no/lk20/ele03-04/kompetansemaal-og-vurdering/kv995)
- [Udir — Kjerneelementer](https://www.udir.no/lk20/ele03-04/om-faget/kjerneelementer)
- [CONTENT_ARCHITECTURE.md](./CONTENT_ARCHITECTURE.md)
- [CONTENT_ROADMAP.md](./CONTENT_ROADMAP.md)
- [SEED_CONTENT_PLAN.md](./SEED_CONTENT_PLAN.md)
