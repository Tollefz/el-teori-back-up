# El-Teori — Feilrapport

**Versjon:** 2.1  
**Sist oppdatert:** 2026-06-14  
**Sprint 1:** BUG-004, BUG-005, BUG-006 lukket (2026-06-14)
**Prosjekt:** El-Teori MVP (Expo SDK 54 + Supabase)  
**MVP-mål:** Hjelpe brukeren å bestå elektrikerteorien

Alvorlighetsgrad:

| Nivå | Betydning |
|------|-----------|
| **P0** | Appen stopper, bruker låst, eller kjerne læringsflyt ødelagt |
| **P1** | MVP-blokkerende — bruker kan ikke øve/måle fremgang mot eksamen |
| **P2** | Betydelig UX-problem eller inkonsistens |
| **P3** | Kosmetikk, tech debt, lav eksamenspåvirkning |

---

## Statusoversikt

| Status | P0 | P1 | P2 | P3 |
|--------|----|----|----|-----|
| Åpen | 0 | 5 | 6 | 3 |
| Lukket | 5 | 1 | 2 | 1 |
| Ikke undersøkt | 0 | 1 | 1 | 0 |
| Bevisst MVP-hull | 0 | 1 | 0 | 0 |

---

## P0 — Kritisk

### BUG-004

| Felt | Verdi |
|------|-------|
| **ID** | BUG-004 |
| **Beskrivelse** | Quiz viser evig loading-skeleton når route params mangler. |
| **Reproduserbare steg** | 1. Logg inn → 2. Naviger til quiz med tom `moduleId` / lesson uten `lessonId` → 3. Evig skeleton (før fix). |
| **Alvorlighetsgrad** | **P0** |
| **Status** | **Lukket** (2026-06-14, Sprint 1) |
| **Fil** | `src/features/quiz/hooks/useQuizSession.ts`, `src/features/quiz/screens/QuizScreen.tsx` |
| **Linjenummer** | useQuizSession.ts:49–59, 176–177; QuizScreen.tsx:58–72 |
| **Rotårsak** | Query `enabled: !!moduleId` blokkerte leksjons-quiz; `phase === "loading"` viste skeleton uten escape. |
| **Fix** | `hasValidParams` per quiz-type; ugyldige params → `EmptyState` + tilbake via `AppHeader`. |
| **Verifisert** | `tsc --noEmit` OK. Ingen evig skeleton ved manglende params. |

---

### BUG-005

| Felt | Verdi |
|------|-------|
| **ID** | BUG-005 |
| **Beskrivelse** | Quiz rendrer blank skjerm (null) under aktiv sesjon. |
| **Reproduserbare steg** | 1. Start quiz → 2. Fase/index-mismatch → 3. Blank skjerm (før fix). |
| **Alvorlighetsgrad** | **P0** |
| **Status** | **Lukket** (2026-06-14, Sprint 1) |
| **Fil** | `src/features/quiz/screens/QuizScreen.tsx` |
| **Linjenummer** | 133–148 (erstattet `return null` på original linje 103) |
| **Rotårsak** | `if (!quiz.currentQuestion) return null` renderte ingenting. |
| **Fix** | `EmptyState` «Kunne ikke vise spørsmål» + tilbake-knapp. |
| **Verifisert** | `tsc --noEmit` OK. Ingen `return null` i QuizScreen. |

---

### BUG-006

| Felt | Verdi |
|------|-------|
| **ID** | BUG-006 |
| **Beskrivelse** | Auth callback viser evig spinner uten escape. |
| **Reproduserbare steg** | 1. Naviger til `/auth/callback` uten deep link → 2. Evig spinner (før fix). |
| **Alvorlighetsgrad** | **P0** |
| **Status** | **Lukket** (2026-06-14, Sprint 1) |
| **Fil** | `app/auth/callback.tsx` |
| **Linjenummer** | 16–17, 28–44, 66–84, 109–145 |
| **Rotårsak** | Ingen timeout eller avbryt når callback-URL mangler. |
| **Fix** | 10 s timeout; «Avbryt og gå til forsiden»; `AppHeader` med tilbake. |
| **Verifisert** | `tsc --noEmit` OK. Spinner har alltid escape. |

