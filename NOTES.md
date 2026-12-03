# Notes

## GET /users

- Status `200`, `Content-Type: application/json; charset=utf-8`
- Body is a JSON list of **10** users
- Nested objects: `address`, `company`; nested twice: `address.geo`
- No field is null or absent in the real data; `website` is the only one treated as optional

### User

| field    | JSON type | Dart type                                | nullable? |
|----------|-----------|------------------------------------------|-----------|
| id       | number    | int                                      | no        |
| name     | string    | String                                   | no        |
| username | string    | String                                   | no        |
| email    | string    | String                                   | no        |
| address  | object    | Address                                  | no        |
| phone    | string    | String                                   | no        |
| website  | string    | String?                                  | yes       |
| company  | object    | ({String name, String catchPhrase})      | no        |

### Address

| field   | JSON type | Dart type | nullable? |
|---------|-----------|-----------|-----------|
| street  | string    | String    | no        |
| suite   | string    | String    | no        |
| city    | string    | String    | no        |
| zipcode | string    | String    | no        |
| geo     | object    | Geo       | no        |

### Geo

| field | JSON type | Dart type | nullable? |
|-------|-----------|-----------|-----------|
| lat   | string    | double    | no        |
| lng   | string    | double    | no        |

### Company

| field       | JSON type | Dart type | nullable? |
|-------------|-----------|-----------|-----------|
| name        | string    | String    | no        |
| catchPhrase | string    | String    | no        |
| bs          | string    | not used  | no        |

## Other requests

- `GET /users/999` → `404`, body `{}`
- `POST /users` with `Content-Type: application/json` → `201`, the body sent back plus `"id": 11`
- `GET /users?id=3` → `200`, a list with one user, not an object

## No network

| test                  | time to Offline view |
|-----------------------|----------------------|
| Airplane mode         |                      |
| Wi-Fi with no internet|                      |

## Version `1.0.0+1`

- `1.0.0` is the version name (`versionName` / `CFBundleShortVersionString`). People read it: the store page, the About screen. Change it when users should notice a change.
- `+1` is the build number (`versionCode` / `CFBundleVersion`). The store reads it to order uploads. It must go up on **every** upload, or the store rejects the build.
- Both are read from `pubspec.yaml` through `flutter.versionCode` / `flutter.versionName`. If you hard-code `versionCode = 1` in Gradle, the pubspec bump is ignored.

## Upload key

- Keystore: `~/upload-keystore.jks`, alias `upload`. It lives outside the project and is ignored by `.gitignore`, as is `android/key.properties`.
- Backup: <where you copied the .jks and key.properties — not this laptop>
- Release APK signer (`apksigner verify --print-certs`; `keytool -printcert -jarfile` prints "Not a signed jar file" because Flutter signs with APK Signature Scheme v2/v3, not v1):

```
Signer #1 certificate DN: CN=Daniyar Munsyzbaev, O=kz.daniyar, C=KZ
Signer #1 certificate SHA-256 digest: c8252519bf8d95856f63292d11d81312d685f229c2660912ad51f030e6149a45
```

- If the key and the applicationId were committed, a classmate could sign their own APK as `kz.daniyar.users`. Android would accept it as an update to my app, so it would install over mine and keep its data. They could also publish updates in my name.
- With Play App Signing, Google holds the app signing key and my key is only the upload key. A leaked upload key can be reset through Play support, and installs keep trusting Google's key. A leaked app signing key without Play App Signing can never be replaced.
- Scrub a file from git history:
  - `git filter-repo --invert-paths --path android/key.properties`
  - `git push origin --force --all`
  - After that, treat the key as leaked anyway and rotate it.

## Developer host switch

- `String.fromEnvironment` is a compile-time constant. Its value is baked into the build by `--dart-define`, so a tester can't change it at runtime. The switch saves the host to `shared_preferences`, and `main.dart` reads it at startup.
- It sits behind `kDebugMode`. In a release build that branch is compiled out, so a user can never point the production app at another server. That could leak data, or turn into a support ticket nobody can reproduce.

## Release 1.0.1+2

| build                                  | size     |
|----------------------------------------|----------|
| `flutter build apk --debug`            | 161.3 MB |
| `app-arm64-v8a-release.apk` (obfuscated) | 17.7 MB  |
| `app-release.aab` (not installable)    | 51.7 MB  |

- The arm64 APK and its `symbols/` are archived together in `releases/1.0.1+2/`. That folder is gitignored, because symbols only match the build they came from.
- A crash log from an obfuscated build has no file names or line numbers, only addresses and mangled names, for example:

```
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 1234, tid: 1234, name 1.ui  >>> kz.daniyar.users <<<
    #00 abs 0x00000071f4a2c3e7 virt 0x00000000002c33e7 _kDartIsolateSnapshotInstructions+0x1c33e7
    #01 abs 0x00000071f4a2b1a3 virt 0x00000000002c21a3 _kDartIsolateSnapshotInstructions+0x1c21a3
```

- To turn it back into file names and lines:
  - `flutter symbolize -i crash.txt -d releases/1.0.1+2/symbols/app.android-arm64.symbols`
