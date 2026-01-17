# Bismillah Ki Fazeelat - Flutter Project

This is a Flutter application focusing on the virtues of Bismillah.

## Technical Details

- **Framework**: Flutter (Dart)
- **Minimum Android SDK**: 21
- **Package Name**: `com.atifshahzad.bismillah_ki_fazeelat`
- **Signing**: Uses `upload-keystore.jks` with configuration in `key.properties`.

## Key Features

- **Localization**: Supports Urdu and English (primary content in Urdu).
- **Theming**: Light/Dark mode support with Gold/Teal accents.
- **State Management**: Provider.
- **Architecture**: MVVM-like structure (Screens, Providers, Models, Data).

## Setup

1. Clone the repository.
2. Add `key.properties` to the `android/` directory (ask developer for credentials).
3. Run `flutter pub get`.
4. Run `flutter run`.

## Build for Release

To generate the App Bundle (.aab) for Play Store:

```bash
flutter build appbundle
```

The output will be in `build/app/outputs/bundle/release/app-release.aab`.
