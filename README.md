# REDWA — Flutter starter project

This ZIP is arranged with the Flutter project files at the repository root.

## Repository structure

```text
redwa/
├── .github/
│   └── workflows/
│       └── build-apk.yml
├── assets/
│   └── icon/
│       └── app_icon.png
├── lib/
│   └── main.dart
└── pubspec.yaml
```

## Upload to GitHub from Android

1. Extract this ZIP on your phone.
2. Open the extracted `REDWA_READY` folder.
3. Upload the CONTENTS of that folder to the ROOT of your GitHub repository.
   Do not upload the outer `REDWA_READY` folder itself and do not upload only the ZIP.
4. Check that `pubspec.yaml` is visible directly on the repository Code page.
5. Open the Actions tab. The workflow runs after the push to `main`.
6. When it succeeds, open the workflow run and download `REDWA-APK` under Artifacts.
7. Extract the downloaded artifact ZIP to get `app-release.apk`.

## Important

The workflow generates the Android platform folder with `flutter create`, because this starter ZIP contains the Dart app source and configuration but not generated Android build scaffolding.

REDWA is a local UI prototype. It is not connected to WhatsApp, does not link WhatsApp accounts, and does not send real messages.
