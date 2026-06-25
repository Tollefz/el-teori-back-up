# El-Teori — Runtime-feil og logging

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Formål:** Dokumentere observerte og forventede runtime-feil, eksisterende logging, og mangler.

> **Merk:** Denne rapporten er basert på statisk kodeanalyse og tidligere feilsøking. Metro-terminal (port 8082) viste ingen aktive runtime-feil under audit. Oppdater denne filen etter manuell testing.

---

## Eksisterende logging (implementert)

### Supabase

| Logger | Fil | Linje | Nivå | Innhold |
|--------|-----|-------|------|---------|
| `[supabase:TABLE] op failed` | `query-log.ts` | 17 | `console.error` | code, message, details, hint, request |
| `[supabase:TABLE] op ok` | `query-log.ts` | 36 | `console.log` | rowCount, status, request |
| `[supabase] Loaded URL` | `client.ts` | 6–7, 22 | `console.log` | URL, anon key presence |
| `[modulesRepository] fetch*` | `modules.repository.ts` | 109, 144 | `console.log` | userId, moduleId |

**Dekker:** Alle repository-kall via `throwIfSupabaseError` / `logSupabaseQuery`.

### React Query

| Logger | Fil | Status |
|--------|-----|--------|
| Dedikert query-feil logger | — | ❌ **Mangler** |
| Global `QueryCache.onError` | `AppProviders.tsx` | ❌ **Mangler** |
| Per-hook error logging | hooks | ❌ **Mangler** (UI viser EmptyState) |

**Observer at:** Feil propageres til UI via `isError` + `getQueryErrorMessage`, men logges ikke sentralt.

### Auth

| Logger | Fil | Linje |
|--------|-----|-------|
| `[AuthProvider] Authenticated — redirecting` | AuthProvider.tsx | 58 |
| `[AuthProvider.signIn] Success` | AuthProvider.tsx | 122 |
| `[AuthProvider.signUp] Session created` | AuthProvider.tsx | 143 |
| `[authService.signUp] *` | auth.service.ts | 41–66 |
| `[authCallback] Processing URL` | auth-callback.service.ts | 52+ |
| `[auth/callback] *` | app/auth/callback.tsx | 19, 30, 37, 48, 64 |

### Env

| Logger | Fil | Linje |
|--------|-----|-------|
| `[env] process.env.*` | env.ts | 40–48 |
| `[env] validation error` | env.ts | 62, 76 |
| `[env] Loaded Supabase URL` | env.ts | 80–84 |

### Moduler (debug)

| Logger | Fil | Linje |
|--------|-----|-------|
| `[Modules] data:` | ModulesScreen.tsx | 18 |
| `[Modules] error:` | ModulesScreen.tsx | 19 |
| `[Modules] state:` | ModulesScreen.tsx | 20–24 |

---

## Manglende logging (anbefalt)

| Område | Status | Anbefaling |
|--------|--------|------------|
| Route-endringer | ❌ | `usePathname()` + `useEffect` i root layout |
| React Query global errors | ❌ | `QueryCache` `onError` i `AppProviders.tsx` |
| React Query mutations | ❌ | `MutationCache` `onError` for quiz submit |
| Render-feil (Error Boundary) | ❌ | Expo Router `ErrorBoundary` export |
| Navigation failures | ❌ | Wrap `router.push` / log mislykkede params |

**Planlagt i neste fix-fase — ikke implementert i denne audit-runden.**

---

## Observerte / forventede runtime-feil

### ERR-001 — Supabase PGRST205 (tabell finnes ikke)

| Felt | Verdi |
|------|-------|
| **ID** | ERR-001 |
| **Kilde** | Supabase PostgREST |
| **Melding** | `Could not find the table 'public.modules' in the schema cache` |
| **Trigger** | App mot Supabase uten kjørte migrasjoner |
| **Skjerm** | Dashboard, Moduler |
| **Logg** | `[supabase:modules] select failed` via query-log |
| **Status** | Lukket (migrasjoner kjørt) |
| **Fix** | Kjør `supabase/apply_all.sql` |

---

### ERR-002 — Network request failed (placeholder URL)

