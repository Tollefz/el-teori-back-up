# El-Teori — Quiz-utkast NEK 400-modulen (Phase 2)

**Versjon:** 1.0.1  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — NEK 400 Quiz Production (v1 review rettet)  
**Status:** `DRAFT_QUIZ` — re-audit PASS — ikke importert til database  
**Kilde:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1 · [THEORY_NEK400_CORRECTIONS.md](./THEORY_NEK400_CORRECTIONS.md) · [QUIZ_REVIEW_NEK400.md](./QUIZ_REVIEW_NEK400.md)

**Omfang:** 6 leksjoner × variabel fordeling = **40 spørsmål**

| Leksjon | Antall | Slug |
|---------|:------:|------|
| L1 | 6 | `fel-nek-forhold` |
| L2 | 6 | `nek-struktur` |
| L3 | 6 | `normkrav-praksis` |
| L4 | 8 | `tabelloppslag-iz` |
| L5 | 8 | `forlegning-faktorer` |
| L6 | 6 | `nek-eksamen` |

**Modul-ID:** `nek-400-normer`  
**Leksjon-ID:** `nek-400-normer/{lesson_slug}`

**Statistikk:** 20 situasjonsbaserte spørsmål (50 %) · 20 konsept-/navigasjonsspørsmål

**Iz-tabell (veiledende, ref. B1/B2):** 2,5 mm² ≈ 21 A · 4 mm² ≈ 28 A · 6 mm² ≈ 36 A

---

## L1 — FEL og NEK 400 — forhold og hierarki

**Leksjon-ID:** `nek-400-normer/fel-nek-forhold`

### Spørsmål N01

I regelverkshierarkiet for norske lavspenningsanlegg — hvilket lag kommer **directly under** FEL som standard metode for hvordan kravene oppfylles?

A) NEK 400  
B) Internkontroll  
C) El-tilsynsloven  
D) Produktdeklarasjon (CE-merking alene)

**Riktig svar:** A

**Forklaring:** FEL → NEK 400 → montørvalg → internkontroll. NEK er metode under FEL; internkontroll er bedriftens system — ikke normen.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/fel-nek-forhold`

---

### Spørsmål N02 *(scenario)*

Montøren skal legge ny kurs til garasje. Kollegaen sier: «Vi har alltid brukt 2,5 mm² og B16 — det holder.» Hva er riktig faglig svar?

A) Dimensjonering må dokumenteres med tabelloppslag etter NEK 400 — forlegning og omgivelsestemperatur avgjør Iz  
B) Kollegaen har rett fordi garasje alltid er kald og kabelen tåler mer  
C) FEL krever ikke dokumentasjon når det er en enkel garasjekurs  
D) Bedriftens rutine «alltid 2,5 mm²» overstyrer NEK 400 hvis den er eldre enn normen

**Riktig svar:** A

**Forklaring:** «Alltid 2,5 mm²» er ikke regelverksargument. FEL § 23 krever forsvarlig vern; NEK 400 kap. 52 / Tillegg 52B viser hvor mye kabelen tåler for aktuell forlegning.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/fel-nek-forhold`

---

### Spørsmål N03

Hva sier FEL § 10 om NEK 400?

A) Installasjon etter NEK 400 oppfyller normalt FEL; avvik krever dokumentert tilsvarende sikkerhet  
B) NEK 400 er valgfritt fordi § 10 tillater alle løsninger uten dokumentasjon  
C) § 10 sier at kun NEK 400:2010 er gyldig metode  
D) § 10 overfører FEL-krav til internkontrollforskriften

**Riktig svar:** A

**Forklaring:** § 10 gjør NEK 400 til forventet metode — ikke «valgfritt». Avvik er mulig, men da må tilsvarende sikkerhet dokumenteres.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/fel-nek-forhold`

---

### Spørsmål N04

Hva er riktig om internkontroll i forhold til FEL og NEK 400?

A) Internkontroll er bedriftens system for å etterleve regelverket — den erstatter ikke FEL-krav  
B) Internkontroll er det samme som samsvarserklæring til eier  
C) Internkontroll gjelder bare høyspenning og ikke bolig  
D) Internkontroll tillater lavere sikkerhet enn FEL hvis risiko vurderes lav

**Riktig svar:** A

**Forklaring:** Internkontroll = hvordan bedriften organiserer etterlevelse (rutiner, skjemaer). FEL og NEK definerer hva som skal oppfylles — rutiner kan være strengere, aldri slappere.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/fel-nek-forhold`

