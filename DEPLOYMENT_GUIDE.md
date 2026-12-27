# Deployment & Demo Guide — CampusPulse

> **Note:** Production deployment is a **RED** action and requires explicit project owner approval before executing.

## Live Production Deployment (Verified)

- **Platform:** Serverpod Cloud (`starter` plan, PostgreSQL enabled)
- **Project ID:** `campuspulse-khush` (owner: Khush vyas)
- **Web App:** https://campuspulse-khush.serverpod.space/
- **API:** https://campuspulse-khush.api.serverpod.space/
- **Insights:** https://campuspulse-khush.insights.serverpod.space/
- **Deployed Commit:** `9383077` (`Build CampusPulse college club & student activity hub`)

## Local Run Instructions (Zero Docker Required)

```bash
export PATH="$HOME/development/flutter/bin:$HOME/.pub-cache/bin:$PATH"
cd "/Users/khushvyas/Documents/project 404/ServerPod-Hackathon"

# 1. Build the Flutter Web app into the server's static web/app directory
cd hello_serverpod_flutter
flutter build web --base-href / --output ../hello_serverpod_server/web/app

# 2. Start Serverpod + embedded PostgreSQL + apply migrations
cd ../hello_serverpod_server
dart bin/main.dart --apply-migrations
```

Then open **http://localhost:8082** in your browser.

### Seeded Demo Accounts (Created Automatically on First Request)
| Role | Email | Password | What It Unlocks |
| :--- | :--- | :--- | :--- |
| **Student** | `student@campus.edu` | `campus123` | 1-Click RSVP, Followed Clubs, Verified Attendance Record |
| **Club Lead** | `lead@campus.edu` | `campus123` | Manage **CodeCraft Society**, Post Event + QR, Edit Recruitment, Export CSV, **Senior-to-Junior Handoff Vault** |
| **Council Admin** | `admin@campus.edu` | `campus123` | Approve/Reject pending clubs (`GreenRoots Sustainability`), Campus Analytics, manage all clubs & events |

*(You can also sign in with 1 click using the Demo Role cards on the **Workspace** tab or Sign In modal.)*

## Serverpod Cloud Deployment (Requires Explicit Approval)

1. Confirm target project ID in `hello_serverpod_server/scloud.yaml` (currently `"harshabcd9"`).
2. Ensure Flutter Web is built into `hello_serverpod_server/web/app/` (and note `.scloudignore` doesn't exclude `web/app/` — verify before deploying!).
3. Ensure `migrations/20261227132147397` is committed so Cloud applies the new schema automatically.
4. Set `SERVERPOD_CLOUD_TOKEN` securely (or use existing authenticated `scloud` session) — **never commit tokens**.
5. Run with owner approval:
   ```bash
   export PATH="$HOME/development/flutter/bin:$HOME/.pub-cache/bin:$PATH"
   cd hello_serverpod_server
   scloud deploy
   ```

## Hackathon 3-Minute Demo Flow

1. **Problem (20s):** Colleges suffer from app fatigue, scattered WhatsApp/Instagram event posts, missed club recruitment deadlines, slow paper check-ins, and lost club knowledge when seniors graduate.
2. **Events Feed & 1-Click RSVP (35s):** Show the hero banner, live PostgreSQL KPI counters, filter by `This Week` / `Tech`, copy a WhatsApp invite card, and open the Google Calendar sync button.
3. **Club Directory & Recruitment Hub (35s):** Search clubs, open `CodeCraft Society` or `Cadence Collective` to show direct WhatsApp/Instagram/Discord links, then jump to **Recruitment Hub** to show live `Open` / `Auditions` / `Interest Form` / `Closed` statuses with deadline countdowns.
4. **Fast QR Check-in & CSV Export (35s):** Open **Check-in**, tap **QR / CSV** on `Flutter + Serverpod Lightning Jam` to reveal the scannable QR code (`?checkin=CODE26`), enter `CODE26` for 1-tap attendance verification, and copy the RFC-4180 attendance CSV.
5. **3-Tier RBAC & Senior-to-Junior Handoff Vault (45s):** Open **Workspace**, click **Club Lead** → show posting a new event with auto-generated QR code + **Handoff Vault** (rosters, past event post-mortem, handover checklist). Switch to **Council Admin** → approve the pending `GreenRoots Sustainability` club and watch the live `Approved Clubs` KPI increment!
6. **Close (10s):** Lightweight Web/PWA, zero forced download, full-stack Dart/Flutter + Serverpod 4.2.0 + PostgreSQL, ready for Serverpod Cloud.