---

## P1 — MVP-blokkerende

### BUG-002

| Felt | Verdi |
|------|-------|
| **ID** | BUG-002 |
| **Beskrivelse** | Dashboard readiness / modulfremgang viser 0 % eller oppdateres ikke etter quiz. |
| **Reproduserbare steg** | 1. Logg inn → 2. Fullfør spørsmål i quiz (modul «Grunnleggende elektrisitet») → 3. Gå til Dashboard → 4. Sjekk readiness ring og modulfremgang. |
| **Alvorlighetsgrad** | **P1** |
| **Status** | Ikke undersøkt |
| **Fil** | `src/infrastructure/supabase/repositories/quiz.repository.ts`, `src/features/quiz/hooks/useQuizSession.ts`, `src/domain/readiness/readiness.ts` |
| **Linjenummer** | quiz.repository.ts:176–190; useQuizSession.ts:106–122; readiness.ts:31–62 |
| **Rotårsak** | Mulige årsaker: (1) vektet readiness på tvers av 5 moduler gir lav total; (2) upsert feiler (RLS/FK); (3) cache ikke invalidert; (4) bruker forventer modul-% men ser total score. Krever runtime + DB-verifisering. |
| **Forslag til løsning** | Verifiser `module_progress` i Supabase etter quiz; logg invalidation; vis modul-spesifikk fremgang tydeligere på dashboard. |

**Eksamensrelevans:** Høy — bruker ser ikke læringseffekt mot eksamen.

---

### BUG-009

| Felt | Verdi |
|------|-------|
| **ID** | BUG-009 |
| **Beskrivelse** | Fremgang-tab viser kun statisk «Ingen data ennå» — ingen ekte fremgangsdata. |
| **Reproduserbare steg** | 1. Logg inn → 2. Trykk «Fremgang»-tab → 3. Alltid samme empty state, uavhengig av quiz-aktivitet. |
| **Alvorlighetsgrad** | **P1** |
| **Status** | Bevisst MVP-hull |
| **Fil** | `app/(tabs)/progress.tsx` |
| **Linjenummer** | 4–12 |
| **Rotårsak** | Ingen React Query, ingen repository-kall — hardkodet `EmptyState`. |
| **Forslag til løsning** | Implementer progress-feature mot `module_progress` + `readiness.ts` etter P0-fix. |

**Eksamensrelevans:** Høy — bruker kan ikke identifisere svake temaer mot eksamen.

---

### BUG-011

| Felt | Verdi |
|------|-------|
| **ID** | BUG-011 |
| **Beskrivelse** | Modul markeres aldri «Fullført» etter quiz-øving. |
| **Reproduserbare steg** | 1. Fullfør alle spørsmål i modul med leksjoner → 2. Sjekk modulkort / modul-detalj → 3. Badge viser «Pågår». |
| **Alvorlighetsgrad** | **P1** |
| **Status** | Åpen |
| **Fil** | `src/infrastructure/supabase/repositories/quiz.repository.ts`, `src/domain/readiness/readiness.ts` |
| **Linjenummer** | 182; 14–24 |
| **Rotårsak** | `lessons_completed` inkrementeres aldri ved quiz. `isModuleCompleted()` krever `lessonsCompleted >= totalLessons`. |
| **Forslag til løsning** | Oppdater `lessons_completed` ved fullført leksjons-quiz; eller skill modul-øving fra leksjons-fullføring i completion-logikk. |

**Eksamensrelevans:** Høy — bruker vet ikke når et kompetansemål er dekket.

---

### BUG-012

