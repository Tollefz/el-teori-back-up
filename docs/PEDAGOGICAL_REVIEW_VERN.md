# El-Teori — Pedagogisk review Vern mikroleksjoner (Phase 2)

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Kilde:** [QUIZ_EXPLANATIONS_VERN_V1.md](./QUIZ_EXPLANATIONS_VERN_V1.md) v1.0.0  
**Quiz:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md) v1.0.1  
**Teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1

**Scope:** Pedagogisk audit av 40 mikroleksjoner (9 seksjoner). Ingen SQL-endringer.

**Audit-script:** `scripts/audit_pedagogical_vern.mjs`

---

## Oppsummering

| Metrikk | Verdi |
|---------|-------|
| Spørsmål reviewet | **40** |
| **PASS** | **23** |
| **REVIEW** | **17** |
| **REJECT** | **0** |
| Gjennomsnitt pedagogisk score | **8,7 / 10** |
| Gjennomsnitt ordtelling (§2–4 + §6) | **~217 ord** |
| Spørsmål under 200 ord (kjerne) | **0** |

### Samlet anbefaling

**Status: REVIEW — IKKE IMPORTKLAR**

Mikroleksjonspakken oppfyller format og faglig grunnlinje, men **17 av 40** har repeterende, generisk distraktor-tekst i §6 som underminerer pedagogisk kvalitet. Mål **40 PASS** er **ikke nådd**.

---

## Klassifiseringskriterier

| Status | Betydning |
|--------|-----------|
| **PASS** | Alle 9 seksjoner tilstede, ≥200 ord kjerne, unike distraktor-forklaringer, montør-eksempel, eksamensrelevant |
| **REVIEW** | Strukturelt OK, men én eller flere seksjoner trenger omskriving før seed |
| **REJECT** | Mangler seksjoner, under ordgrense, eller faglig feil som ville villedet lærlinger |

---

## Formatverifikasjon (9 seksjoner)

| # | Seksjon | 40/40 |
|---|---------|:-----:|
| 1 | Riktig svar (alternativtekst) | ✅ |
| 2 | Hvorfor riktig svar er riktig | ✅ |
| 3 | Hva konseptet betyr | ✅ |
| 4 | Praktisk eksempel | ✅ |
| 5 | ⚠️ Typisk eksamensfelle | ✅ |
| 6 | Hvorfor de andre svarene er feil | ✅ (struktur) / ⚠️ (kvalitet, se funn) |
| 7 | Huskeregel | ✅ |
| 8 | Hvordan tenke på teoriprøven | ✅ |
| 9 | Kobling til teori-leksjon | ✅ |

---

## Kvalitetskriterier (8 vurderingspunkter)

| # | Kriterium | Resultat | Kommentar |
|---|-----------|:--------:|-----------|
| 1 | Pedagogisk kvalitet | 23 / 40 | L1–L4 og deler av L5 er sterke; L5/L6 har copy-paste-mønster |
| 2 | Forklaringsdybde | 40 / 40 | Alle ≥200 ord i kjerne-seksjoner (§2–4 + §6) |
| 3 | Praktiske elektriker-eksempler | 40 / 40 | Alle har montør-kontekst i §4 |
| 4 | Eksamensrelevans | 40 / 40 | §5 og §8 dekker ELE3030 / K05 konsekvent |
| 5 | Feilalternativer forklart godt | 23 / 40 | **17 spørsmål** har identisk generisk avslutning i §6 |
| 6 | Huskeregler hjelper | 38 / 40 | V38/V40 kunne vært mer handlingsorienterte |
| 7 | Språk forståelig for lærlinger | 36 / 40 | Noe meta-språk («L3 vs L4», «Phase 1-intro») i §3 |
| 8 | Repetisjon unngått | 17 / 40 | **51 identiske setninger** i §6; boilerplate i §3–§4 |

---

## Hovedfunn

### F1 — P1: Generisk distraktor-avslutning (§6) — 17 spørsmål

**Alvorlighet:** P1 (blokkerer PASS)

Alle tre feilalternativer i §6 avsluttes med identisk setning:

> «Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.»

**Forekomster:** 51 (3 per spørsmål × 17 spørsmål)

**Berørte spørsmål:** **V20, V25, V26, V27, V28, V29, V30, V31, V32, V33, V34, V35, V36, V37, V38, V39, V40**

**Hvorfor REVIEW:** Kriterium 5 og 8 krever at hvert distraktor forklares *spesifikt* — hvorfor nettopp det alternativet frister. Den generiske avslutningen tilfører ingen pedagogisk verdi og signaliserer copy-paste snarere enn gjennomarbeidet undervisning. Lærlingen lærer ikke *hvilket* feilgrep hvert alternativ representerer.

