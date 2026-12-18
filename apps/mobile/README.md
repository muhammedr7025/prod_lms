# Exatech portal — Flutter app (students & parents)

The student and parent portals of the Exatech platform as a native app
(Android, iOS; web builds for smoke tests). It talks to the same NestJS API as
`apps/web` (`/api/portal/*`, `/api/me`, Better Auth under `/api/auth/*`), uses
the same copy and the same "blueprint" look (Barlow / Barlow Condensed, accent
`#4f9d68`, ink for attention instead of red, registration-mark corners), and its
routes mirror the web paths (`/student/tests/<id>`, `/parent/fees`, …) so
notification links open the same screen.

Staff accounts are refused at sign-in ("… accounts use the Exatech web app").

## Stack

| Concern | Package |
| --- | --- |
| State / DI | `flutter_riverpod` 3 + `riverpod_annotation` / `riverpod_generator` (code-generated providers) |
| Routing | `go_router` 18 — redirect guard on session + role, `StatefulShellRoute.indexedStack` per portal |
| HTTP | `dio` 5 with cookie, Origin and error-mapping interceptors |
| Models | `freezed` 3 + `json_serializable` (mirror `packages/contracts` response schemas) |
| Secure storage | `flutter_secure_storage` (session cookie) |
| Files | `file_picker` (assignment uploads), `path_provider` + `open_filex` (PDFs), `url_launcher` |
| UI | `material_ui` (Material 3, themed to the design tokens) |
| Tests | `flutter_test`, `mocktail` |

Flutter 3.50 / Dart 3.14 (see `pubspec.lock` for exact versions).

## Architecture

```
lib/
  main.dart                 ProviderScope (retries only transient errors) → ExatechApp
  app/
    app.dart                MaterialApp.router + theme
    router.dart             GoRouter provider: routes, two StatefulShellRoutes, refresh on session change
    session_redirect.dart   the guard as a pure function (unit-tested)
  core/
    config/                 AppConfig from --dart-define
    network/                ApiClient, interceptors, ApiException, SessionCookieStore, ApiPaths, auth signals
    storage/                KeyValueStore (secure / in-memory)
    providers/              app-wide providers (config, Dio, ApiClient, cookie jar, DocumentOpener)
    routing/                route constants + opening portal links from notifications
    theme/                  tokens (colours, fonts, spacing, breakpoints) + ThemeData
    widgets/                BlueprintCard, ExaButton, ExaTag, Kicker/CardTitle, PortalPage, AsyncSection,
                            skeletons, error/empty states, IssueLine, BackOrHomeButton
    utils/                  Money (paise → ₹ with Indian grouping), IST dates, phone normalisation
    files/                  DocumentOpener (cookie-authenticated PDFs, external links)
  features/<feature>/
    domain/                 entities (freezed), repository interface, pure logic (e.g. TestClock)
    data/                   remote data source (ApiClient) + repository implementation (+ DTOs)
    presentation/           providers (Riverpod), screens, widgets
```

Features: `auth`, `shell`, `home`, `children` (parent child switcher), `announcements`,
`timetable`, `notes`, `work`, `tests`, `marks`, `fees`, `attendance`, `alerts`, `notifications`.

Rules the code follows (same as the web app):

- **The server decides.** Amounts, fee clearance, note locks, test windows and the
  deadline are computed by the API; screens show its display-ready fields
  (`headline`, `tagVariant`, `stateLabel`…) and its error messages verbatim.
- **Money is integer paise** end to end. `Money.formatInr` only formats.
- **Dates**: calendar dates are IST `YYYY-MM-DD` strings; instants are `DateTime`.
- **Scope**: a parent's queries carry `studentId` of the selected child
  (`activeStudentIdProvider`); the API re-checks the link.
- Every list has loading (skeleton), empty and error (with retry) states;
  pull-to-refresh everywhere.

### Responsive layout

- Phone first: one column, bottom navigation (7 student tabs fit 320 dp; labels
  shrink rather than clip), safe areas, ≥ 48 dp targets, text scaling honoured
  (tested at 1.6×).
- ≥ 600 dp: `NavigationRail` instead of the bottom bar; ≥ 1000 dp: extended rail and
  two panes on the student Home and Marks screens. Content is capped at a readable width.

### Auth

The API uses Better Auth **cookie sessions** (no bearer tokens). The app keeps
its own cookie jar:

1. Sign-in (`POST /api/auth/exa/password-login`, phone OTP, or demo personas
   in DEMO builds) answers with `Set-Cookie: exa.session_token=…` (`__Secure-`
   prefixed in production). `CookieInterceptor` stores it in
   `flutter_secure_storage` (iOS: this device only, after first unlock) and sends it
   on every request to the API host.
