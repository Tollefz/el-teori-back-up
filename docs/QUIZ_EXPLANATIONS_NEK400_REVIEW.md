# El-Teori — Review: Quiz-forklaringer NEK 400 v1

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — NEK 400 Micro Lesson Review  
**Kilde:** [QUIZ_EXPLANATIONS_NEK400_V1.md](./QUIZ_EXPLANATIONS_NEK400_V1.md)  
**Quiz:** [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.1  
**Teori:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1  
**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)

**Scope:** Pedagogisk review av 40 mikroleksjoner. Ingen omskriving, SQL eller databaseendringer.

---

## Oppsummering

| Metrikk | Verdi |
|---------|:-----:|
| **Totalt vurdert** | 40 |
| **PASS** | 33 |
| **REVIEW** | 7 |
| **REJECT** | 0 |
| **Samlet score** | **8,9 / 10** |
| **Gjennomsnitt ord per spørsmål** | ~456 (generator) |
| **9-seksjons struktur** | 40 / 40 |

**Status: PRODUKSJONSKLAR MED FORBEHOLD** — alle mikroleksjoner er faglig brukbare og lærer kandidaten noe ved feil svar. Syv spørsmål bør poleres før import, pluss én systemisk §8-forbedring.

---

## Vurderingskriterier (1–10 per spørsmål)

Hvert spørsmål er vurdert på seks dimensjoner (veid likt i helhetsscore):

| # | Dimensjon | Hva som veies |
|---|-----------|---------------|
| 1 | Pedagogisk kvalitet | Struktur, flyt, presisjon, dybde utover fasit |
| 2 | Læringsverdi ved feil | Kandidaten forstår *hvorfor* og kan overføre til neste oppgave |
| 3 | Realistiske eksempler | Navngitte situasjoner fra montørhverdag — ikke «i en krets» |
| 4 | Eksamensfeller | ⚠️ markering, konkret forveksling, koblet til distraktorer |
| 5 | §8 Teoriprøve-verdi | Handlingsbar strategi — ikke bare gjentakelse av §2 |
| 6 | Balanse teknisk/generell | Riktig fagdybde for ELE3030 — verken tynn eller overtekstet |

**Klassifisering:**

| Status | Kriterium |
|--------|-----------|
| **PASS** | Score ≥ 9, eller score 8 uten strukturell svakhet |
| **REVIEW** | Score 8 med konkret forbedringsbehov, eller score 7 |
| **REJECT** | Score ≤ 6, faglig feil, manglende seksjoner, eller minimal læringsverdi |

---

## Resultat per kriterium (modul)

| Kriterium | PASS | REVIEW | Kommentar |
|-----------|:----:|:------:|-----------|
| 1. Pedagogisk kvalitet | 38 | 2 | L4/L5-clustre føles templatbasert |
| 2. Læringsverdi ved feil | 40 | 0 | Sterk på dimensjoneringskjede og FEL/NEK-skille |
| 3. Realistiske eksempler | 39 | 1 | N18 «service rapport» er uformelt |
| 4. Eksamensfeller | 40 | 0 | Treffer ELE3030-distraktorer presist |
| 5. §8 Teoriprøve-verdi | 33 | 7 | 21 forekomster av «Velg A» — svak ved stokking |
| 6. Balanse teknisk/generell | 38 | 2 | N02 introduserer Iz-kjede tidlig i L1 |

---

## Systemiske funn

### Styrker

- **Full 9-seksjons struktur** på alle 40 — i tråd med Phase 1 V3/V4 og [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md).
- **Faglig korrekthet** i tråd med quiz v1.0.1 og [QUIZ_REVIEW_NEK400_v2.md](./QUIZ_REVIEW_NEK400_v2.md) (701/722, §9/§12, Iz ≥ In ≥ Ib, N22/N24/N39).
- **Dimensjoneringskjeden** (N19–N26, N39) er modulens pedagogiske høydepunkt — kandidaten lærer *hvilket ledd* som feiler.
- **Scenario-oppgaver** (20 stk.) har bedre læringsverdi enn rene navigasjonsspørsmål.
- **§9 kobling** til `nek-400-normer/{slug}` og THEORY § L1–L6 er konsekvent.

### Svakheter (systemisk)

