# Test Report — CampusPulse

## Updated: 2026-12-27

| Check | Command / Method | Result | Details |
| :--- | :--- | :--- | :--- |
| Dependency Resolution | `flutter pub get` | **PASS** | Added `crypto`, `qr_flutter`, `url_launcher` cleanly. |
| Serverpod Codegen | `serverpod generate` | **PASS** | Generated all 14 models/DTOs and 4 new endpoints (4.8s). |
| Migration Generation | `serverpod create-migration --no-interactive` | **PASS** | Created `migrations/20261227132147397` (0.1s). |
| Code Formatting | `dart format` | **PASS** | Formatted all changed server & Flutter files. |
| Static Analysis | `dart analyze` (workspace root) | **PASS** | `No issues found!` |
| Flutter Unit & Widget Tests | `flutter test` (`hello_serverpod_flutter`) | **PASS** | **4/4 passed** (navigation, theme helpers, share/calendar URL builders, `StatusPill`). |
| Flutter Web Production Build | `flutter build web --base-href / --output ../hello_serverpod_server/web/app` | **PASS** | Built cleanly; **WASM dry run succeeded**; tree-shook MaterialIcons by 99.2%. |
| Live Server + Migrations | `dart bin/main.dart --apply-migrations` | **PASS** | Applied `20261227132147397` on embedded PostgreSQL 16.13; API `:8080`, Web `:8082`. |
| Browser End-to-End QA (Local) | Live Chromium verification on `http://localhost:8082` | **PASS (bugs fixed)** | Verified Events, KPIs, Clubs, Club Detail modal, Recruitment Hub, Demo Sign-In (`lead@campus.edu`), Handoff Vault, and 1-Click RSVP (`138 → 139`, `625 → 626`). Fixed initial seed race (`23505`) + mobile layout polish issues. |
| Production Cloud QA | Live Chromium verification on `https://campuspulse-khush.serverpod.space/` | **PASS** | All 4 checks passed against live Serverpod Cloud PostgreSQL (`200 OK`): Events (`8 / 7 / 6 / 625`), Clubs, Recruitment (`1 Interest Form`), Club Lead Workspace + Handoff Vault, and Fast QR Check-in (`CODE26`, `JAM101`, `FIGMA9`, `BOTS42`). Zero error banners or console errors. |
| Serverpod `dart test` Runner | `dart test` (`hello_serverpod_server`) | **BLOCKED (upstream tooling)** | `campuspulse_endpoint_test.dart` compiles cleanly (`dart analyze` = 0 issues), but `serverpod_test` v4.2.0 embedded Postgres raises `Another process is using the local database` during `TestServerpod.start`. Works with Docker Postgres or live server verification. |

## Issues Caught & Fixed During QA
1. **Concurrent `SeedService` race (`23505` duplicate slug on first parallel load)** → Fixed with `_seedingInFlight` lock in `seed_service.dart` + friendlier error mapping in `app_controller.dart`.
2. **`Uri.base.origin` threw on non-web tests** → Fixed with `_safeOrigin()` in `web_helpers.dart` (caught by `flutter test`).
3. **Mobile profile header overlap & mid-word wrapping** → Made `workspace_screen.dart` profile header and pending club approval rows stack cleanly on `< 560px` viewports.
4. **Mobile Check-in row squeeze** → Replaced cramped `ListTile(trailing: ...)` with responsive stacked `Card` + `Wrap` in `checkin_screen.dart`.
5. **Mobile Events Feed header clipping** → Converted `Row` to `Wrap` in `events_screen.dart`.
6. **Singular/plural grammar & placeholder truncation** → Fixed `"1 Interest Form"` in `recruitment_screen.dart`, shortened search/check-in placeholders.
7. **Seeded Club Lead RSVP consistency** → Added `EventRsvp` for `lead@campus.edu` on `event1`.