| Felt | Verdi |
|------|-------|
| **ID** | BUG-012 |
| **Beskrivelse** | 4 av 5 moduler har 0 spørsmål — quiz kan ikke startes. |
| **Reproduserbare steg** | 1. Åpne modul «Sikkerhet», «FEL og forskrifter», «Måleteknikk» eller «Installasjon» → 2. «Start øving» disabled / «Ingen spørsmål» i quiz. |
| **Alvorlighetsgrad** | **P1** |
| **Status** | Åpen |
| **Fil** | `supabase/seed/dev_content.sql` |
| **Linjenummer** | 48–63 |
| **Rotårsak** | Seed inneholder kun 1 spørsmål (Grunnleggende elektrisitet). |
| **Forslag til løsning** | Utvid seed med eksamensrelevante spørsmål per modul/kompetansemål. |

**Eksamensrelevans:** Høy — appen dekker ikke hele pensum.

---

### BUG-007

| Felt | Verdi |
|------|-------|
| **ID** | BUG-007 |
| **Beskrivelse** | Passord-reset: e-post åpner callback, sesjon opprettes, men ingen «sett nytt passord»-skjerm. |
| **Reproduserbare steg** | 1. Gå til Glemt passord → 2. Send reset-lenke → 3. Klikk lenke i e-post → 4. Havner i app uten mulighet til å endre passord. |
| **Alvorlighetsgrad** | **P1** |
| **Status** | Åpen |
| **Fil** | `src/features/auth/services/auth.service.ts`, `src/features/auth/context/AuthProvider.tsx` |
| **Linjenummer** | auth.service.ts (~77); AuthProvider.tsx (ingen PASSWORD_RECOVERY-håndtering) |
| **Rotårsak** | `resetPasswordForEmail` bruker samme callback som e-postbekreftelse. Ingen `updateUser({ password })`-flyt. |
| **Forslag til løsning** | Håndter `PASSWORD_RECOVERY` event; dedikert reset-skjerm. |

**Eksamensrelevans:** Lav — auth, ikke læring.

---

### BUG-018

| Felt | Verdi |
|------|-------|
| **ID** | BUG-018 |
| **Beskrivelse** | Ingen dedikert leksjonsside — leksjoner vises kun som liste på modul-detalj, quiz starter direkte. |
| **Reproduserbare steg** | 1. Søk etter route `/lesson/[id]` → finnes ikke. 2. Leksjon = trykk i liste → `/quiz/lesson/[lessonId]`. |
| **Alvorlighetsgrad** | **P1** (innholdsstruktur) |
| **Status** | **Lukket** (2026-06-14, Sprint 2) |
| **Fil** | `app/lesson/[lessonId].tsx`, `src/features/lessons/screens/LessonScreen.tsx` |
| **Linjenummer** | LessonScreen.tsx; ModuleDetailsScreen.tsx:30–35, 122–125 |
| **Rotårsak** | MVP implementerte leksjoner som quiz-entry, ikke som egen lese-/læringsside. |
| **Fix** | `app/lesson/[lessonId]` med `LessonScreen` — teori, nøkkelpunkter, oppsummering, «Start quiz». Modul → leksjon → quiz. |

**Eksamensrelevans:** Høy — kompetansemål krever teori før test.

---

### BUG-027

| Felt | Verdi |
|------|-------|
| **ID** | BUG-027 |
| **Beskrivelse** | Ingen global Error Boundary — uventede render-feil gir hvit skjerm / redbox uten recovery. |
| **Reproduserbare steg** | Utløs en uncaught exception i en screen-komponent → app viser ingen brukervennlig fallback. |
| **Alvorlighetsgrad** | **P1** |
| **Status** | Åpen |
| **Fil** | `app/_layout.tsx` |
| **Linjenummer** | 10–32 (mangler ErrorBoundary) |
| **Rotårsak** | Ingen `ErrorBoundary` eksportert fra route eller wrapper i root layout. |
| **Forslag til løsning** | Legg til Expo Router `ErrorBoundary` export eller wrapper i `_layout.tsx`. |

**Eksamensrelevans:** Medium — påvirker tillit og brukbarhet.

---

## P2 — Betydelig UX

### BUG-008

