# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Run the app
flutter run

# Generate code (routes, etc.) — required after adding/modifying @RoutePage screens or @AutoRouterConfig
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode for development (auto-regenerates on file changes)
flutter pub run build_runner watch --delete-conflicting-outputs

# Lint / static analysis
flutter analyze

# Tests
flutter test
flutter test test/widget_test.dart   # single test file

# Build
flutter build apk        # Android
flutter build ios        # iOS
```

## Architecture

**Navigation**: Uses [auto_route](https://pub.dev/packages/auto_route) with code generation.
- Screens must be annotated with `@RoutePage()` to be registered as routes
- Routes are declared in `lib/router/app_router.dart` (`@AutoRouterConfig`)
- `lib/router/app_router.gr.dart` is generated — never edit it manually
- After adding a new screen, run `build_runner build` to regenerate routes

**Firebase**: Initialized in `main()` before `runApp()`. All five services are configured:
- Auth (`firebase_auth`), Firestore (`cloud_firestore`), Storage (`firebase_storage`), Messaging (`firebase_messaging`), Cloud Functions (`cloud_functions`)
- Platform config lives in `lib/firebase_options.dart` (FlutterFire-generated — don't hand-edit)

**Directory layout**:
- `lib/router/` — auto_route config and generated file
- `lib/screens/` — screen widgets (annotated with `@RoutePage()`)
- `lib/features/auth/` and `lib/features/onboarding/` — feature modules (currently scaffolded, empty)
- `lib/core/` — shared constants, utils, error handling (currently empty)

**State management**: Not yet chosen — the project is pre-state-management. Pick one (Riverpod, Bloc, etc.) and apply it consistently before adding business logic.

## Platform Notes

- iOS minimum deployment target: **15.0** (set in `ios/Podfile`)
- Android uses Kotlin DSL (`build.gradle.kts`), Java 11, standard Flutter min/target SDK
- Bundle ID / app ID: `com.example.shynaiy` — update before release
- Android release signing is not configured (currently uses debug signing)