| ID | Problem | Omfang | Alvor |
|----|---------|--------|:-----:|
| **S1** | §8 avslutter ofte med «Velg A» / «→ A» i stedet for alternativtekst | 21 av 40 | P1 |
| **S2** | L4 (N19–N26) og L5 (N27–N34) har repeterende setningsmønster og «Steg 1–4»-mal | ~14 spørsmål | P2 |
| **S3** | L1 gjentar FEL § 10 / avvik-tema (N03, N05, N06) | 3 spørsmål | P2 |
| **S4** | Huskeregler følger sjelden stilguidens «Hvis du …, så …»-format | ~35 spørsmål | P3 |

**Merk S1:** I [QUIZ_EXPLANATIONS_NEK400_V1.md](./QUIZ_EXPLANATIONS_NEK400_V1.md) er riktig svar **alltid A** i utkastet. §8 som peker på bokstav **A** gir dårlig verdi når appen stokker alternativer — bruk **alternativtekst** som primærnøkkel (som dokumentet selv sier i header).

---

## REVIEW — 7 spørsmål

| ID | Score | Leksjon | Hovedproblem | Anbefalt forbedring |
|----|:-----:|---------|--------------|---------------------|
| **N05** | 8 | L1 | Overlapper N03/N06 (§ 10, vanlig praksis vs. NEK) | Kort ned §3/§2; fokuser på *byggherre/forhandling* og skill fra N03 (paragraftekst) og N06 (avvik dokumentasjon) |
| **N06** | 8 | L1 | Nesten samme læringspunkt som N03 | Utvid §4 med *skriftlig avviksmappe*; §8: skill «§ 10 avvik» fra «§ 12 kontroll» eksplisitt |
| **N23** | 8 | L4 | Nær kopi av N20 (Ib > In) — lav marginal læring | Legg inn eksplisitt sammenligning med N20/N22 i §5; kort §3; fremhev «20 A på B16» som grensetilfelle |
| **N28** | 8 | L5 | Konseptseksjon generell; svakere enn scenarioene N29/N30 | §3: ett numerisk mini-eksempel (21 × 0,65); §8 uten «Velg A» — bruk «multipliser tabell-Iz» |
| **N31** | 8 | L5 | Listeoppgave uten scenario — tynnere enn N29/N34 | §4: konkret teknisk rom + sol (koble til N34); utdyp hvorfor B-karakteristikk *ikke* endrer Iz |
| **N32** | 8 | L5 | Overlapper N27 (A/B/C-sammenligning) | §5: eksplisitt «ikke forveksle med N27 (lavest Iz)»; §8 fokus på C *vs.* B, ikke A |
| **N33** | 8 | L5 | Overlapper N29 (gruppering i rør) | Skill *5 kabler* vs. N29 *4 kabler*; §4: nevn brannrisiko tydeligere; unngå duplikat §2-tekst |

---

## REJECT — 0 spørsmål

Ingen mikroleksjoner avvises. Alle oppfyller minimumskrav (150+ ord, 9 seksjoner, faglig korrekt fasit, læring ved feil svar).

---

## PASS — 33 spørsmål

