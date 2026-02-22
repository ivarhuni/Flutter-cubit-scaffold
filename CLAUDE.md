# CLAUDE.md - Project Instructions for Claude

## Project Summary

Flutter quickstart template with Cubit state management, Chopper API client, and i18n support. Uses JSONPlaceholder as a demo API.

## Tech Stack

| Layer | Package |
|-------|---------|
| State Management | flutter_bloc / Cubit |
| Networking | Chopper (code-gen HTTP client) |
| Serialization | json_serializable / json_annotation |
| DI | get_it |
| Routing | go_router |
| i18n | flutter_localizations + intl (ARB files) |
| Testing | bloc_test, mocktail |

## Architecture

Feature-first clean architecture:
- `lib/core/` - shared infrastructure (API client, DI, router, theme)
- `lib/features/<name>/cubit/` - Cubit + State
- `lib/features/<name>/data/` - repository, API service, models
- `lib/features/<name>/presentation/` - pages and widgets
- `lib/l10n/` - ARB localization files

## Key Commands

```bash
make setup          # Install deps + run code generation
make generate       # Regenerate .g.dart and .chopper.dart files
make run            # Run the app
make test           # Run all tests
make lint           # Run flutter analyze
make format         # Format all Dart code
make check          # Format + lint + test
```

## Conventions

- States use `Equatable` with `copyWith` and a status enum (`initial`, `loading`, `success`, `failure`)
- Cubits are registered as factories in get_it; services/repos as lazy singletons
- All user-facing strings must use `AppLocalizations` (never hardcode)
- English ARB (`app_en.arb`) is the template; always include `@description` metadata
- Chopper services are abstract classes with `@ChopperApi` annotation
- After editing annotated files, run `make generate`

## Adding a New Feature

1. Create `lib/features/<name>/` with `cubit/`, `data/`, `presentation/` subdirs
2. Define model in `data/models/` with `@JsonSerializable()`
3. Create Chopper service in `data/` with `@ChopperApi`
4. Create repository in `data/` wrapping the service
5. Create Cubit + State in `cubit/`
6. Create page in `presentation/`
7. Register service, repository, and cubit in `lib/core/di/injection.dart`
8. Add route in `lib/core/router/app_router.dart`
9. Add localization strings in `lib/l10n/app_en.arb` (and other ARB files)
10. Run `make generate` to produce generated code
11. Write tests in `test/features/<name>/`

## Testing Patterns

- Cubits: `blocTest<MyCubit, MyState>(...)` with mocked repository
- Repositories: mock the Chopper service, verify model mapping
- Widgets: provide mock Cubit via `BlocProvider.value`, verify rendered output
