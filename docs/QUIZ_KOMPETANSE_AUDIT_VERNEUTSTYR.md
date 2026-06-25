# El-Teori — Kompetansemål-audit Verneutstyr og førstehjelp

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Scope:** K05/K08-tagging i quiz og forklaringer  
**Kilder:**
- [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md)
- [QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md](./QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md)
- [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1
- [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md)

---

## 1. Modul-definisjon (intern tagging)

I `verneutstyr-forstehjelp` brukes **K05** og **K08** som **modulspesifikke** tagger — ikke identisk med Udir ELE03-04 K05 (fordelingssystemer) / K08 (automasjon):

| Tag | Modul-betydning (THEORY + review) |
|-----|-----------------------------------|
| **K05** | Fagmessig utførelse: PVU, arbeidsmetode, risikovurdering, skadebegrensning, førstehjelp-handling |
| **K08** | Dokumentasjon og oppfølging: avvik, near miss, varsling, hendelsesrapportering, beredskap |

---

## 2. Faktisk fordeling — quiz (per spørsmål)

Telt fra `**Kompetansemål:**`-felt per spørsmål i v1.0.1:

| Kompetansemål | Antall | Andel |
|---------------|:------:|:-----:|
| **K05** | **26** | 65 % |
| **K08** | **14** | 35 % |
| **Sum** | **40** | 100 % |

### K05 (26)

VF01, VF02, VF03, VF04, VF05, VF06, VF08, VF09, VF10, VF11, VF12, VF13, VF15, VF16, VF17, VF18, VF19, VF20, VF22, VF23, VF24, VF25, VF26, VF35, VF39, VF40

### K08 (14)

VF07, VF14, VF21, VF27, VF28, VF29, VF30, VF31, VF32, VF33, VF34, VF36, VF37, VF38

### Per leksjon (faktisk)

| Leksjon | K05 | K08 | Sum | K08-spørsmål |
|---------|:---:|:---:|:---:|--------------|
| L1 | 6 | 1 | 7 | VF07 |
| L2 | 6 | 1 | 7 | VF14 |
| L3 | 6 | 1 | 7 | VF21 |
| L4 | 5 | 2 | 7 | VF27, VF28 |
| L5 | 0 | 6 | 6 | VF29–VF34 |
| L6 | 3 | 3 | 6 | VF36, VF37, VF38 |
| **Sum** | **26** | **14** | **40** | |

---

## 3. Faktisk fordeling — forklaringer

Forklaringene henter `**Kompetansemål:**` fra quiz-parseren (generator `generate_quiz_explanations_verneutstyr_v1.mjs`).

| Kilde | K05 | K08 |
|-------|:---:|:---:|
| QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md | **26** | **14** |

**Avvik quiz ↔ forklaringer:** **0** — alle 40 spørsmål matcher.

---

## 4. Header/metadata i quiz v1.0.1 (feil)

Quiz-header og tabeller oppgir **22 / 18** — det stemmer **ikke** med faktiske spørsmål-tagger:

| Sted i v1.0.1 | Oppgitt | Faktisk | Status |
|---------------|:-------:|:-------:|:------:|
| Linje 26 statistikk | 22 / 18 | 26 / 14 | ❌ |
| «Fordeling K05 / K08» (L46–56) | 22 / 18 | 26 / 14 | ❌ |
| «K05 / K08-fordeling» metadata (L778–783) | 22 / 18 | 26 / 14 | ❌ |

### Header-tabell vs faktisk per leksjon

| Leksjon | Header K05/K08 | Faktisk K05/K08 | Avvik |
|---------|:--------------:|:---------------:|:-----:|
| L1 | 5 / 2 | 6 / 1 | −1 K08, +1 K05 |
| L2 | 6 / 1 | 6 / 1 | ✅ |
| L3 | 5 / 2 | 6 / 1 | −1 K08, +1 K05 |
| L4 | 4 / 3 | 5 / 2 | −1 K08, +1 K05 |
| L5 | 0 / 6 | 0 / 6 | ✅ |
| L6 | 2 / 4 | 3 / 3 | −1 K08, +1 K05 |

**Rotårsak:** Fordelingstabellen (22/18) er kopiert fra FEL-generelt-mønsteret og ble **aldri avstemt** mot faktiske spørsmål-tagger ved produksjon. Per-spørsmål-review (v2) lister korrekte tagger, men sammendraget sier fortsatt «22 / 18».

---

## 5. Autoritativ kilde

| Kilde | Rolle |
|-------|-------|
| **`**Kompetansemål:**` per spørsmål i quiz-body** | ✅ **Autoritativ** — brukes av seed, generator og forklaringer |
| Header-statistikk / fordelingstabeller | ❌ Avledet metadata — var feil i v1.0.1 |
| QUIZ_EXPLANATIONS (§9) | ✅ Speiler quiz — ikke uavhengig kilde |
| THEORY moduloppsummering (L938–945) | ✅ Retningsgivende per leksjon — støtter 26/14 |

---

## 6. Semantisk vurdering av spørsmål-tagger

Alle 40 spørsmål er vurdert mot modul-definisjonen:

| Spørsmål | Tag | Vurdering |
|----------|-----|-----------|
| VF07 | K08 | Utløpt testdato / avvik PVU — dokumentasjon ✅ |
| VF14 | K08 | Near miss adgang — rapportering ✅ |
| VF21 | K08 | Stopp arbeid etter RCD-hendelse — HMS-rutine ✅ |
| VF27 | K08 | HLR etter frigjøring — grense K05/K08, akseptabelt K08 ⚠️ |
| VF28 | K08 | To-personers rollefordeling — organisatorisk ✅ |
| VF29–VF34 | K08 | L5 beredskap/varsling — kjerne K08 ✅ |
| VF36–VF38 | K08 | Modulgrense / integrasjon — K08 ✅ |
| VF22–VF26 | K05 | Førstehjelp-handling (frigjøring, 113, HLR) — skadebegrensning ✅ |
| VF35, VF39, VF40 | K05 | Eksamenstaktikk / fase / brannskade-førstehjelp ✅ |
| Øvrige 20 | K05 | PVU, arbeidsplass, strømskade-forståelse ✅ |

**Ingen spørsmål med feil tagg** identifisert. Avviket skyldes utelukkende feil header.

---

## 7. Spørsmål med feil tagg

**Ingen.** Alle 40 per-spørsmål-tagger er semantisk korrekte og synkronisert mellom quiz og forklaringer.

---

## 8. Anbefalt fasit

| Felt | Verdi |
|------|-------|
| **K05** | **26** |
| **K08** | **14** |
| **Handling** | Rett kun metadata/header — **ikke** endre spørsmål |
| **Ny quiz-versjon** | [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md) |

### Rettet fordelingstabell (v1.0.2)

| Leksjon | K05 | K08 | Sum |
|---------|:---:|:---:|:---:|
| L1 | 6 | 1 | 7 |
| L2 | 6 | 1 | 7 |
| L3 | 6 | 1 | 7 |
| L4 | 5 | 2 | 7 |
| L5 | 0 | 6 | 6 |
| L6 | 3 | 3 | 6 |
| **Sum** | **26** | **14** | **40** |

---

## 9. Gjennomførte endringer

| Fil | Endring |
|-----|---------|
| `QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md` | Metadata/header rettet til 26/14; spørsmålstekst uendret |
| `QUIZ_KOMPETANSE_AUDIT_VERNEUTSTYR.md` | Denne rapporten |

**Spørsmål endret:** Ingen.

---

## 10. Konklusjon

| Spørsmål | Svar |
|----------|------|
| Quiz faktisk | **26 K05 · 14 K08** |
| Forklaringer faktisk | **26 K05 · 14 K08** |
| Autoritativ kilde | Per-spørsmål `**Kompetansemål:**` i quiz |
| Header feil? | **Ja** — v1.0.1 oppgav 22/18 |
| Spørsmål feil tagget? | **Nei** |

---

**KOMPETANSEMÅL SYNKRONISERT**