| ID | Score | Leksjon | Kort begrunnelse |
|----|:-----:|---------|------------------|
| N01 | 9 | L1 | Sterk hierarki-forklaring; god skillelinje FEL/NEK/IK/CE |
| N02 | 9 | L1 | Realistisk «alltid 2,5 mm²»-scenario; introduserer Iz-kjede tidlig men relevant |
| N03 | 9 | L1 | Presis § 10; avviksregel tydelig |
| N04 | 9 | L1 | God distinksjon internkontroll vs. samsvarserklæring |
| N07 | 10 | L2 | Kritisk 701/722; eksamensfelle treffsikkert |
| N08 | 9 | L2 | Kapittelnavigasjon 52/52B vs. 43 — klassiker |
| N09 | 9 | L2 | PE/jording kap. 54 — klart skille fra 52/41 |
| N10 | 10 | L2 | Terrasse-scenario: Iz + IP + RCD — modulens beste integrasjonsoppgave |
| N11 | 9 | L2 | 400-6 verifikasjon; god kobling FEL § 12 |
| N12 | 9 | L2 | Par til N07; carport/lading realistisk |
| N13 | 10 | L3 | § 12 vs. § 9 — presis og viktig |
| N14 | 9 | L3 | Ansvarsparagraffen forklart godt |
| N15 | 9 | L3 | skal/bør/kan — eksamensrelevant |
| N16 | 10 | L3 | «RCD testknapp = ferdig» — sterk scenario-forklaring |
| N17 | 9 | L3 | Ferdigstillelse vs. NEK 405 — viktig livsløps-skille |
| N18 | 9 | L3 | «Liten jobb»-felle; praktisk solid (minor: «service rapport») |
| N19 | 9 | L4 | Ib/In-regning; nevner Iz-separat — korrekt |
| N20 | 9 | L4 | Ib > In; halv sjekk avslørt |
| N21 | 9 | L4 | In > Iz; «større vern = tryggere» avkreftet |
| N22 | 10 | L4 | Referanseeksempel: Iz ≥ In OK, men Ib > In — modulens viktigste felle |
| N24 | 9 | L4 | 7200 W → 6 mm² + B32; full kjede dokumentert |
| N25 | 9 | L4 | Ib/In/Iz-definisjon — grunnleggende og tydelig |
| N26 | 9 | L4 | «Alt OK»-scenario — god variasjon i L4 |
| N27 | 9 | L5 | A/B/C; lavest Iz — korrekt etter quiz-fix |
| N29 | 9 | L5 | Gruppering 0,65; In > effektiv Iz forklart |
| N30 | 9 | L5 | Feil ref. metode i isolert tak — realistisk |
| N34 | 9 | L5 | Sol + lukket boks; temperaturderating — god kobling 512/522 |
| N35 | 10 | L6 | «Feil påstand»-type; NEK ≠ lov — eksamensfelle #1 |
| N36 | 9 | L6 | Prosess/årsakssøk før vernbytte — profesjonsrelevant |
| N37 | 9 | L6 | Overlevering uten dokumentasjon — tydelig § 12 |
| N38 | 9 | L6 | IP 512/522 navigasjon — korrekt 2022-struktur |
| N39 | 10 | L6 | Bereder 5500 W; skiller In>Iz fra distraktor B (In<Ib) — utmerket |
| N40 | 9 | L6 | Spenningfall § 27; to sjekker (Iz + ΔU) — god modulavslutning |

---

## Full audit-tabell (alle 40)

| ID | Leksjon | Score | Status | Svak dimensjon |
|----|---------|:-----:|:------:|----------------|
| N01 | L1 | 9 | PASS | — |
| N02 | L1 | 9 | PASS | — |
| N03 | L1 | 9 | PASS | — |
| N04 | L1 | 9 | PASS | — |
| N05 | L1 | 8 | REVIEW | Overlap L1 (§ 10) |
| N06 | L1 | 8 | REVIEW | Overlap L1 (§ 10) |
| N07 | L2 | 10 | PASS | — |
| N08 | L2 | 9 | PASS | — |
| N09 | L2 | 9 | PASS | — |
| N10 | L2 | 10 | PASS | — |
| N11 | L2 | 9 | PASS | — |
| N12 | L2 | 9 | PASS | — |
| N13 | L3 | 10 | PASS | — |
| N14 | L3 | 9 | PASS | — |
| N15 | L3 | 9 | PASS | — |
| N16 | L3 | 10 | PASS | — |
| N17 | L3 | 9 | PASS | — |
| N18 | L3 | 9 | PASS | — |
| N19 | L4 | 9 | PASS | — |
| N20 | L4 | 9 | PASS | — |
| N21 | L4 | 9 | PASS | — |
| N22 | L4 | 10 | PASS | — |
| N23 | L4 | 8 | REVIEW | Template L4 |
| N24 | L4 | 9 | PASS | — |
| N25 | L4 | 9 | PASS | — |
| N26 | L4 | 9 | PASS | — |
| N27 | L5 | 9 | PASS | — |
| N28 | L5 | 8 | REVIEW | Generell §3 |
| N29 | L5 | 9 | PASS | — |
| N30 | L5 | 9 | PASS | — |
| N31 | L5 | 8 | REVIEW | Tynn §4 |
| N32 | L5 | 8 | REVIEW | Overlap N27 |
| N33 | L5 | 8 | REVIEW | Overlap N29 |
| N34 | L5 | 9 | PASS | — |
| N35 | L6 | 10 | PASS | — |
| N36 | L6 | 9 | PASS | — |
| N37 | L6 | 9 | PASS | — |
| N38 | L6 | 9 | PASS | — |
| N39 | L6 | 10 | PASS | — |
| N40 | L6 | 9 | PASS | — |

