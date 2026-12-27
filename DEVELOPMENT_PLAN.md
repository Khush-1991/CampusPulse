# Development Plan — CampusPulse

> **Status:** MVP complete, locally verified end-to-end against live Serverpod 4.2.0 + embedded PostgreSQL + Flutter Web! Ready for owner review and optional Serverpod Cloud deployment (RED approval required).

## 1. Project Overview

**CampusPulse** is a lightweight, mobile-friendly **College Club & Student Activity Hub (Web/PWA)** built to solve the pain points students experience with fragmented WhatsApp groups and clunky legacy portals (inspired by Penn Clubs, InstiApp, and IIT/IIIT Club Portals).

- **Repository:** `https://github.com/CodArtist/ServerPod-Hackathon.git`
- **Local Path:** `/Users/khushvyas/Documents/project 404/ServerPod-Hackathon`
- **Branch:** `main`
- **Stack:** Flutter `3.50.4`, Dart `3.14.4`, Serverpod `4.2.0`, Serverpod Flutter Client, PostgreSQL (embedded locally; managed on Serverpod Cloud), Google Fonts, `qr_flutter`, `url_launcher`, `crypto`.

## 2. Architecture

```text
ServerPod-Hackathon/
├── hello_serverpod_client/         # Generated Serverpod 4.2.0 client SDK
├── hello_serverpod_server/
│   ├── lib/src/models/             # 14 .spy.yaml models & DTOs (+ original Idea model)
│   ├── lib/src/services/
│   │   ├── auth_helper.dart        # Salted SHA-256 hashing, DB session tokens, RBAC guards
│   │   └── seed_service.dart       # Concurrency-safe idempotent demo seeding
│   ├── lib/src/endpoints/
│   │   ├── auth_endpoint.dart      # register, login, demoLogin, me, logout
│   │   ├── club_endpoint.dart      # list, getById, create, updateRecruitment, updateSocials, setApproval, bookmarks
│   │   ├── event_endpoint.dart     # list, create, toggleRsvp, checkIn, attendees, exportAttendeesCsv, stats, delete
│   │   └── handoff_endpoint.dart   # Private Senior-to-Junior Handoff Vault CRUD
│   ├── migrations/
│   │   ├── 20261219112425389/      # Starter Idea + system tables
│   │   └── 20261227132147397/      # CampusPulse full schema (8 new tables + unique indexes)
│   └── web/app/                    # Compiled Flutter Web production bundle (gitignored)
└── hello_serverpod_flutter/
    ├── lib/main.dart               # Responsive shell (Sidebar Rail + Mobile Bottom Nav)
    ├── lib/theme/campus_theme.dart # Design tokens, Plus Jakarta Sans + Inter + JetBrains Mono
    ├── lib/state/app_controller.dart
    ├── lib/utils/web_helpers.dart  # Google Calendar links, WhatsApp share cards, safe origin helper
    ├── lib/screens/                # Events, Clubs, Recruitment, Check-in, Workspace
    ├── lib/widgets/                # EventCard, ClubDetailDialog, EventQrDialog, CommonWidgets
    └── web/                        # PWA manifest & Open Graph tags for WhatsApp previews
```

## 3. Completed Milestones

- [x] **Phase A — Foundation:** Environment audited (macOS `27.2.1` arm64, Flutter `3.50.4`, Dart `3.14.4`, Serverpod `4.2.0`, `scloud` `1.7.0`). Flutter Web platform enabled (`flutter create . --platforms web`).
- [x] **Phase B — Architecture & Backend:** 14 `.spy.yaml` models/DTOs, 4 new endpoints + preserved `IdeaEndpoint`, salted SHA-256 auth & DB sessions, RBAC guards, concurrency-safe `SeedService`, generated client SDK, and committed migration `20261227132147397`.
- [x] **Phase C — Frontend UI/UX:** Responsive light/dark CampusPulse web app with 5 core views, real QR codes (`qr_flutter`), Google Calendar sync, WhatsApp share messages, loading/empty/error states, and mobile layout fixes.
- [x] **Phase D — Full Integration:** All screens wired directly to live Serverpod PostgreSQL endpoints (no fake frontend-only data).
- [x] **Phase E — Quality Assurance:** `dart format`, `dart analyze` (0 issues), `flutter test` (4/4 pass), `flutter build web` (pass, WASM dry run pass), and live Browser QA across mobile & desktop viewports.
- [ ] **Phase F — Production Deployment (Pending RED Approval):** Verify Serverpod Cloud target project ID (`harshabcd9` vs new unique ID) and deploy only after explicit user authorization.

## 4. Remaining Optional Enhancements

- Serverpod `serverpod_test` runner currently reports an upstream embedded-Postgres lock issue on `dart test` when launching `TestServerpod` (documented in `TEST_REPORT.md`); all endpoints were verified live over HTTP against real embedded PostgreSQL.
- Add real file upload support using `ServerpodCloudStorage` for event posters / handoff PDFs.
- Configure college-domain email verification / OAuth before public campus rollout.
