# Flutter Quickstart with AI

A production-ready Flutter starter template with **Cubit** state management, **Chopper** API client, and **i18n** internationalization — plus built-in support for AI coding assistants.

Clone it, set up, and start building immediately.

## What's Included

| Category | Tool | Purpose |
|----------|------|---------|
| State Management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) (Cubit) | Lightweight, testable state management |
| Networking | [Chopper](https://pub.dev/packages/chopper) | Type-safe HTTP client with code generation |
| Serialization | [json_serializable](https://pub.dev/packages/json_serializable) | JSON model code generation |
| DI | [get_it](https://pub.dev/packages/get_it) | Service locator for dependency injection |
| Routing | [go_router](https://pub.dev/packages/go_router) | Declarative routing with deep link support |
| i18n | Flutter Localizations + ARB | Built-in internationalization (EN, ES) |
| Testing | [bloc_test](https://pub.dev/packages/bloc_test) + [mocktail](https://pub.dev/packages/mocktail) | Cubit testing with mocks |

### AI Assistant Support

Pre-configured for the most popular AI coding tools:

| File | Assistant | Purpose |
|------|-----------|---------|
| `.cursorrules` | Cursor | Project context, architecture, and coding conventions |
| `.cursorignore` | Cursor | Files to exclude from AI context |
| `.github/copilot-instructions.md` | GitHub Copilot | Code generation patterns and style guide |
| `CLAUDE.md` | Claude / Claude Code | Project summary, commands, and workflows |
| `.claude/settings.json` | Claude Code | Permissions for shell commands |

## Quick Start

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.24+)
- A target platform set up (iOS Simulator, Android Emulator, Chrome, etc.)

### Setup

```bash
# 1. Clone the repository
git clone <this-repo-url> my_app
cd my_app

# 2. Generate platform directories (Android, iOS, Web, etc.)
flutter create . --org com.example

# 3. Install dependencies and run code generation
make setup

# 4. Run the app
make run
```

That's it. The app fetches posts from [JSONPlaceholder](https://jsonplaceholder.typicode.com) and displays them in a Material 3 interface.

### Rename the Project

After cloning, update the project name:

1. Change `name:` in `pubspec.yaml`
2. Update `--org` when running `flutter create .`
3. Find-and-replace `flutter_quickstart` with your package name in all imports

## Project Structure

```
lib/
├── main.dart                       # Entry point
├── app.dart                        # MaterialApp configuration
├── core/
│   ├── api/
│   │   └── api_client.dart         # Chopper client setup
│   ├── di/
│   │   └── injection.dart          # get_it service registration
│   ├── router/
│   │   └── app_router.dart         # go_router configuration
│   └── theme/
│       └── app_theme.dart          # Material 3 light/dark themes
├── features/
│   └── home/
│       ├── cubit/
│       │   ├── home_cubit.dart     # Business logic
│       │   └── home_state.dart     # Immutable state with Equatable
│       ├── data/
│       │   ├── models/
│       │   │   ├── post.dart       # Data model (json_serializable)
│       │   │   └── post.g.dart     # Generated JSON mapping
│       │   ├── post_api_service.dart      # Chopper API definition
│       │   ├── post_api_service.chopper.dart  # Generated HTTP code
│       │   └── post_repository.dart       # Repository layer
│       └── presentation/
│           ├── home_page.dart      # Main page with BlocBuilder
│           └── widgets/
│               └── post_card.dart  # Reusable card widget
└── l10n/
    ├── app_en.arb                  # English translations
    └── app_es.arb                  # Spanish translations
```

## Available Commands

All commands are available through the Makefile:

| Command | Description |
|---------|-------------|
| `make setup` | Install deps + run code generation |
| `make generate` | Regenerate `.g.dart` and `.chopper.dart` files |
| `make watch` | Watch mode — auto-regenerate on file changes |
| `make platforms` | Generate platform directories (Android, iOS, etc.) |
| `make run` | Run the app |
| `make test` | Run all tests |
| `make lint` | Run `flutter analyze` |
| `make format` | Format all Dart code |
| `make check` | Format + lint + test (pre-commit check) |
| `make clean` | Clean build artifacts |

## Adding a New Feature

1. **Create the feature directory:**
   ```
   lib/features/your_feature/
   ├── cubit/
   ├── data/
   │   └── models/
   └── presentation/
       └── widgets/
   ```

2. **Define your model** in `data/models/` with `@JsonSerializable()`

3. **Create a Chopper service** in `data/` with `@ChopperApi`

4. **Create a repository** that wraps the service and maps responses

5. **Create Cubit + State** in `cubit/`

6. **Build the UI** in `presentation/`

7. **Register dependencies** in `lib/core/di/injection.dart`

8. **Add the route** in `lib/core/router/app_router.dart`

9. **Add localized strings** in `lib/l10n/app_en.arb` (and other locales)

10. **Regenerate code:** `make generate`

11. **Write tests** in `test/features/your_feature/`

## Code Generation

This project uses `build_runner` for two generators:

- **json_serializable** — generates `fromJson`/`toJson` for model classes
- **chopper_generator** — generates HTTP client implementations

After modifying any file with `@JsonSerializable` or `@ChopperApi` annotations:

```bash
make generate
```

For continuous regeneration during development:

```bash
make watch
```

## Testing

```bash
# Run all tests
make test

# Run a specific test file
flutter test test/features/home/cubit/home_cubit_test.dart
```

### Testing Patterns

- **Cubits**: Use `blocTest` from `bloc_test` with mocked repositories (mocktail)
- **Repositories**: Mock Chopper services, verify model mapping
- **Widgets**: Provide mock Cubits via `BlocProvider.value`

## Localization

Translations are stored as ARB files in `lib/l10n/`:

- `app_en.arb` — English (template file)
- `app_es.arb` — Spanish

To add a new language, create `app_<locale>.arb` and add the locale to the `supportedLocales` list (auto-detected by Flutter).

Access strings in widgets:

```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

final l10n = AppLocalizations.of(context);
Text(l10n.postsTitle);
```

## License

MIT