---

### Spørsmål N05 *(scenario)*

Byggherre spør: «Kan vi droppe NEK 400 og bare følge det dere gjør på andre jobber?» Hva svarer montøren faglig korrekt?

A) NEK 400 er standard metode for FEL-oppfyllelse; avvik krever dokumentert tilsvarende sikkerhet — «slik vi alltid gjør» er ikke nok alene  
B) Ja, vanlig praksis i bransjen erstatter normen når eier godkjenner muntlig  
C) NEK 400 gjelder bare prosjektering, ikke utførelse  
D) FEL krever kun at anlegget ser pent ut — metode er valgfri

**Riktig svar:** A

**Forklaring:** Eksamensfelle: «vanlig praksis» ≠ regelverk. NEK er forventet metode (§ 10). Erfaring uten tabell/dokumentasjon holder ikke som FEL-argument.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/fel-nek-forhold`

---

### Spørsmål N06

Prosjekterende velger kabeldimensjon som avviker fra NEK 400-tabell. Hva krever FEL § 10 for at avviket er forsvarlig?

A) Dokumentasjon som viser tilsvarende sikkerhet som ved NEK-metoden  
B) Muntlig godkjenning fra byggherre  
C) Ingenting — § 10 gir fritt valg uten dokumentasjon  
D) At avviket er billigere enn tabell-løsningen

**Riktig svar:** A

**Forklaring:** § 10: NEK er normal vei. Avvik krever dokumentert tilsvarende sikkerhet — ikke erfaring eller pris alene.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/fel-nek-forhold`

---

## L2 — NEK 400 — struktur og kapitteloversikt

**Leksjon-ID:** `nek-400-normer/nek-struktur`

### Spørsmål N07

Hvor i NEK 400:2022 finner du krav til våtrom (badekar og dusj)?

A) NEK 400-7-701  
B) NEK 400-7-722  
C) NEK 400 kap. 43  
D) NEK 400-6

**Riktig svar:** A

**Forklaring:** NEK 400-7-701 = våtrom. **7-722** = elbillading (omdisponert i 2022). Kap. 43 = overstrømsvern, ikke soner.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-struktur`

---

### Spørsmål N08

Hvor slår du normalt opp strømtålighet Iz for en kabel?

A) NEK 400 kap. 52 / Tillegg 52B  
B) NEK 400 kap. 43  
C) NEK 400 kap. 41  
D) NEK 400-7-701

**Riktig svar:** A

**Forklaring:** Kap. **43** = vern · Kap. **52** / **Tillegg 52B** = kabel, forlegning og tabeller. Eksamensfelle: alt om kabel i kap. 43.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-struktur`

---

### Spørsmål N09

Hvilket NEK 400-kapittel/del dekker jording og beskyttelsesledere (PE)?

A) Kap. 54 (NEK 400-5)  
B) Kap. 52  
C) Kap. 41  
D) NEK 400-6

**Riktig svar:** A

**Forklaring:** **54** = jording · **52** = ledningssystemer/tabell · **41** = beskyttelse mot sjokk · **400-6** = verifikasjon.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-struktur`

---

### Spørsmål N10 *(scenario)*

Kunden vil ha utendørs stikk på terrasse. Montøren har funnet riktig kabeltverrsnitt i kap. 52, men ikke sjekket IP-grad. Hva mangler i tilnærmingen?

A) Krav til ytre påvirkning (IP, fukt, UV) i NEK 400-5 kap. 512/522 — og jordfeilvern etter kap. 41  
B) Kun større tverrsnitt — IP er valgfritt utendørs  
C) Alt utendørs står i kap. 43  
D) Terrasse er unntatt FEL fordi det er privat

**Riktig svar:** A

**Forklaring:** Kapitteloversikt: kabel alene er ikke nok. Ytre påvirkning (512/522), RCD (41 + FEL § 21) og dokumentasjon/verifikasjon må med.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-struktur`

---

### Spørsmål N11

Hva dekker NEK 400-6?

A) Verifikasjon og prøving av installasjon  
B) Våtrom og dusjsoner  
C) Solcelleanlegg  
D) Valg av nettform og jordingssystem

**Riktig svar:** A