| Felt | Verdi |
|------|-------|
| **ID** | BUG-008 |
| **Beskrivelse** | Login mangler lenker til «Glemt passord» og «Registrer deg». |
| **Reproduserbare steg** | 1. Landing → Logg inn → 2. Ingen footer-lenker. 3. Glemt passord kun tilgjengelig via direkte URL. |
| **Alvorlighetsgrad** | **P2** |
| **Status** | Åpen |
| **Fil** | `app/(auth)/login.tsx`, `app/(auth)/register.tsx` |
| **Linjenummer** | login.tsx:39–93 (hele skjermen) |
| **Rotårsak** | Inline `TempAuthScreen`-UI; feature-skjermer med `AuthFooterLink` er ikke koblet til routes. |
| **Forslag til løsning** | Koble routes til `src/features/auth/screens/LoginScreen.tsx` eller legg til footer-lenker. |

---

### BUG-013

| Felt | Verdi |
|------|-------|
| **ID** | BUG-013 |
| **Beskrivelse** | Potensielt blank/kollapset layout på quiz og modul-detalj (NativeWind flex). |
| **Reproduserbare steg** | 1. Åpne modul-detalj eller quiz → 2. Intermittent tom/hvit innholdsflate (enhetsavhengig). |
| **Alvorlighetsgrad** | **P2** |
| **Status** | Åpen |
| **Fil** | `src/features/quiz/screens/QuizScreen.tsx`, `src/features/modules/screens/ModuleDetailsScreen.tsx` |
| **Linjenummer** | QuizScreen:53,64,81,117; ModuleDetailsScreen:43,54,70,84 |
| **Rotårsak** | `className="flex-1"` uten `StyleSheet`-fallback — samme mønster som BUG-003 (lukket på tab-skjermer). |
| **Forslag til løsning** | Migrer root-views til `StyleSheet` som `Screen.tsx`. |

---

### BUG-019

| Felt | Verdi |
|------|-------|
| **ID** | BUG-019 |
| **Beskrivelse** | Glemt passord-skjerm mangler fysisk tilbake-knapp (kun footer-lenke til login). |
| **Reproduserbare steg** | 1. Naviger til `/(auth)/forgot-password` → 2. Ingen tilbake-knapp øverst (Android back fungerer). |
| **Alvorlighetsgrad** | **P2** |
| **Status** | **Lukket** (2026-06-14, AppHeader) |
| **Fil** | `src/features/auth/screens/ForgotPasswordScreen.tsx` |
| **Linjenummer** | 68–69 (`AppHeader` + `router.back()`) |
| **Rotårsak** | `AuthScreenLayout` hadde ingen tilbake-knapp. |
| **Fix** | `AppHeader` med tilbake-knapp; fjernet `AuthScreenLayout`-wrapper. |

---

### BUG-020

| Felt | Verdi |
|------|-------|
| **ID** | BUG-020 |
| **Beskrivelse** | Inkonsistent auth-design: login/register (mørk) vs glemt passord (lys). |
| **Reproduserbare steg** | 1. Sammenlign `/(auth)/login` (TempAuthScreen, `#0F172A`) med `/(auth)/forgot-password` (AuthScreenLayout, `#F1F5F9`). |
| **Alvorlighetsgrad** | **P2** |
| **Status** | Åpen |
| **Fil** | `src/features/auth/components/TempAuthScreen.tsx`, `AuthScreenLayout.tsx` |
| **Linjenummer** | TempAuthScreen:115+; AuthScreenLayout:28–30 |
| **Rotårsak** | To parallelle auth-layouts fra midlertidig og permanent implementasjon. |
| **Forslag til løsning** | Konsolider til én auth-layout. |

---

### BUG-021

