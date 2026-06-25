# El-Teori — Navigasjonsaudit

**Versjon:** 1.1  
**Dato:** 2026-06-14  
**Scope:** Alle Expo Router routes, auth, deep links, tilbake-navigasjon

Prioritet:

| Nivå | Betydning |
|------|-----------|
| **P0** | Bruker kan bli låst (ingen vei ut) |
| **P1** | Manglende tilbake-knapp eller brutt inn/ut-flyt |
| **P2** | Inkonsistent navigasjon eller header |
| **P3** | Kosmetikk |

---

## Route-kart

```
Root Stack (headerShown: false)
├── /                          LandingScreen
├── (auth)/                    Auth Stack (headerShown: false)
│   ├── login                  Inline Login (TempAuthScreen)
│   ├── register               Inline Register (TempAuthScreen)
│   ├── forgot-password        ForgotPasswordScreen (AuthScreenLayout)
│   └── index                  Redirect → /
├── auth/                      Callback Stack (headerShown: false)
│   └── callback               AuthCallbackScreen
├── (tabs)/                    Tab Navigator (headerShown: false)
│   ├── index                  DashboardScreen
│   ├── practice               ModulesScreen
│   ├── progress               ProgressScreen (stub)
│   └── profile                ProfileScreen
├── module/                    Module Stack (headerShown: true)
│   └── [moduleId]             ModuleDetailsScreen
├── quiz/                      Quiz Stack (headerShown: true)
│   ├── module/[moduleId]      QuizScreen (modul-øving)
│   └── lesson/[lessonId]      QuizScreen (leksjons-øving)
└── +not-found                 NotFoundScreen
```

**Merk:** Det finnes ingen `/lesson/[lessonId]`-route. Leksjoner nås kun via modul-detalj.

---

## Auth guard

**Fil:** `src/features/auth/context/AuthProvider.tsx:37–61`

| Tilstand | Handling |
|----------|----------|
| Uautentisert på `(tabs)`, `module`, `quiz` | `router.replace("/")` |
| Autentisert på `/` eller `(auth)/*` | `router.replace("/(tabs)")` |
| `/auth/callback` | Unntatt — ingen redirect |

---

## Per-route vurdering

### `/` — Landing

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Alle (uautentisert) |
| Komme ut | ✅ → Login / Register |
| Tilbake-knapp | ❌ Nei (root — forventet) |
| iOS swipe-back | N/A (root) |
| Android back | Avslutter app (root) |
| Header | ❌ Ingen — egen hero-UI |
| Prioritet | **P3** |

---

### `/(auth)/login`

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Fra landing; autentisert redirectes til tabs |
| Komme ut | ✅ `TempAuthScreen` tilbake → landing |
| Tilbake-knapp | ✅ `router.back()` (TempAuthScreen:32–40) |
| iOS swipe-back | ✅ Stack tillater |
| Android back | ✅ |
| Header | ❌ Custom mørk layout, ikke stack header |
| Prioritet | **P1** — mangler lenke til glemt passord (BUG-008) |

---

### `/(auth)/register`

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Fra landing |
| Komme ut | ✅ Tilbake-knapp; ved suksess → tabs (hvis session) |
| Tilbake-knapp | ✅ TempAuthScreen |
| iOS swipe-back | ✅ |
| Android back | ✅ |
| Header | ❌ Custom |
| Prioritet | **P1** — mangler lenke til login (BUG-008) |

---

### `/(auth)/forgot-password`

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ⚠️ Kun direkte URL — skjult fra login |
| Komme ut | ⚠️ Footer-lenke til login; ingen fysisk tilbake |
| Tilbake-knapp | ❌ AuthScreenLayout mangler tilbake |
| iOS swipe-back | ✅ |
| Android back | ✅ |
| Header | ❌ Custom lys layout (inkonsistent med login) |
| Prioritet | **P1** (BUG-019, BUG-008) |

---

### `/auth/callback`

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Deep link `elteori://auth/callback` |
| Komme ut | ⚠️ Suksess → tabs; feil → knapp til `/`; **spinner evig uten URL** |
| Tilbake-knapp | ❌ Ingen |
| iOS swipe-back | ⚠️ Kan navigere ut av callback uten fullført auth |
| Android back | ⚠️ Samme |
| Header | ❌ Ingen |
| Prioritet | **P0** (BUG-006) |

