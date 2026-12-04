# Dino Dash — Android APK project

This repository packages the locked Dino Dash HTML game inside a Flutter Android WebView app.
The game HTML, gameplay, scorecard, developer credit, controls, sound and local run history are included as supplied.

## Build APK with Codemagic

1. Extract this ZIP.
2. Upload the **contents** of the `DinoDash_Android` folder to the root of a new GitHub repository (so `codemagic.yaml`, `pubspec.yaml`, `lib/` and `assets/` are at repository root).
3. In Codemagic, connect the GitHub repository.
4. Select the `Dino Dash Android APK` workflow from `codemagic.yaml`.
5. Start a build. The generated APK is collected from:
   `build/app/outputs/flutter-apk/app-release.apk`

## Build locally

Install Flutter and Android SDK, then run:

```bash
flutter create --project-name dino_dash --platforms=android --org com.itx5g .
flutter pub get
flutter build apk --release
```

## Notes

- This is an Android APK project, not an iOS app.
- The game runs from a bundled local HTML asset and does not need an internet connection to play.
- Best score and run history are stored in the WebView's local storage on that device. Clearing app storage or uninstalling the app may erase them.
- A successful APK build still depends on Codemagic's current build image, Flutter/Android tooling and dependency availability.