| Felt | Verdi |
|------|-------|
| **ID** | BUG-021 |
| **Beskrivelse** | Inkonsistent stack-header: quiz bruker `headerBackTitle: "Avslutt"`, modul bruker `"Tilbake"`. |
| **Reproduserbare steg** | 1. Åpne modul-detalj → iOS back sier «Tilbake». 2. Start quiz → back sier «Avslutt». |
| **Alvorlighetsgrad** | **P2** |
| **Status** | Åpen |
| **Fil** | `src/features/quiz/screens/QuizScreen.tsx`, `app/module/_layout.tsx`, `app/quiz/_layout.tsx` |
| **Linjenummer** | QuizScreen:113; module/_layout:8; quiz/_layout:11 |
| **Rotårsak** | Ulike `headerBackTitle` per stack uten felles header-komponent. |
| **Forslag til løsning** | Implementer `AppHeader.tsx` med konsistent tilbake-tekst. |

---

### BUG-014

| Felt | Verdi |
|------|-------|
| **ID** | BUG-014 |
| **Beskrivelse** | Dashboard kan vise «Kunne ikke laste» uten faktisk API-feil. |
| **Reproduserbare steg** | Intermittent ved app-start: auth-race der `!data` men ikke `isError`. |
| **Alvorlighetsgrad** | **P2** |
| **Status** | Ikke undersøkt |
| **Fil** | `src/features/dashboard/screens/DashboardScreen.tsx` |
| **Linjenummer** | 26 |
| **Rotårsak** | `if (isError \|\| !data)` uten `isInitialized` / `isPending`-sjekk. |
| **Forslag til løsning** | Inkluder `isInitialized` i query `enabled`; skill loading vs error states. |

---

### BUG-024

| Felt | Verdi |
|------|-------|
| **ID** | BUG-024 |
| **Beskrivelse** | Logout navigerer ikke eksplisitt — avhenger av auth guard. |
| **Reproduserbare steg** | 1. Profil → Logg ut → 2. Kort pause på profil før redirect til landing. |
| **Alvorlighetsgrad** | **P2** |
| **Status** | Åpen |
| **Fil** | `src/features/auth/context/AuthProvider.tsx`, `app/(tabs)/profile.tsx` |
| **Linjenummer** | AuthProvider:160–169; profile.tsx:16–24 |
| **Rotårsak** | `signOut()` kaller ikke `router.replace()`. |
| **Forslag til løsning** | Eksplisitt `router.replace("/")` etter vellykket logout. |

---

## P3 — Lav prioritet

### BUG-010

| Felt | Verdi |
|------|-------|
| **ID** | BUG-010 |
| **Beskrivelse** | Profil leser ikke `profiles`-tabellen i Supabase. |
| **Reproduserbare steg** | 1. Profil-tab → 2. Kun e-post fra auth metadata vises. |
| **Alvorlighetsgrad** | **P3** |
| **Status** | Bevisst MVP-hull |
| **Fil** | `app/(tabs)/profile.tsx` |
| **Linjenummer** | 13–41 |
| **Rotårsak** | Ingen `useProfile()` hook; `QUERY_KEYS.profile` ubrukt. |
| **Forslag til løsning** | Implementer etter fremgangssystem. |

---

### BUG-015

| Felt | Verdi |
|------|-------|
| **ID** | BUG-015 |
| **Beskrivelse** | Omfattende `console.log` uten `__DEV__`-guard i prod-kode. |
| **Reproduserbare steg** | Kjør app → Metro fylles med URL, auth, moduldata. |
| **Alvorlighetsgrad** | **P3** |
| **Status** | Åpen |
| **Fil** | `ModulesScreen.tsx:18–24`, `client.ts`, `env.ts`, `auth.service.ts`, m.fl. |
| **Linjenummer** | Se `docs/RUNTIME_ERRORS.md` |
| **Rotårsak** | Debug-logging fra feilsøking uten guard. |
| **Forslag til løsning** | Wrap i `__DEV__` eller sentral logger. |

---

### BUG-016

| Felt | Verdi |
|------|-------|
| **ID** | BUG-016 |
| **Beskrivelse** | App krasjer ved oppstart uten gyldig `.env`. |
| **Reproduserbare steg** | 1. Fjern `.env` eller bruk template-verdier → 2. App krasjer ved import av `env.ts`. |
| **Alvorlighetsgrad** | **P3** (bevisst fail-fast) |
| **Status** | Åpen |
| **Fil** | `src/shared/lib/env.ts` |
| **Linjenummer** | 60–77 |
| **Rotårsak** | Zod-validering kaster ved modul-load. |
| **Forslag til løsning** | Dokumenter i onboarding; valgfri feilskjerm. |