**Deep link config:** `app.config.ts` scheme `elteori` + `src/shared/lib/auth-redirect.ts` → `elteori://auth/callback`

---

### `/(tabs)` — Dashboard (index)

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Autentisert default |
| Komme ut | ✅ → Modul-detalj, Quiz (via kort), tabs |
| Tilbake-knapp | N/A (tab root) |
| iOS swipe-back | N/A |
| Android back | ⚠️ Kan avslutte app (tab root) |
| Header | ❌ `Screen`-komponent tittel «El-Teori» |
| Prioritet | **P3** |

**Navigasjon ut:**
- `TopicList` → `/module/[moduleId]`
- `ContinueLearningCard` → `/quiz/module/[moduleId]` (hopper over modul-detalj)

---

### `/(tabs)/practice` — Moduler

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Tab |
| Komme ut | ✅ → `/module/[moduleId]` |
| Tilbake-knapp | N/A (tab) |
| Header | ❌ `Screen` tittel «Moduler» |
| Prioritet | **P3** (BUG-003 lukket) |

---

### `/(tabs)/progress` — Fremgang

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Tab |
| Komme ut | N/A (ingen dyp navigasjon) |
| Tilbake-knapp | N/A |
| Header | ❌ `Screen` tittel «Fremgang» |
| Prioritet | **P1** — stub uten data (BUG-009) |

---

### `/(tabs)/profile` — Profil

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Tab |
| Komme ut | ✅ Logout → `/` via auth guard |
| Tilbake-knapp | N/A |
| Header | ❌ `Screen` tittel «Profil» |
| Prioritet | **P2** — logout uten eksplisitt nav (BUG-024) |

---

### `/module/[moduleId]` — Modul-detalj

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Fra Moduler, Dashboard TopicList |
| Komme ut | ✅ Stack back → forrige skjerm |
| Tilbake-knapp | ✅ Native stack header (`module/_layout.tsx:8`) |
| iOS swipe-back | ✅ |
| Android back | ✅ |
| Header | ✅ Stack — tittel = modulnavn (ModuleDetailsScreen:82) |
| Prioritet | **P2** — layout-risiko (BUG-013) |

**Navigasjon ut:**
- «Start øving» → `/quiz/module/[moduleId]`
- Leksjon → `/quiz/lesson/[lessonId]` (+ `moduleId` query param)

---

### `/quiz/module/[moduleId]` — Modul-quiz

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Fra modul-detalj, ContinueLearningCard |
| Komme ut | ✅ Stack back / «Avslutt» / SessionSummary «Tilbake» |
| Tilbake-knapp | ✅ Stack header; back title «Avslutt» (QuizScreen:113) |
| iOS swipe-back | ✅ |
| Android back | ✅ (avslutter quiz — `quiz.reset()` på unmount) |
| Header | ✅ Stack — tittel = modulnavn |
| Prioritet | **P0** ved tom moduleId (BUG-004); **P0** blank (BUG-005) |

---

### `/quiz/lesson/[lessonId]` — Leksjons-quiz

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Fra modul-detalj LessonList (krever `moduleId` param) |
| Komme ut | ✅ Som modul-quiz |
| Tilbake-knapp | ✅ Stack |
| Prioritet | **P0** hvis `moduleId` mangler i params (BUG-004) |

**Merk:** Ingen egen leksjonsside — quiz er eneste leksjons-entry.

---

### `+not-found`

| Kriterium | Vurdering |
|-----------|-----------|
| Komme inn | ✅ Ugyldig URL |
| Komme ut | ✅ Knapp «Tilbake til hjem» → `/` |
| Tilbake-knapp | ❌ Stack header skjult av root `headerShown: false` |
| Header | ⚠️ `Screen` viser egen tittel |
| Prioritet | **P3** |

---

## Deep link-oppsummering

