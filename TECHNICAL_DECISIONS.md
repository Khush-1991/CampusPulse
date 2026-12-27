# Technical Decisions — CampusPulse

## TD-001: Preserve Existing Workspace & Starter `Idea` Migration
- **Status:** Accepted
- Kept `hello_serverpod_client`, `hello_serverpod_server`, `hello_serverpod_flutter` workspace structure, Serverpod `4.2.0`, and starter `Idea` model + migration `20261219112425389` intact so existing migration history never breaks.

## TD-002: Do Not Modify Global Shell Configuration
- **Status:** Accepted
- Invoked `flutter`, `dart`, `serverpod`, and `scloud` with inline `PATH` rather than editing `~/.zshrc` without user approval.

## TD-003: Use Serverpod 4.2.0 Embedded PostgreSQL Locally
- **Status:** Accepted (verified working!)
- Avoided requiring Docker/Homebrew installation; `dart bin/main.dart --apply-migrations` starts embedded PostgreSQL 16.13 on port `8090` and automatically applies migrations.

## TD-004: Custom Session Auth + Server-Side RBAC
- **Status:** Accepted
- Implemented `CampusUser`, safe `UserProfile` DTO (never exposes `passwordHash`/`passwordSalt`), `UserSession` expiring DB tokens, iterative salted SHA-256 hashing (`crypto`), constant-time verification, and strict server-side guards (`requireUser`, `requireClubAccess`, `requireAdmin`). Added `auth.demoLogin` strictly for 1-click hackathon judging of all 3 roles.

## TD-005: Concurrency-Safe Idempotent Seeding
- **Status:** Accepted (after Browser QA caught `23505` race!)
- Added an in-process `_seedingInFlight` lock in `SeedService.ensureSeeded` so concurrent initial requests (`stats`, `club.list`, `event.list`) await a single seeding pass instead of colliding on unique constraints.

## TD-006: Safe Web Origin Helper
- **Status:** Accepted (after `flutter test` caught `Bad state` on non-web!)
- Added `_safeOrigin()` in `lib/utils/web_helpers.dart` so WhatsApp share cards and QR deep links work on web, mobile, desktop, and unit tests.

## TD-007: Gitignore Runtime Secrets & Build Output
- **Status:** Accepted
- Added `hello_serverpod_server/config/passwords.yaml`, `.serverpod/`, and `web/app/` to `.gitignore` so local credentials and ephemeral DB data are never committed.