---

### BUG-022

| Felt | Verdi |
|------|-------|
| **ID** | BUG-022 |
| **Beskrivelse** | Uautentisert bruker redirectes til landing (`/`) i stedet for login. |
| **Reproduserbare steg** | 1. Logg ut / åpne deep link til tabs uten auth → 2. Havner på landing, ikke login. |
| **Alvorlighetsgrad** | **P3** |
| **Status** | Åpen |
| **Fil** | `src/features/auth/context/AuthProvider.tsx` |
| **Linjenummer** | 52–54 |
| **Rotårsak** | `router.replace("/")` for uautentisert på beskyttede routes. |
| **Forslag til løsning** | Redirect til `/(auth)/login` med return URL. |

---

## Lukket

### BUG-001

| Felt | Verdi |
|------|-------|
| **ID** | BUG-001 |
| **Beskrivelse** | Rå JSON rendret på Moduler-skjermen. |
| **Reproduserbare steg** | Åpne Moduler-tab med data lastet (før fix). |
| **Alvorlighetsgrad** | P2 |
| **Status** | **Lukket** (2026-06-14) |
| **Fil** | `src/features/modules/screens/ModulesScreen.tsx` |
| **Linjenummer** | 68–71 (fjernet) |
| **Rotårsak** | Midlertidig debug `{JSON.stringify(data, null, 2)}`. |
| **Forslag til løsning** | Fjernet debug-blokk; logger beholdt. |

---

### BUG-003

| Felt | Verdi |
|------|-------|
| **ID** | BUG-003 |
| **Beskrivelse** | Moduler-skjerm helt blank/hvit etter datalasting. |
| **Reproduserbare steg** | Moduler-tab med original `scrollable={false}` + FlatList. |
| **Alvorlighetsgrad** | P0 |
| **Status** | **Lukket** (2026-06-14) |
| **Fil** | `ModulesScreen.tsx`, `Screen.tsx` |
| **Linjenummer** | ModulesScreen (original 59); Screen (StyleSheet fix) |
| **Rotårsak** | NativeWind flex-kollaps uten ScrollView. |
| **Forslag til løsning** | StyleSheet flex + scrollable Screen + `.map()`. |

---

### BUG-017

| Felt | Verdi |
|------|-------|
| **ID** | BUG-017 |
| **Beskrivelse** | Manglende DB-tabeller på remote Supabase (PGRST205). |
| **Reproduserbare steg** | App mot nytt Supabase-prosjekt uten migrasjoner. |
| **Alvorlighetsgrad** | P0 (miljø) |
| **Status** | **Lukket** (apply_all.sql kjørt) |
| **Fil** | `supabase/apply_all.sql` |
| **Linjenummer** | — |
| **Rotårsak** | Migrasjoner ikke applied remote. |
| **Forslag til løsning** | Kjør migrasjoner ved nytt miljø. |

---

## Fix-rekkefølge (MVP-regel)

```
P0 ferdig  → BUG-004, BUG-005, BUG-006 ✅
P1 neste   → BUG-002, BUG-012, BUG-009, BUG-011
P2 deretter → BUG-013, BUG-008, BUG-021
P3 sist     → BUG-015, BUG-010, BUG-016
```

**Ikke starte modulinnhold / leksjoner / quiz-innhold / fremgangssystem før P0 og P1 er lukket.**

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0 | 2026-06-14 | Første versjon |
| 2.0 | 2026-06-14 | Full MVP audit — P0–P3, nye bugs BUG-018–027, eksamensrelevans |
| 2.1 | 2026-06-14 | Sprint 1 — BUG-004/005/006 lukket; AppHeader implementert |
| 2.2 | 2026-06-14 | Sprint 2 — BUG-018 lukket; leksjonsside og læringsflyt |