**Påkrevd fix:** Fjern generisk avslutning. Erstatt med spesifikk «felle»-forklaring per alternativ, som i V01–V19 (f.eks. ««Mer robust» forveksles med tryggere generelt»).

---

### F2 — P2: Boilerplate i §3 og §4 — ~28 spørsmål

**Alvorlighet:** P2 (kvalitetsheving, ikke enkeltstående REVIEW-grunn)

To setninger gjentas nesten ordrett i mange mikroleksjoner fra V13 og utover:

**§3 (concept):**
> «På ELE3030 (K05) skal kandidaten begrunne vernvalg med NEK 400 kap. 43 og FEL § 23 — ikke bare gjette merking eller størrelse.»

**§4 (practical):**
> «Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll og teori — feil vern gir tripping, kabelskade eller unødvendig total utkobling.»

**Forekomster:** ~28 spørsmål (V13–V40, unntatt enkelte)

**Anbefaling:** Behold én gang per leksjon (f.eks. V13/V25/V31), ellers skriv spørsmålsspesifikke avslutninger. Ikke REVIEW alene, men bør fikses sammen med F1.

---

### F3 — P2: Inverterte spørsmålstyper (§6 overskrift) — V38, V40

**Alvorlighet:** P2

V38 (*«Hvilken påstand er en typisk eksamensdistraktor?»*) og V40 (*«Hvilken påstand er feil?»*) har **korrekte faglige påstander** som distraktorer. §6 er overskriftet «Hvorfor de andre svarene er feil», men teksten sier «Korrekt — ikke den feil påstanden».

**Anbefaling:** Omskriv §6 til «Hvorfor du ikke velger de andre» / «Hvorfor disse ikke er svaret på oppgaven» — eller tilpass generator for meta-spørsmål. Inkluderes i fix av V38/V40.

---

## Faglig korrekthet vs. teori v1.0.1