**Forklaring:** NEK 400-6 = verifikasjon (2022-struktur). Eldre betegnelse «400-61» er utdatert. Kobles til FEL § 12 ved ferdigstillelse.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/nek-struktur`

---

### Spørsmål N12 *(scenario)*

Montøren skal prosjektere ladeboks i carport og slår opp NEK 400-7-701. Hva er feil?

A) Lading av elbil finnes i NEK 400-7-722 — 7-701 gjelder våtrom  
B) Lading krever ingen norm — kun produktmanual  
C) 7-701 dekker både bad og elbil  
D) Carport er unntatt NEK 400

**Riktig svar:** A

**Forklaring:** **7-701** = bad/dusj · **7-722** = elbillading. I eldre utgaver het våtrom 722 — på ELE3030 med 2022-struktur: skill 701 og 722.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-struktur`

---

## L3 — Normkrav i praksis — hva er obligatorisk?

**Leksjon-ID:** `nek-400-normer/normkrav-praksis`

### Spørsmål N13

Hvilken FEL-paragraf krever kontroll og prøving før nytt anlegg tas i bruk?

A) FEL § 12  
B) FEL § 9  
C) FEL § 10  
D) FEL § 27

**Riktig svar:** A

**Forklaring:** **§ 12** = kontroll, samsvarserklæring, dokumentasjon. **§ 9** = ansvar (hvem skal sørge for etterlevelse) — ikke selve verifikasjonskravet.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/normkrav-praksis`

---

### Spørsmål N14

Hva handler FEL § 9 primært om?

A) Ansvar — hvem forskriften retter seg mot (eier, prosjekterende, utførende)  
B) Krav til isolasjonsmåling ved ferdigstillelse  
C) Tillatt spenningsfall i forbrukerens anlegg  
D) Dispensasjon fra NEK 400

**Riktig svar:** A

**Forklaring:** § 9 = ansvar for etterlevelse og vedlikehold. Verifikasjon = § 12 + NEK 400-6. Eksamensfelle: forveksle § 9 og § 12.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/normkrav-praksis`

---

### Spørsmål N15

I NEK 400-tekst: hva betyr formuleringen «bør»?

A) Anbefaling — avvik kan være mulig med begrunnelse; eksamen tester ofte minimum = «skal»  
B) Det samme som juridisk plikt i FEL  
C) Forbudt praksis  
D) Kun relevant for høyspenning

**Riktig svar:** A

**Forklaring:** **Skal** = obligatorisk i normen. **Bør** = anbefalt. På ELE3030: skille minimum (krav) fra god ekstra praksis.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/normkrav-praksis`

---

### Spørsmål N16 *(scenario)*

Nytt bad er ferdig koblet. Montøren sier: «Det ser bra ut, RCD har testknapp — da er vi ferdige.» Hva mangler før overlevering?

A) Måling (isolasjon, PE-kontinuitet, RCD-funksjon), oppdatert dokumentasjon og samsvarserklæring etter FEL § 12  
B) Kun muntlig bekreftelse til kunde  
C) Ingenting — nytt utstyr trenger ikke verifikasjon  
D) Kun internkontrollskjema i bedriften — ikke til eier

**Riktig svar:** A

**Forklaring:** «Ser bra ut» er ikke verifikasjon. FEL § 12 krever kontroll og prøving. NEK 400-6 angir hva som skal testes. Samsvarserklæring ≠ internkontroll.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/normkrav-praksis`

---

### Spørsmål N17

Hva er riktig skill mellom verifikasjon ved ferdigstillelse og periodisk elkontroll?

A) Ferdigstillelse: FEL § 12 og NEK 400-6 · Periodisk kontroll: NEK 405 (eiers ansvar over tid)  
B) Det er samme dokument og samme frekvens  
C) Elkontroll erstatter samsvarserklæring  
D) Verifikasjon er kun for industri — bolig er unntatt

**Riktig svar:** A

**Forklaring:** Verifikasjon ved ferdigstillelse/endring = installatørens plikt (§ 12). NEK 405 = løpende kontroll av eksisterende anlegg — annet tidspunkt og formål.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/normkrav-praksis`

---

### Spørsmål N18 *(scenario)*

Montøren bytter én stikkontakt på eksisterende kurs i stue — «liten jobb». Må anlegget kontrolleres og dokumenteres etter endring?

A) Ja — FEL § 12 krever kontroll ved endring; ingen generelt unntak for «små» jobber  
B) Nei — endring under én time er unntatt  
C) Nei — kun nye anlegg omfattes  
D) Kun hvis kunden betaler ekstra for måling

**Riktig svar:** A

**Forklaring:** Eksamensfelle: «små jobber unntatt». § 12 gjelder ved endring. Omfanget av kontroll følger NEK 400-6, men plikten finnes.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/normkrav-praksis`

