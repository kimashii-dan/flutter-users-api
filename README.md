# Users

A Flutter app that lists users from a REST API, with an offline cache, a profile photo and an About screen.

## Run

```sh
flutter run
flutter run --dart-define=USE_FAKES=true
flutter run --dart-define-from-file=env/local.json
flutter build apk --release --dart-define-from-file=env/prod.json
```

## Pre-release checklist

### Identity and version

- [x] applicationId / bundle id is final, reverse-domain: `kz.daniyar.users`
- [x] version: name bumped if users should notice; +N bumped always: `1.0.1+2`
- [x] app name and icon are yours, not "lab2" and the Flutter logo: `assets/icon/icon.png`, `android:label="Users"`
- [x] splash configured for Android 12+: `flutter_native_splash` `android_12`

### Code and config

- [x] flutter analyze: 0; dart format: clean; flutter test: green: `tool/check_layers.sh` empty
- [x] no print(); logs gated by kDebugMode: `api_client.dart`
- [x] no secrets in code or repo; env file gitignored: `.gitignore`
- [x] permissions: only what you use; iOS usage strings written: INTERNET, CAMERA, `NSCameraUsageDescription`
- [x] https only; timeout on every request: `Uri.https`, `.timeout(10s)`

### Build and test

- [x] release build with the production --dart-define: `env/prod.json`
- [x] --obfuscate + --split-debug-info; symbols archived with the build: `releases/1.0.1+2/`
- [x] installed from the APK on a real phone, on mobile data
- [x] first launch, offline launch, a denied permission, rotate
- [x] About screen shows the right version and host: `screenshot_about_release.png`
