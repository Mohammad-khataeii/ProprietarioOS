# ProprietarioOS / CasaAdmin Torino

Italy-first landlord administration app for small landlords, student housing operators, and micro property managers starting in Torino.

## Product focus

CasaAdmin Torino is built for:

- property and unit oversight
- tenant records and document tracking
- maintenance tickets and contractor coordination
- deposit disputes and move-out evidence
- costs, rent/payment issues, and accountant summaries
- PEC and raccomandata A/R draft workflows

This is not a listing app, Airbnb clone, or generic CRM.

## Tech stack

- Flutter
- Dart
- Material 3
- `flutter_riverpod`
- `go_router`
- `intl`
- `uuid`
- `supabase_flutter`

## Backend modes

- `mock`: seeded Torino demo data, fully usable for local development
- `supabase`: production repository path with real backend configuration

Environment variables are provided through `--dart-define`:

- `CASAADMIN_BACKEND_MODE`
- `CASAADMIN_FLAVOR`
- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`

`SUPABASE_ANON_KEY` is safe for Flutter clients.

`SERVICE_ROLE_KEY` must never be used in Flutter.

## Run locally

Install dependencies:

```bash
/usr/local/share/flutter/bin/flutter pub get
```

Mock mode on web:

```bash
/usr/local/share/flutter/bin/flutter run -d chrome \
  --dart-define=CASAADMIN_BACKEND_MODE=mock \
  --dart-define=CASAADMIN_FLAVOR=dev
```

Mock mode on iOS:

```bash
/usr/local/share/flutter/bin/flutter run -d ios \
  --dart-define=CASAADMIN_BACKEND_MODE=mock \
  --dart-define=CASAADMIN_FLAVOR=dev
```

Mock mode on Android:

```bash
/usr/local/share/flutter/bin/flutter run -d android \
  --dart-define=CASAADMIN_BACKEND_MODE=mock \
  --dart-define=CASAADMIN_FLAVOR=dev
```

Supabase mode example:

```bash
/usr/local/share/flutter/bin/flutter run -d chrome \
  --dart-define=CASAADMIN_BACKEND_MODE=supabase \
  --dart-define=CASAADMIN_FLAVOR=staging \
  --dart-define=SUPABASE_URL=your-url \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

## Quality checks

```bash
/usr/local/share/flutter/bin/flutter analyze
/usr/local/share/flutter/bin/flutter test
```

## Current limitations

- file upload is not connected yet
- assistant drafts are mock-generated in mock mode
- Supabase assistant generation must move through Edge Functions later
- some create/add flows still use metadata-only or coming-soon actions
- tenant portal and contractor portal are not enabled yet

## Repo docs

- [Runbook](docs/runbook.md)
- [Backend roadmap](docs/backend_roadmap.md)
- [Supabase schema](docs/supabase_schema.md)
- [Security model](docs/security_model.md)
