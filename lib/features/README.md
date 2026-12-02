# Features

Each feature lives in its own folder under `lib/features/<feature_name>/`
and follows Clean Architecture with three layers.

```
features/<feature_name>/
├── data/
│   ├── datasources/    # Remote (Dio) data sources; throw exceptions
│   ├── models/         # DTOs with fromJson/toJson; map to domain entities
│   └── repositories/   # Repository implementations; return Either<Failure, T>
├── domain/
│   ├── entities/       # Pure, immutable business objects (Equatable)
│   ├── repositories/   # Abstract repository contracts
│   └── usecases/       # One business action per class
└── presentation/
    ├── bloc/           # Bloc/Cubit, events and immutable states (copyWith / Equatable)
    ├── pages/          # Screens
    └── widgets/        # Feature-specific widgets built from DLS components
```

## Dependency rule

`presentation` → `domain` ← `data`

- `domain` depends on nothing outside itself (no Flutter, no Dio).
- `data` implements the contracts defined in `domain`.
- `presentation` talks only to `domain` use cases, never to `data` directly.

## Rules

- No business logic in pages or widgets. It belongs in use cases and Blocs/Cubits.
- Dispose every controller, timer and stream subscription.
- Never hardcode values. Use DLS tokens from `core/dls` and constants from `core/constants`.
- Register the feature's dependencies with `get_it` in `core/di`.
- Register the feature's routes in `core/navigation`, the single source of truth for navigation.