**Score-fordeling:** 10 → 6 · 9 → 27 · 8 → 7 · ≤7 → 0

---

## Anbefalte forbedringer (prioritert)

### P0 — Før app-import

1. **§8 uten bokstav-A (S1)**  
   Erstatt «Velg A» / «→ A» med alternativtekst eller innholdskriterium i alle 40 §8-seksjoner.  
   Eksempel: *«Velg alternativet som nevner tabell-Iz × grupperingsfaktor»* — ikke *«Velg A»*.

### P1 — REVIEW-spørsmål (7 stk.)

2. **N05, N06** — Reduser overlapp i L1; gjør hver mikroleksjon unikt fokusert (forhandling vs. dokumentert avvik).  
3. **N23** — Differensier fra N20/N22 i §5 og §8; unngå at kandidaten føler «samme oppgave igjen».  
4. **N28, N31** — Styrk §3/§4 med ett tall-eksempel og tydeligere skille fra scenario-spørsmålene.  
5. **N32, N33** — Kryssreferer N27/N29 i §5; unngå duplikat læring uten ny vinkel.

### P2 — Modulpolish (valgfritt)

6. **Huskeregler (S4)** — Omskriv utvalgte til «Hvis du …, så …»-format (stilguide).  
7. **L4/L5-mal (S2)** — Varier §8 «Steg 1–4»-struktur; noen oppgaver kan bruke «Først / Deretter / Til slutt».  
8. **N18 §4** — Bytt «service rapport» med «service-/endringsdokumentasjon til eier» (mer FEL-presist).

### P3 — Referanseeksempler (behold som mal)

Disse mikroleksjonene er modulens referansenivå ved omskriving:

- **N10** — Iz + miljøkrav (terrasse)  
- **N16** — Verifikasjon vs. «ser bra ut»  
- **N22** — Halv dimensjoneringssjekk (Iz ≥ In, Ib glemt)  
- **N35** — «Hvilken påstand er feil»  
- **N39** — To typer dimensjoneringsfeil (In>Iz vs. In<Ib)

---

## Faglig verifikasjon (stikkprøve)

| ID | Fasit-sjekk i forklaring | OK |
|----|--------------------------|:--:|
| N07 | 7-701 våtrom · 722 elbillading | ✓ |
| N13/14 | § 12 kontroll · § 9 ansvar | ✓ |
| N22 | Ib 16,5 A > In 16 A | ✓ |
| N24 | 7200 W → 6 mm² + B32 | ✓ |
| N27 | Metode A lavest Iz (A/B/C) | ✓ |
| N39 | In 25 > Iz 21 · Ib ≤ In | ✓ |
| N40 | Spenningsfall FEL § 27 + NEK kap. 52 | ✓ |

Ingen faglige feil funnet i forklaringstekst som ville utløse REJECT.

---

## Konklusjon

**QUIZ_EXPLANATIONS_NEK400_V1.md** holder høy standard for Phase 2: komplett struktur, god faglighet, og reell læringsverdi — særlig på dimensjoneringskjeden og FEL/NEK-navigasjon. Modulen er **klar for bruk etter P0-fix (§8 uten bokstav)** og valgfri polish av 7 REVIEW-spørsmål.

**Anbefalt neste steg:** Omskriving v1.0.1 (kun REVIEW + S1) → `QUIZ_EXPLANATIONS_NEK400_V1.0.1.md` — ikke i denne review-runden.

---

## Referanser

- [QUIZ_EXPLANATIONS_NEK400_V1.md](./QUIZ_EXPLANATIONS_NEK400_V1.md)
- [QUIZ_REVIEW_NEK400_v2.md](./QUIZ_REVIEW_NEK400_v2.md)
- [QUIZ_EXPLANATIONS_PHASE1_V4.md](./QUIZ_EXPLANATIONS_PHASE1_V4.md) (formatreferanse)
- [PEDAGOGICAL_AUDIT.md](./PEDAGOGICAL_AUDIT.md) (scoring-metode Phase 1)
