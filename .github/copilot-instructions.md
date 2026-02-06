# Copilot instructions

## Project overview

- Flutter app with a small feature-based layout under [lib/features](../lib/features).
- App entry point is [lib/main.dart](../lib/main.dart) which bootstraps `MaterialApp.router` with `AppRouter`.

## Routing (AutoRoute)

- Routes are declared in [lib/app/app_router/app_router.dart](../lib/app/app_router/app_router.dart) via `@AutoRouterConfig()`.
- The generated file [lib/app/app_router/app_router.gr.dart](../lib/app/app_router/app_router.gr.dart) is codegen output; do not edit by hand.
- Screens are annotated with `@RoutePage()` (see [lib/features/splash_feature/presentation/splash_screen.dart](../lib/features/splash_feature/presentation/splash_screen.dart)).
- Navigation uses `context.router` (example: `replace(RegistrationRoute())` in the splash screen).

## Feature structure

- Features are grouped by folder (e.g. [lib/features/login_feature](../lib/features/login_feature), [lib/features/registration_feature](../lib/features/registration_feature), [lib/features/splash_feature](../lib/features/splash_feature)).
- UI is placed under `presentation/` (see [lib/features/login_feature/presentation/login_screen.dart](../lib/features/login_feature/presentation/login_screen.dart)).
- Some features have empty `data/` and `domain/` directories (currently only splash), indicating a planned layered structure.

## Assets and UI conventions

- App assets are declared in [pubspec.yaml](../pubspec.yaml) under `flutter/assets` and loaded via `Image.asset` in the splash screen.
- UI uses `gap` for spacing and `google_fonts` for typography (see splash screen).

## Codegen workflow

- Route definitions require AutoRoute code generation (see `build_runner` and `auto_route_generator` in [pubspec.yaml](../pubspec.yaml)).
- When routes change, regenerate the router output rather than editing the `.gr.dart` file directly.
