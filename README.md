# HabitTrack — Full-Stack Habit Tracker (Flutter + Serverpod + PostgreSQL)

HabitTrack is a complete, multi-user Habit Tracker application built with **Flutter**, **Serverpod 4.2.0**, **PostgreSQL**, and **Docker Compose**. Every screen in the Flutter app connects directly to typed Serverpod endpoints backed by PostgreSQL, with secure Argon2/salted password authentication, JWT session management, schedule-aware streak calculations, calendar history, analytics reports, and configurable reminders.

---

## Features

- **Authentication & Multi-User Isolation**
  - Registration, login, logout, and persistent session management via Serverpod `serverpod_auth_idp` + `serverpod_auth_core` (Argon2 password hashing + JWT tokens).
  - Strict backend ownership enforcement so each user can only access and modify their own profile, habits, completions, and reminders.
- **Habit Management**
  - Create, edit, pause/activate, and delete habits.
  - Configure habit name, description, category (`Health`, `Fitness`, `Education`, `Productivity`, `Personal Development`, `Lifestyle`, `Other`), icon, color swatch, start date, daily target count + unit label, and schedule.
- **Flexible Frequencies**
  - **Daily**
  - **Weekly** (1x/week)
  - **Selected Weekdays** (choose any subset of Mon–Sun)
  - **Custom Weekly Target** (1–7 times per week)
- **Daily Habit Tracking & Duplicate Prevention**
  - Mark habits completed, increment multi-count habits, undo completions, and attach daily reflection notes.
  - Enforced unique `(habitId, completedDate)` constraint at both the endpoint and PostgreSQL index level (`habit_completion_unique_idx`).
- **Schedule-Aware Streak Management**
  - Tracks current streak, longest streak, total completed days, missed days, and completion percentage.
  - Weekly, custom-weekly, and selected-weekday habits do **not** break streaks on unscheduled days.
- **Calendar, Analytics & Dashboard**
  - Live Home Dashboard with daily completion ring, KPI cards, weekly bar chart, today's checklist, due reminder banner, and recent activity.
  - Daily, Weekly, and Monthly progress views, interactive Habit Calendar with historical day inspection, and Statistics & Reports (category breakdown & habit leaderboard).
- **Reminders & Local Notifications**
  - Per-habit reminder times, enable/disable toggles, custom reminder messages, and global notification preferences in Profile & Settings.
  - Local notification scheduling via `flutter_local_notifications` + in-app reminder banners.

---

## Technology Stack

- **Frontend:** Flutter `3.50.4` (Dart `3.14.4`), Material 3, `google_fonts`, `flutter_local_notifications`
- **Backend:** Serverpod `4.2.0` (`serverpod`, `serverpod_auth_idp_server`, `serverpod_cloud_storage`)
- **API Communication:** Serverpod generated typed client (`habit_tracker_client`)
- **Database:** PostgreSQL 16 (`ghcr.io/serverpod/postgres:16`)
- **Infrastructure:** Docker Compose

---

## Folder Structure

```text
HabitTrack/
├── README.md
└── habit_tracker/
    ├── pubspec.yaml                       # Dart pub workspace & dependency overrides
    ├── habit_tracker_server/              # Serverpod backend
    │   ├── bin/main.dart
    │   ├── config/
    │   │   ├── development.yaml           # API: 8070, Insights: 8071, Web: 8072, DB: 8290
    │   │   ├── test.yaml                  # Embedded test PostgreSQL config
    │   │   └── passwords.yaml             # Local secrets & peppers
    │   ├── docker-compose.yaml            # Isolated Postgres & Redis containers
    │   ├── lib/
    │   │   ├── server.dart                # Serverpod bootstrap & auth configuration
    │   │   └── src/
    │   │       ├── auth/                  # Auth setup, EmailIdp & JWT refresh endpoints
    │   │       ├── endpoints/             # habit_auth, profile, habit, completion, dashboard, reminder
    │   │       ├── models/                # .spy.yaml database tables & DTOs
    │   │       ├── services/              # Schedule, streak, validation & analytics services
    │   │       └── generated/             # Generated protocol & endpoints
    │   ├── migrations/                    # Serverpod SQL migrations
    │   └── test/                          # Unit & integration tests
    ├── habit_tracker_client/              # Generated Serverpod client library
    └── habit_tracker_flutter/             # Flutter frontend application
        ├── assets/config.json             # Points to http://localhost:8070
        ├── android/                       # Android notification permissions & manifest
        ├── ios/                           # iOS runner configuration
        ├── lib/
        │   ├── main.dart
        │   ├── client.dart
        │   ├── theme/app_theme.dart
        │   ├── state/habit_app_controller.dart
        │   ├── services/reminder_notification_service.dart
        │   ├── utils/date_utils_helper.dart
        │   ├── widgets/                   # HabitCard, ProgressCharts, NoteDialog, StateViews
        │   └── screens/                   # All 14 application screens + MainShell & ProgressHub
        └── test/widget_test.dart          # Flutter widget tests
```