---

## L4 — Tabelloppslag — strømtålighet Iz (intro)

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

### Spørsmål N19 *(scenario)*

En oppvaskmaskin på dedikert kurs trekker 2300 W ved 230 V. Kursen har B10. Hva er riktig vurdering av Ib og In?

A) Ib ≈ 10 A · In = 10 A — dimensjonering OK for vern mot last (Iz må fortsatt kontrolleres)  
B) Ib = 2300 A — B10 er for lite  
C) In = 230 V — automat er feil type  
D) Ib ≈ 10 A — B16 må alltid brukes på kjøkken

**Riktig svar:** A

**Forklaring:** Ib = 2300/230 = 10 A. In = 10 A (B10) ≥ Ib. Husk også Iz ≥ In — oppgaven tester Ib/In, ikke bare effektformel.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

### Spørsmål N20 *(scenario)*

Panelovn 5000 W, 230 V på kurs med 3G2,5 mm² i plastrør (Iz ≈ 21 A) og B20. Hva er hovedproblemet?

A) Ib ≈ 21,7 A > In (20 A) — vern er for lite for lasten; dessuten må Ib ≤ In oppfylles  
B) B20 er alltid riktig når Iz er 21 A  
C) 5000 W tilsvarer 5000 A  
D) Panelovn krever aldri egen kurs

**Riktig svar:** A

**Forklaring:** Ib = 5000/230 ≈ 21,7 A. In = 20 A < Ib — vernet er **underdimensjonert** for lasten. Løsning: høyere In (med Iz ≥ In) eller redusere last — ikke bare «det holder litt over».

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

### Spørsmål N21 *(scenario)*

Kjøkkenovn 6900 W, 230 V. Kabel 3G2,5 mm² i rør, Iz ≈ 21 A. Montøren setter B32 «for sikkerhets skyld». Hva er hovedfeilen?

A) Ib ≈ 30 A — B32 har In > Iz (21 A): kabelen beskyttes ikke forsvarlig (brudd på Iz ≥ In)  
B) B32 er alltid riktig på kjøkken  
C) Ovner krever aldri tabelloppslag  
D) Ib ≈ 3 A — B32 er for stort

**Riktig svar:** A

**Forklaring:** Ib = 6900/230 = 30 A. B32 → In = 32 A, men Iz = 21 A < 32 A. Vern utløser ikke før kabel overopphetes. Løsning: større kabel og/eller lavere In.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

### Spørsmål N22 *(scenario)*

Kurs med 3G2,5 mm² i rør (Iz ≈ 21 A) og B16 (In = 16 A). Montøren sjekker kun Iz ≥ In og konkluderer «OK». Lasten er **3800 W ved 230 V**. Hva er feil?

A) Ib ≈ 16,5 A > In (16 A) — vern er for lite selv om Iz ≥ In er oppfylt  
B) Iz må alltid være lik Ib  
C) 3800 W krever 400 V anlegg  
D) B16 kan aldri brukes med 2,5 mm²

**Riktig svar:** A

**Forklaring:** Iz ≥ In alene er ikke nok. Ib = 3800/230 ≈ 16,5 A > 16 A. Full sjekk: Iz ≥ In ≥ Ib.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

### Spørsmål N23 *(scenario)*

El-kjele 4600 W, 230 V skal kobles på kurs med 3G2,5 mm² i rør (Iz ≈ 21 A) og B16. Hva er riktig?

A) Ib ≈ 20 A > In (16 A) — vern for lite; krev høyere In og bekreft Iz, eller dedikert kurs med riktig dimensjonering  
B) B16 dekker alltid opptil 20 A last  
C) 4600 W = 4600 A  
D) Iz er irrelevant når vern er B- karakteristikk

**Riktig svar:** A

**Forklaring:** Ib = 4600/230 = 20 A. In = 16 A < Ib — vern for lite (belastning > vern). Løsning: B20/B25 med bekreftet Iz ≥ In, ikke bare «det holder kortvarig».

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