| Felt | Verdi |
|------|-------|
| **ID** | ERR-002 |
| **Kilde** | Supabase client |
| **Melding** | `TypeError: Network request failed` |
| **Trigger** | Manglende `.env` → placeholder URL |
| **Skjerm** | Alle data-skjermer |
| **Logg** | `[env]` throw ved import (nå fail-fast) |
| **Status** | Lukket (env.ts validering) |
| **Fix** | Gyldig `.env` med ekte Supabase credentials |

---

### ERR-003 — Quiz evig loading (ingen query)

| Felt | Verdi |
|------|-------|
| **Status** | **Lukket** (BUG-004 fix, Sprint 1) |

---

### ERR-004 — Quiz blank render

| Felt | Verdi |
|------|-------|
| **Status** | **Lukket** (BUG-005 fix, Sprint 1) |

---

### ERR-005 — Auth callback timeout

| Felt | Verdi |
|------|-------|
| **Status** | **Lukket** (BUG-006 fix, Sprint 1) |

---

### ERR-006 — module_progress upsert feil (RLS/FK)

| Felt | Verdi |
|------|-------|
| **ID** | ERR-006 |
| **Kilde** | `quiz.repository.ts` upsert |
| **Melding** | `42501 permission denied` eller `23503 FK violation` |
| **Trigger** | Utløpt session; manglende `profiles`-rad |
| **Skjerm** | Quiz (inline submitError) |
| **Logg** | `[supabase:module_progress] upsert failed` |
| **UI** | `QuizScreen` viser rød feiltekst via `submitError` |
| **Status** | Mulig — ikke observert runtime |
| **Fix** | Verifiser profile trigger; håndter session expiry |

---

### ERR-007 — React Query false error state

| Felt | Verdi |
|------|-------|
| **ID** | ERR-007 |
| **Kilde** | `DashboardScreen.tsx:26` |
| **Melding** | UI: «Kunne ikke laste dashboard» |
| **Trigger** | `!data` uten `isError` (auth race) |
| **Skjerm** | Dashboard |
| **Logg** | ❌ Ingen dedikert |
| **Status** | Ikke observert — mulig intermittently |
| **Fix** | Se BUG-014 |

---

### ERR-008 — env.ts crash at startup

| Felt | Verdi |
|------|-------|
| **ID** | ERR-008 |
| **Kilde** | `env.ts:63,77` |
| **Melding** | `Error: Supabase environment variables are missing or invalid` |
| **Trigger** | Ugyldig/manglende `.env` |
| **Skjerm** | App (krasjer før UI) |
| **Logg** | `[env]` + redbox |
| **Status** | Forventet (fail-fast) |
| **Fix** | `.env` setup |

---

## UI-feil observert i kode (ikke runtime-logg)

| Type | Skjermer | Bug-ID | Status |
|------|----------|--------|--------|
| Hvit/blank skjerm | Moduler | BUG-003 | Lukket |
| Hvit/blank skjerm | Quiz | BUG-005, BUG-013 | Åpen |
| Debug JSON i UI | Moduler | BUG-001 | Lukket |
| Tom skjerm (stub) | Fremgang | BUG-009 | Åpen |
| Evig loading | Quiz, Auth callback | BUG-004, BUG-006 | Åpen |
| Manglende loading | — | Alle hovedskjermer har LoadingSkeleton | OK |
| Manglende error | — | Dashboard, Moduler, Quiz, Modul-detalj har EmptyState | OK |
| Overløpende tekst | Modulkort | `numberOfLines={2}` på beskrivelse | OK |
| Debug console i prod | Diverse | BUG-015 | Åpen |

---

## Metro-logg (audit-sesjon)

**Terminal:** port 8082, startet 2026-06-14  
**Observasjon:** Kun oppstart — ingen `[Modules]`, `[supabase:*] failed`, eller redbox fanget under audit.

**Anbefalt manuell test for å fylle denne filen:**

1. Logg inn → noter auth-logger
2. Åpne hver tab → noter query-logger
3. Start quiz → svar → noter upsert-logger
4. Gå tilbake → noter navigasjon
5. Logg ut → noter redirect

---

## Logging-plan (etter P0-fix)

```
Fase 1: QueryCache/MutationCache onError → console.error med queryKey
Fase 2: Route logger i AuthProvider eller root layout
Fase 3: ErrorBoundary → logg + fallback UI
Fase 4: __DEV__ guard på eksisterende debug logs
Fase 5: Fjern sensitive logs (URL, key prefix) før prod
```

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0 | 2026-06-14 | Første runtime-feilrapport fra full MVP audit |