Spot-sjekk mot [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1 og [THEORY_VERN_CORRECTIONS.md](./THEORY_VERN_CORRECTIONS.md):

| Spørsmål | Tema | Status |
|----------|------|:------:|
| V06 | C10 ved 4×In, Iz ≥ In ≥ Ib | ✅ |
| V11 | Ib/In/Iz-koordinering | ✅ |
| V12 | Kun In > Iz (ingen Zs) | ✅ |
| V20 | L3 vs L4 selektivitet | ✅ |
| V22 | 300 mA type S + tidsselektivitet | ✅ |
| V25 | Oppstrøms feil → hoved-RCD | ✅ |
| V26 | 300 mA alene på utendørs stikk | ✅ |
| V31 | Bussfeil før B20 → B63 | ✅ |
| V32 | Icn vs Ik (hovedvern) | ✅ |
| V40 | 300 mA erstatter ikke 30 mA våtrom | ✅ |

**Faglige feil funnet:** 0

---

## Per spørsmål — klassifisering

| ID | Status | Score | Leksjon | Hovednote |
|:--:|:------:|:-----:|---------|-----------|
| V01 | PASS | 9,5 | L1 | Sterk scenario, unike distraktorer |
| V02 | PASS | 9,5 | L1 | God innrush/C-D-forklaring |
| V03 | PASS | 9,5 | L1 | Im vs If/Ib/Iz tydelig |
| V04 | PASS | 9,5 | L1 | D10 risiko godt forklart |
| V05 | PASS | 9,0 | L1 | Termisk vs magnetisk |
| V06 | PASS | 9,5 | L1 | C10-scenario korrekt |
| V07 | PASS | 9,5 | L2 | Bereder Ib/In/Iz |
| V08 | PASS | 9,5 | L2 | B25 / In > Iz |
| V09 | PASS | 9,5 | L2 | B10 / In < Ib |
| V10 | PASS | 9,5 | L2 | Kontrollkjede OK |
| V11 | PASS | 9,5 | L2 | Scenario Ib/In/Iz |
| V12 | PASS | 9,5 | L2 | In > Iz presisert |
| V13 | PASS | 9,0 | L3 | Selektivitet grunn |
| V14 | PASS | 9,0 | L3 | B63/B16 cascade |
| V15 | PASS | 9,0 | L3 | Energiselektivitet |
| V16 | PASS | 9,0 | L3 | Im/In strømselektivitet |
| V17 | PASS | 9,0 | L3 | Hele tavle ut |
| V18 | PASS | 9,0 | L3 | Gruppe tar lokal feil |
| V19 | PASS | 9,0 | L3 | Tidsselektivitet definisjon |
| V20 | **REVIEW** | 7,5 | L3 | F1: generisk §6 ×3 |
| V21 | PASS | 9,0 | L4 | 30/300 mA formål |
| V22 | PASS | 9,0 | L4 | Type S + tidsselektivitet |
| V23 | PASS | 9,0 | L4 | Bad jordfeil → 30 mA |
| V24 | PASS | 9,0 | L4 | 150 mA / selektivitet |
| V25 | **REVIEW** | 7,5 | L4 | F1: generisk §6 ×3 |
| V26 | **REVIEW** | 7,5 | L4 | F1: generisk §6 ×3 |
| V27 | **REVIEW** | 7,5 | L4 | F1: generisk §6 ×3 |
| V28 | **REVIEW** | 7,5 | L5 | F1: generisk §6 ×3 |
| V29 | **REVIEW** | 7,5 | L5 | F1: generisk §6 ×3 |
| V30 | **REVIEW** | 7,5 | L5 | F1: generisk §6 ×3 |
| V31 | **REVIEW** | 7,5 | L5 | F1: generisk §6 ×3 |
| V32 | **REVIEW** | 7,5 | L5 | F1: generisk §6 ×3 |
| V33 | **REVIEW** | 7,5 | L5 | F1: generisk §6 ×3 |
| V34 | **REVIEW** | 7,5 | L5 | F1: generisk §6 ×3 |
| V35 | **REVIEW** | 7,5 | L6 | F1: generisk §6 ×3 |
| V36 | **REVIEW** | 7,5 | L6 | F1: generisk §6 ×3 |
| V37 | **REVIEW** | 7,5 | L6 | F1: generisk §6 ×3 |
| V38 | **REVIEW** | 7,5 | L6 | F1 + F3 invertert spørsmål |
| V39 | **REVIEW** | 7,5 | L6 | F1: generisk §6 ×3 |
| V40 | **REVIEW** | 7,5 | L6 | F1 + F3 invertert spørsmål |

---

## Per leksjon

| Leksjon | Spørsmål | PASS | REVIEW | Snitt score |
|---------|:--------:|:----:|:------:|:-----------:|
| L1 `vern-typer` | 7 | 7 | 0 | 9,4 |
| L2 `vern-koordinering` | 7 | 7 | 0 | 9,5 |
| L3 `selektivitet-grunnlag` | 7 | 6 | 1 | 9,0 |
| L4 `selektivitet-rcd` | 7 | 4 | 3 | 8,6 |
| L5 `hoved-gruppe` | 6 | 0 | 6 | 7,5 |
| L6 `vern-feil` | 6 | 0 | 6 | 7,5 |

---

## Styrker (V01–V24, PASS-delen)

- **Konsekvent 9-seksjonsformat** — matcher NEK 400 / Jording-pipeline
- **Alternativtekst** i §1 og §6 (app-stokking-kompatibelt)
- **Scenario-tung quiz** (70 %) reflekteres i montør-eksempler
- **Karakteristikk B/C/D** og **Iz ≥ In ≥ Ib** forklart med konkrete feilgrep
- **examStrategy** (§8) gir elimineringssteg — særlig sterkt V01–V12
- **Faglig korrekthet** mot teori v1.0.1 — ingen avvik funnet

---

## Spørsmål som må forbedres (for 40 PASS)

| Prioritet | Spørsmål | Fix |
|:---------:|----------|-----|
| **P1** | **V20** | Skriv unike §6-forklaringer; fjern generisk avslutning |
| **P1** | **V25–V40** (16 stk.) | Samme som V20 — én spesifikk «felle»-setning per distraktor |
| **P2** | **V38, V40** | Tilpass §6 for inverterte spørsmål («finn feil/distraktor») |
| **P2** | **V13–V40** | Varier §3/§4 — fjern boilerplate der unødvendig |

### Fix-prosedyre

1. Rediger `scripts/quiz_explanations_vern_data_part1.mjs` (V20) og `part2.mjs` (V25–V40)
2. Bruk V01–V19 `wrong`-felt som stilreferanse
3. Kjør `node scripts/generate_quiz_explanations_vern_v1.mjs`
4. Kjør `node scripts/audit_pedagogical_vern.mjs` — mål: **40 PASS**
5. Re-review → `PEDAGOGICAL_REVIEW_VERN_v2.md`

---

## Import-gate

| Gate | Status |
|------|:------:|
| THEORY review PASS | ✅ |
| QUIZ review PASS (v2) | ✅ |
| **PEDAGOGICAL review PASS** | ❌ **23/40** |
| Seed SQL generert | ⏸️ Venter |
| **Database import** | ⏸️ **Blokkert til 40 PASS** |

---

## Konklusjon

**23 PASS · 17 REVIEW · 0 REJECT**

Mikroleksjonspakken er **strukturelt og faglig solid**, men **ikke importklar**. Hovedårsak: repeterende generisk distraktor-tekst i §6 for **V20 og V25–V40**. Ingen spørsmål er REJECT — alle kan løftes til PASS med målrettet omskriving av `wrong`-feltene i datafilene.

**Neste steg:** Fix F1 (17 spørsmål) → regenerer → re-audit → mål **40 PASS · 0 REVIEW · 0 REJECT**.