### Spørsmål N24 *(scenario)*

Varmtvannsbereder **7200 W, 230 V**. Kabel i plastrør ref. B. Veiledende tabell: 2,5 mm² ≈ 21 A · 4 mm² ≈ 28 A · 6 mm² ≈ 36 A. Hva er riktig dimensjonering?

A) 3G6 mm² og vern In ≥ 32 A (f.eks. B32) — Ib ≈ 31,3 A, Iz ≈ 36 A ≥ 32 A  
B) Behold 3G2,5 mm² og sett B32  
C) Behold 3G2,5 mm² og B16  
D) 3G4 mm² og B25 — tilstrekkelig for 7200 W

**Riktig svar:** A

**Forklaring:** Ib = 7200/230 ≈ 31,3 A. 2,5 mm² (21 A) og 4 mm² (28 A) holder ikke for In ≥ Ib. 6 mm² (36 A) + B32 oppfyller Iz ≥ In ≥ Ib.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

### Spørsmål N25

Hva beskriver symbolet Iz i kabeldimensjonering?

A) Maksimal strøm kabelen tåler etter tabell og forlegning  
B) Belastningens strøm  
C) Vernets nominelle strøm  
D) Kortslutningsstrøm i transformator

**Riktig svar:** A

**Forklaring:** **Ib** = last · **In** = vern · **Iz** = kabel etter tabell. Iz avhenger av tverrsnitt, materiale, isolasjon og forlegning.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

### Spørsmål N26 *(scenario)*

Montøren har B25 på 3G4 mm² i rør (Iz ≈ 28 A). Last Ib = 22 A. Er dimensjoneringen OK for strømføring?

A) Ja — Ib 22 A ≤ In 25 A og Iz 28 A ≥ In 25 A (Iz ≥ In ≥ Ib oppfylt)  
B) Nei — B25 krever alltid 6 mm²  
C) Nei — Ib må alltid være lik In  
D) Ja — In spiller ingen rolle når Iz er stor nok

**Riktig svar:** A

