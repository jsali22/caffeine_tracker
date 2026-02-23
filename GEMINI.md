# Caffeine Tracker - Project Overview

A Flutter application designed to track caffeine intake. This project is currently in its initial development phase, utilizing the default Flutter boilerplate as a starting point.

## Tech Stack
- **Framework:** [Flutter](https://flutter.dev/)
- **Language:** [Dart](https://dart.dev/)
- **State Management:** Currently using `StatefulWidget` (default).
- **Platforms:** Android, iOS, Linux, macOS, Web, Windows.

## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Dart SDK (included with Flutter)
- Android Studio / Xcode (depending on target platform)

### Building and Running
To run the application in debug mode:
```bash
flutter run
```

To build the application for a specific platform:
```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```

### Testing and Quality
To run automated tests:
```bash
flutter test
```

To perform static analysis on the codebase:
```bash
flutter analyze
```

## Project Structure
- `lib/`: Contains the main source code for the application.
  - `main.dart`: The entry point of the application.
- `test/`: Contains automated tests.
  - `widget_test.dart`: Basic widget smoke test.
- `pubspec.yaml`: Project metadata and dependency management.
- `analysis_options.yaml`: Linting and static analysis configuration.

## Development Conventions
- **Style:** Adheres to the standard [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style).
- **Linter:** Uses `package:flutter_lints/flutter.yaml` for enforcing best practices.
- **Commits:** Follow clear, descriptive commit messages.
- **Testing:** New features should include corresponding widget or unit tests where applicable.