2. Better Auth refuses cookie-bearing POSTs without an `Origin` header
   (`MISSING_OR_NULL_ORIGIN`), so `OriginInterceptor` sends `WEB_ORIGIN` (the web
   app's origin, which is in `trustedOrigins`). The Nest API itself does not check
   Origin.
3. At launch the session is restored from the stored cookie via `GET /api/me`.
   Offline/5xx keeps the cookie and shows "Try again" on the splash; a
   401 clears it.
4. `ErrorMappingInterceptor` maps API failures to `ApiException` (both the Nest
   `{error:{code,message,fields}}` and Better Auth `{code,message}` shapes) and
   raises session signals: `SESSION_EXPIRED`/`SESSION_IDLE`/`UNAUTHENTICATED` →
   signed out with a notice; `PASSWORD_CHANGE_REQUIRED` → the forced password
   screen; `TWO_FACTOR_REQUIRED` → the code screen.
5. The router guard (`sessionRedirect`) keeps people on the gate screens until
   they are done, sends students to `/student` and parents to `/parent`, and
   returns them to a deep link (`?from=`) after sign-in.
6. Sign out calls `/api/auth/sign-out` (best effort) and always clears the jar.

On the **web** build the browser owns cookies and Origin, so the app must be
served from the same origin as the API (as `apps/web` is); there is no CORS.

## Configure

All configuration is compile-time (`--dart-define`):

| Define | Default | Meaning |
| --- | --- | --- |
| `API_BASE_URL` | `http://localhost:4300` | API origin (no `/api`). Production: `https://learner.exatechlearninghub.com` |
| `WEB_ORIGIN` | origin of `API_BASE_URL` | Sent as `Origin` to Better Auth; must be one of the API's trusted origins (dev: `http://localhost:3300`) |
| `DEMO` | `false` | Offer the seeded demo personas on sign-in (only if the server is also in DEMO_MODE) |

Local API from devices:

- Android emulator: `--dart-define=API_BASE_URL=http://10.0.2.2:4300 --dart-define=WEB_ORIGIN=http://localhost:3300`
- iOS simulator: `http://localhost:4300` works as is.
- Physical device: your machine's LAN IP, e.g. `http://192.168.1.20:4300`.

Plain http is allowed only in Android **debug** builds
(`android/app/src/debug/AndroidManifest.xml`) and, on iOS, only to local-network
addresses (`NSAllowsLocalNetworking`). Release builds are HTTPS-only.

## Run

```bash
cd apps/mobile
flutter pub get
flutter run --dart-define=DEMO=true --dart-define=WEB_ORIGIN=http://localhost:3300   # + API_BASE_URL for emulators
```

Production build:

```bash
flutter build appbundle --release --dart-define=API_BASE_URL=https://learner.exatechlearninghub.com
flutter build ipa       --release --dart-define=API_BASE_URL=https://learner.exatechlearninghub.com
```

(Signing configs, app icons and store metadata are not set up yet; the
application id is `com.exatech.exatech_portal`.)

## Code generation

Generated files (`*.g.dart`, `*.freezed.dart`) are committed so a fresh checkout
runs without codegen. After changing a model or a `@riverpod` provider:

```bash
dart run build_runner build      # or: dart run build_runner watch
```

## Test

```bash
flutter analyze                  # clean, strict (see analysis_options.yaml)
flutter test                     # unit + widget tests (no network)
```

- `test/core` — money formatting, `Set-Cookie` parsing and the cookie jar, error mapping.
- `test/features` — model parsing against **real API responses** (`test/fixtures`,
  demo seed data), staff-account refusal, the payment poller, the test-taking
  state machine (last tap wins, failed-save retry, `TIME_UP`, submit waits for
  saves), the countdown clock.
- `test/app` — the router guard.
- `test/widgets` — sign-in flow into the forced-password gate; fee card states;
  bottom navigation at 320 dp; and **every portal screen** rendered from API
  fixtures through the real router/providers/data layer at 320 / 360 / 1100 dp
  and 1.6× text, failing on any overflow. To look at them:
  `SHOTS_DIR=/tmp/shots flutter test test/widgets/screens_render_test.dart`.
- `test/live` — contract check against a running demo API (skipped by default):
  `flutter test test/live --dart-define=LIVE_API=http://localhost:4300 --dart-define=LIVE_ORIGIN=http://localhost:3300`.
  Signs in as the demo student and parent, loads every screen's data, signs out.

## Screens

Student: Home (fees, attendance ring, pending work, next exam, today, QR/code
check-in, announcements) · Timetable (week paging) · Notes (fee-gated lock with
pay CTA, signed links) · Work (attach file / write answer, submit, resubmit) ·
Tests (list → rules → timed attempt → result + review) · Marks (cards, trend,
report card PDF) · Fees (instalments, pay now / pay ahead, statement, invoices
and receipts).

Parent: Home with child switcher (fees, attendance, latest marks, today, message
teacher, request PTM) · Attendance · Marks · Fees (incl. paying for both
children) · Alerts.

Both: Notifications (bell with unread badge, mark read / all read), change
password, sign out.

### Online tests

The countdown uses the server's clock (`serverNow` offset), not the phone's.
Every tap is saved at once; taps on the same question are serialised so the last
one always wins; failed saves show "Retry". Submitting warns about unanswered
questions and waits for in-flight saves. At 0:00 the app submits automatically;
if the server already closed the attempt (`TIME_UP`, `ALREADY_SUBMITTED`) it
reloads and shows the result. Leaving mid-test asks first (the clock keeps
running on the server).

## Not done yet / stubs

- **Razorpay checkout** is handed to the web (`/pay/<orderId>` in the browser);
  the dev sandbox checkout is native. A native Razorpay SDK needs the live keys.
- **Attendance check-in** takes the typed code; scanning the QR with the camera
  is not built.
- **Email magic-link sign-in** is not offered (links open the web app);
  password and phone OTP are.
- **2-step verification**: verifying a code works; enrolling (QR + backup codes)
  is web-only.
- **Push notifications**: none — the API has no device-token endpoint. The bell
  refreshes on open and on pull-to-refresh.
- Notification preferences, calendar (ICS) export, PTM history and message threads
  are web-only.
- No offline cache: screens need a connection (errors say so and offer retry).
- The ₹ sign is not in Barlow; devices fall back to a system font for it.