**Forklaring:** Ib 22 ≤ In 25 ≤ Iz 28. Alle ledd OK. Eksamensfelle: tro at «større vern = tryggere» uten å sjekke alle tre.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/tabelloppslag-iz`

---

## L5 — Forlegning og derating (intro)

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

### Spørsmål N27

Blant referansemetodene **A, B og C** for typisk boligforlegning — hvilken gir normalt **lavest** Iz for samme kabeltverrsnitt?

A) Metode A — innebygd i isolert vegg / over isolasjon  
B) Metode B — i rør i vegg  
C) Metode C — klamret i fri luft  
D) A, B og C gir alltid identisk Iz

**Riktig svar:** A

**Forklaring:** Dårligst varmeavledning → lavest Iz (A). C gir typisk høyest blant A/B/C. Metode D (jord) har egen tabell — utenfor A/B/C-sammenligningen her.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

### Spørsmål N28

Hva er effektiv Iz når grunn-Iz fra tabell skal derates?

A) Effektiv Iz = tabell-Iz × alle relevante faktorer (gruppering, temperatur osv.)  
B) Effektiv Iz = tabell-Iz + gruppering  
C) Derating gjelder bare høyspenning  
D) Effektiv Iz = In × Ib

**Riktig svar:** A

**Forklaring:** Prosess: sted → referansemetode → tabell-Iz → multipliser faktorer → bruk i Iz ≥ In ≥ Ib.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

### Spørsmål N29 *(scenario)*

Fire 3G2,5 mm²-kurser ligger i samme stålrør. Tabell-Iz for én kabel alene ≈ 21 A. Grupperingsfaktor ≈ 0,65. Effektiv Iz ≈ 13,7 A. Hva er konsekvensen for B16 på alle kurser?

A) B16 (In = 16 A) > effektiv Iz — vern er for stort; kabel beskyttes ikke forsvarlig i gruppen  
B) B16 er alltid OK fordi hver kurs er 2,5 mm²  
C) Gruppering gjelder bare industri  
D) Effektiv Iz blir høyere med flere kabler

**Riktig svar:** A

**Forklaring:** 21 × 0,65 ≈ 13,7 A. 13,7 < 16 A → B16 for stort for kabel i denne føringen. Løsning: færre kabler per rør, større tverrsnitt eller lavere In.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

### Spørsmål N30 *(scenario)*

Kabel 3G2,5 mm² er lagt i isolert tak (referansemetode A). Montøren bruker Iz ≈ 21 A fra ref. B (rør i vegg). Hva er feil?

A) Feil referansemetode — innebygd i isolasjon gir lavere Iz enn ref. B; dimensjonering kan være for optimistisk  
B) Tak er alltid ref. C  
C) 2,5 mm² har samme Iz uansett  
D) Metode A gir høyere Iz enn B

**Riktig svar:** A

**Forklaring:** Eksamensfelle: «rør = alltid B». Rør **i isolert** konstruksjon kan være A. Feil metode → feil Iz → feil vern.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

### Spørsmål N31

Hvilke **to** faktorer reduserer typisk Iz i praksis?

A) Gruppering av kabler i samme føring og høy omgivelsestemperatur  
B) Lav last og kort kurslengde  
C) Grønn/gul PE-farge og 230 V nett  
D) B-karakteristikk og jordet system

**Riktig svar:** A

**Forklaring:** Derating: temperatur (loft, teknisk rom, sol), gruppering, harmoniske (industri). Spenningssystem og verntype endrer ikke tabell-Iz direkte.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

### Spørsmål N32

Kabel klamret direkte på betongvegg i teknisk rom (referansemetode C). Samme tverrsnitt som kabel i plastrør i vegg (ref. B). Hva er riktig om Iz?

A) Ref. C gir normalt høyere Iz enn ref. B for samme tverrsnitt  
B) Ref. C og B gir alltid identisk Iz  
C) Ref. C gir lavere Iz fordi veggen er tykk  
D) Referansemetode påvirker ikke Iz

**Riktig svar:** A

**Forklaring:** Bedre varmeavledning i fri luft/klamret (C) vs i rør (B). Samme kabel ≠ samme Iz overalt.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

### Spørsmål N33 *(scenario)*

I næringsbygg mater montøren tre nye 3G2,5 mm²-kurser i eksisterende rør som allerede har to belastede kurser — totalt fem i samme føring. Hva må han vurdere?

A) Grupperingsfaktor fra Tillegg 52B/52C — effektiv Iz reduseres; sjekk Iz ≥ In for alle kurser i gruppen  
B) Ingenting — 2,5 mm² tåler 16 A uansett antall kabler  
C) Kun spenningfall — gruppering er valgfritt  
D) Bare hovedsikringen trenger dimensjonering

**Riktig svar:** A

**Forklaring:** «Mater én rør til» uten reduksjon = klassisk brannrisiko. Fem kabler → sterkere derating enn én kabel alene.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

### Spørsmål N34 *(scenario)*

Utendørs kabel i lukket plastboks på sørvegg med direkte sol. Montøren velger Iz fra tabell for 25 °C omgivelse innendørs. Hva er risikoen?

A) Sol og lukket kapsling gir høyere temperatur → lavere effektiv Iz enn tabellverdi — dimensjonering for lav  
B) Utendørs gir alltid bedre kjøling  
C) Sol påvirker kun IP — ikke Iz  
D) Kun UV-bestandighet er relevant

**Riktig svar:** A

**Forklaring:** Utendørs ≠ alltid bedre kjøling. Temperaturderating og ytre påvirkning (kap. 512/522) må med i vurderingen.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/forlegning-faktorer`

---

## L6 — NEK 400 på teoriprøven — typiske oppgavetyper

**Leksjon-ID:** `nek-400-normer/nek-eksamen`

### Spørsmål N35

Hvilken påstand om NEK 400 er **feil**?

A) NEK 400 er norsk lov på lik linje med straffeloven  
B) NEK 400 er norm som viser hvordan FEL oppfylles  
C) Avvik fra NEK krever dokumentert tilsvarende sikkerhet  
D) NEK 400 brukes ved prosjektering, utførelse og verifikasjon

**Riktig svar:** A

