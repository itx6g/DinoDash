# Dino Dash — Android APK project

This project packages the approved Dino Dash offline HTML game in an Android WebView.
The included game file is the locked final version, and the approved pixel-art logo is
included as the launcher icon source.

## Build with GitHub + Codemagic

1. Extract this ZIP.
2. Upload the contents of the `Dino_Dash_Android_Project` folder to a new GitHub repository
   (the `codemagic.yaml` file must be at the repository root).
3. In Codemagic, connect GitHub and select this repository.
4. Start the `Dino Dash Android APK` workflow.
5. When the build succeeds, download `app-release.apk` from the build artifacts.

## Included
- `assets/dino_dash.html` — locked Dino Dash game
- `assets/launcher_icon.png` — app launcher icon source
- `branding/dino_dash_logo.png` — approved full logo artwork
- `lib/main.dart` — Flutter WebView wrapper
- `pubspec.yaml` — Flutter dependencies and icon configuration
- `codemagic.yaml` — Android APK build workflow

The app loads the game locally, so the game itself does not need an internet connection.