---

## Prerequisites

- **Dart SDK:** `>=3.12.2` (verified with `3.14.4`)
- **Flutter SDK:** `>=3.44.4` (verified with `3.50.4`)
- **Serverpod CLI:** `4.2.0` (`dart pub global activate serverpod_cli 4.2.0`)
- **Docker & Docker Compose:** Running Docker Desktop / Docker Engine

---

## Installation Instructions

1. Clone the repository and enter the workspace:
   ```bash
   git clone https://github.com/divyamjain842-debug/HaitTrack.git
   cd HaitTrack/habit_tracker
   ```
2. Install workspace dependencies:
   ```bash
   dart pub get
   ```
   *(Note: The root `pubspec.yaml` pins `postgres: 3.8.0` for compatibility with `serverpod_database 4.2.0`.)*

---

## Docker Setup

`habit_tracker_server/docker-compose.yaml` configures isolated containers and ports so it does not conflict with other local Serverpod instances:

- **PostgreSQL (dev):** container `habit_tracker_postgres`, host port `8290` -> `5432`
- **Redis (dev):** container `habit_tracker_redis`, host port `8291` -> `6379`
- **PostgreSQL (test):** container `habit_tracker_postgres_test`, host port `9290` -> `5432`

Start PostgreSQL using Docker Compose:

```bash
cd habit_tracker_server
docker compose up -d postgres
```

Verify the container is running:

```bash
docker ps
```

---

## Database Migration Commands

Generate Serverpod protocol/client code and create a migration after editing `.spy.yaml` files:

```bash
cd habit_tracker_server
serverpod generate
serverpod create-migration
```

Apply pending database migrations to the Docker PostgreSQL database:

```bash
cd habit_tracker_server
dart run bin/main.dart --apply-migrations --role maintenance
```

---

## Server Startup Commands

Start the Serverpod backend (and apply any pending migrations on boot):

```bash
cd habit_tracker_server
dart run bin/main.dart --apply-migrations
```

Configured local endpoints:
- **API Server:** `http://localhost:8070`
- **Insights Server:** `http://localhost:8071`
- **Web Server:** `http://localhost:8072`

---

## Flutter Startup Commands

Ensure `habit_tracker_flutter/assets/config.json` contains:

```json
{
    "apiUrl": "http://localhost:8070"
}
```

Launch the Flutter app:

```bash
cd habit_tracker_flutter
flutter run -d chrome
```

Or build the Flutter Web bundle and serve it directly from Serverpod (`http://localhost:8072`):

```bash
cd habit_tracker_server
serverpod run flutter_build
```

### Notification Permissions Setup (Reminders)

- **Android:** `android/app/src/main/AndroidManifest.xml` already declares `POST_NOTIFICATIONS`, `SCHEDULE_EXACT_ALARM`, `RECEIVE_BOOT_COMPLETED`, and the `flutter_local_notifications` broadcast receivers. On Android 13+, tap **Enable** under *Profile & Settings → Device Notification Permission* to grant runtime notification permission.
- **iOS / macOS:** Open *Profile & Settings* and tap **Enable** to trigger the system alert/badge/sound permission prompt.
- **Web / Desktop:** Reminders sync to PostgreSQL and trigger in-app reminder banners on the Home Dashboard when due.

---

## Testing Instructions

### 1. Static Analysis

```bash
cd habit_tracker_server
dart analyze .

cd ../habit_tracker_client
dart analyze .

cd ../habit_tracker_flutter
flutter analyze .
```

### 2. Backend Unit & Integration Tests

```bash
cd habit_tracker_server
dart test
```

Includes:
- `test/unit/habit_schedule_service_test.dart`: Daily, selected-weekdays, weekly, and custom-weekly streak & missed-day calculations.
- `test/integration/habit_tracker_integration_test.dart`: Registration, login, profile updates, habit CRUD, daily completion tracking, duplicate completion prevention, daily notes, calendar history, reminders, and strict multi-user authorization isolation.

### 3. Flutter Widget Tests

```bash
cd habit_tracker_flutter
flutter test
```