**Forklaring:** NEK er **norm/metode** — ikke lov. FEL er forskrift. Eksamensfelle #1 i modulen: «NEK = lov».

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/nek-eksamen`

---

### Spørsmål N36 *(scenario)*

Montøren byttet B10 til B20 på stikkontaktkurs med 3G2,5 mm² i plastrør fordi vaskemaskinen «slår ut sikringen». Ib ved normal drift kan være 12–14 A. Iz ≈ 21 A. Hva er **hovedproblemet**?

A) Årsak til utløsning er ikke funnet — høyere In maskerer feil/overlast; løs feil, ikke skru opp vern blindt  
B) 2,5 mm² tåler aldri 20 A under noen omstendighet  
C) B20 er alltid riktig på vaskemaskin  
D) FEL krever B10 på alle stikkontakter

**Riktig svar:** A

**Forklaring:** Iz ≥ In kan være oppfylt (21 ≥ 20), men hovedfeilen er prosess: In hevet uten årsakssøk. Brudd på god vernpraksis og FEL § 23-intensjon.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-eksamen`

---

### Spørsmål N37 *(scenario)*

Anlegg er ferdig montert. Montøren overleverer muntlig «alt fungerer» uten målerapport eller samsvarserklæring. Hva er korrekt?

A) Brudd på FEL § 12 — kontroll, dokumentasjon og erklæring kreves før bruk  
B) OK i bolig under 50 m²  
C) Internkontrollskjema i bedriften erstatter overlevering til eier  
D) Verifikasjon er NEK 400-6 alene — FEL har ingen krav

**Riktig svar:** A

**Forklaring:** Type 5-oppgave: verifikasjon + dokumentasjon. § 12 er juridisk plikt. NEK 400-6 sier hva som testes — FEL sier at det skal gjøres.

**Kompetansemål:** K01

**Leksjon-ID:** `nek-400-normer/nek-eksamen`

---

### Spørsmål N38

Hvor finner du krav til IP-grad og ytre påvirkninger for utstyr og ledningssystemer i NEK 400:2022?

A) NEK 400-5 kap. 512 / 522  
B) Kun i NEK 400 kap. 43  
C) NEK 400-7-722  
D) FEL § 27

**Riktig svar:** A

**Forklaring:** IP og ytre påvirkning → del 5 (512 utstyr, 522 ledningssystemer). Ikke kap. 52 alene. 722 = elbillading.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-eksamen`

---

### Spørsmål N39 *(scenario)*

Bereder **5500 W, 230 V**. Kabel **3G2,5 mm²** i plastrør (Iz ≈ 21 A). Montøren setter **B25**. Hva er hovedavviket?

A) In = 25 A > Iz ≈ 21 A — kabel beskyttes ikke forsvarlig  
B) Ib ≈ 24 A — B25 er for lite vern  
C) 5500 W krever alltid 6 mm² uten unntak  
D) B25 kan aldri brukes på bereder

**Riktig svar:** A

**Forklaring:** Ib ≈ 23,9 A ≤ In 25 A, men Iz 21 A < In 25 A. Iz ≥ In brutt — oppgrader kabel (f.eks. 4 mm²) eller lavere In med bekreftet Iz.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-eksamen`

---

### Spørsmål N40 *(scenario)*

Montøren dimensjonerer lang kurs til garasje (45 m) med riktig Ib og Iz, men glemmer spenningfall. Hvilket regelverk inneholder krav om spenningsfall i forbrukerens anlegg?

A) FEL § 27 — supplert av NEK 400 kap. 52 / beregning  
B) FEL § 9  
C) Internkontrollforskriften alene  
D) Ingen krav — spenningfall er valgfritt i bolig

**Riktig svar:** A

**Forklaring:** Topp 10-felle #10: spenningfall glemt. Strømføring (Iz) og spenningfall er **to** sjekker. FEL § 27 + NEK-beregning.

**Kompetansemål:** K02

**Leksjon-ID:** `nek-400-normer/nek-eksamen`

---

## Moduloppsummering

| Metrikk | Verdi |
|---------|-------|
| Totalt spørsmål | 40 |
| Situasjonsbaserte | 20 (50 %) |
| Kompetansemål K01 | 14 |
| Kompetansemål K02 | 26 |
| Re-audit v1.0.1 | 40 PASS · 0 REVIEW · 0 REJECT |

**Neste steg (ikke i dette dokumentet):** Review · seed-import · kobling til mikroleksjon-forklaringer med §8 eksamensstrategi.

---

## Referanser

- [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1
- [THEORY_NEK400_CORRECTIONS.md](./THEORY_NEK400_CORRECTIONS.md)
- [QUIZ_REVIEW_NEK400_v2.md](./QUIZ_REVIEW_NEK400_v2.md)
- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md)
