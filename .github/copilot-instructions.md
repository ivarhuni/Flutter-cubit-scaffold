# GitHub Copilot Instructions

## Project Context

This is a Flutter application template using:
- **Cubit** (flutter_bloc) for state management
- **Chopper** for HTTP API calls with code generation
- **i18n** via Flutter's built-in localization with ARB files
- **get_it** for dependency injection
- **go_router** for navigation

## Architecture

Feature-first structure under `lib/features/<name>/`:
- `cubit/` - Cubit class + immutable State class (Equatable)
- `data/` - Repository, Chopper API service, JSON models
- `presentation/` - Pages and widget components

Shared code lives in `lib/core/` (API client, DI setup, routing, theme).

## Code Style Preferences

- Always use `const` constructors when possible
- Single quotes for strings
- `super.key` in widget constructors (not `Key? key`)
- Trailing commas in argument lists
- States are immutable: use `copyWith` pattern
- Status enums: `initial`, `loading`, `success`, `failure`
- All UI strings must use `AppLocalizations.of(context)` (never hardcode strings)

## When Generating Code

### New Cubit
```dart
class FeatureCubit extends Cubit<FeatureState> {
  final FeatureRepository _repository;
  FeatureCubit(this._repository) : super(const FeatureState());
}
```

### New State
```dart
class FeatureState extends Equatable {
  final FeatureStatus status;
  // ... fields
  const FeatureState({this.status = FeatureStatus.initial});
  FeatureState copyWith({FeatureStatus? status}) => FeatureState(status: status ?? this.status);
  @override
  List<Object?> get props => [status];
}
```

### New Chopper Service
```dart
@ChopperApi(baseUrl: '/endpoint')
abstract class FeatureApiService extends ChopperService {
  static FeatureApiService create([ChopperClient? client]) => _$FeatureApiService(client);
  @Get()
  Future<Response<List<dynamic>>> getItems();
}
```

### New Model
```dart
@JsonSerializable()
class MyModel extends Equatable {
  final int id;
  const MyModel({required this.id});
  factory MyModel.fromJson(Map<String, dynamic> json) => _$MyModelFromJson(json);
  Map<String, dynamic> toJson() => _$MyModelToJson(this);
  @override
  List<Object?> get props => [id];
}
```

## Registration

Always register new services in `lib/core/di/injection.dart` and add routes in `lib/core/router/app_router.dart`.

## Testing

Use `bloc_test` for Cubits, `mocktail` for mocking. Tests live in `test/features/<name>/`.