| URL | Mål | Auth | Status |
|-----|-----|------|--------|
| `elteori://auth/callback?...` | E-postbekreftelse / reset | Nei → Ja | ⚠️ BUG-006, BUG-007 |
| `elteori://module/[id]` | Ikke konfigurert | — | ❌ Mangler |
| `elteori://quiz/...` | Ikke konfigurert | — | ❌ Mangler |

---

## Header-konsistens

| Skjermtype | Header-mekanisme | Bakgrunn | Tilbake |
|------------|------------------|----------|---------|
| Tabs | `Screen` title (inline Text) | `#F1F5F9` | — |
| Module stack | Expo Stack header | `#F8FAFC` | «Tilbake» |
| Quiz stack | Expo Stack header | `#F8FAFC` | «Avslutt» / «Tilbake» |
| Auth login/register | TempAuthScreen custom | `#0F172A` | «Tilbake» |
| Auth forgot-password | AuthScreenLayout | `#F1F5F9` | ❌ |
| Landing | Custom | `#0F172A` | — |
| Callback | Custom | `#0F172A` | ❌ |

**Konklusjon:** 4 ulike header-mønstre. Felles `AppHeader.tsx` anbefales (planlagt, ikke implementert).

---

## P0-navigasjonsfeil (oppsummert)

| ID | Route | Problem | Status |
|----|-------|---------|--------|
| BUG-004 | `/quiz/*` | Evig loading — bruker låst i skeleton | **Lukket** |
| BUG-005 | `/quiz/*` | Blank skjerm — ingen vei videre | **Lukket** |
| BUG-006 | `/auth/callback` | Evig spinner — ingen timeout/escape | **Lukket** |

---

## AppHeader (implementert 2026-06-14)

**Fil:** `src/shared/components/layout/AppHeader.tsx`

| Skjerm | AppHeader | Stack header | gestureEnabled |
|--------|-----------|--------------|----------------|
| `/module/[moduleId]` | ✅ | ❌ skjult | ✅ |
| `/quiz/module/[moduleId]` | ✅ | ❌ skjult | ✅ |
| `/quiz/lesson/[lessonId]` | ✅ | ❌ skjult | ✅ |
| Quiz resultater | ✅ (samme QuizScreen) | ❌ | ✅ |
| `/auth/callback` | ✅ | ❌ | ✅ |
| `/(auth)/forgot-password` | ✅ | ❌ | ✅ |
| Fremtidige leksjonssider | 🔲 planlagt | — | — |

**Design:** `#F8FAFC` bar, `#2563EB` tilbake, `#0F172A` tittel, Safe Area top.

**iOS swipe-back / Android back:** Stack `gestureEnabled: true` i `module/_layout.tsx` og `quiz/_layout.tsx`. `AppHeader` tilbyr eksplisitt tilbake-knapp; Android hardware back uendret (native stack).

---

## P1-navigasjonsfeil (oppsummert)

| ID | Route | Problem | Status |
|----|-------|---------|--------|
| BUG-008 | `/(auth)/login` | Glemt passord utilgjengelig | Åpen |
| BUG-019 | `/(auth)/forgot-password` | Ingen tilbake-knapp | **Lukket** (AppHeader) |
| BUG-009 | `/(tabs)/progress` | Tab uten funksjon | Åpen |
| BUG-018 | — | Ingen leksjonsside-route | Åpen |

---

## Anbefalt `AppHeader`-scope (neste steg)

~~Implementer `src/shared/components/layout/AppHeader.tsx` på:~~

- [x] `/module/[moduleId]`
- [x] `/quiz/module/[moduleId]`
- [x] `/quiz/lesson/[lessonId]`
- [x] Quiz resultater (QuizScreen complete-fase)
- [x] `/auth/callback`
- [x] `/(auth)/forgot-password`
- [ ] Fremtidige leksjonssider
- [ ] `/(auth)/login` + `register` (fortsatt TempAuthScreen)

**Ikke på tabs** — beholder tab bar + `Screen`-tittel.

---

## Endringslogg

| Versjon | Dato | Endring |
|---------|------|---------|
| 1.0 | 2026-06-14 | Første navigasjonsaudit |
| 1.1 | 2026-06-14 | AppHeader implementert; P0 nav-fix; BUG-019 lukket |
