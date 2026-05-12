# Runbook

## Local development

Install packages:

```bash
/usr/local/share/flutter/bin/flutter pub get
```

Run analyzer:

```bash
/usr/local/share/flutter/bin/flutter analyze
```

Run tests:

```bash
/usr/local/share/flutter/bin/flutter test
```

## Mock mode

```bash
/usr/local/share/flutter/bin/flutter run -d chrome \
  --dart-define=CASAADMIN_BACKEND_MODE=mock \
  --dart-define=CASAADMIN_FLAVOR=dev
```

## Supabase mode

```bash
/usr/local/share/flutter/bin/flutter run -d chrome \
  --dart-define=CASAADMIN_BACKEND_MODE=supabase \
  --dart-define=CASAADMIN_FLAVOR=staging \
  --dart-define=SUPABASE_URL=your-url \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

## Expected behavior

- mock mode runs without Supabase keys
- supabase mode must fail clearly if config is missing
- repository switching is handled through Riverpod providers

## QA checklist

- create a ticket
- update ticket status
- open invalid detail routes and confirm not-found handling
- generate assistant drafts
- verify dashboard counters change with repository state
