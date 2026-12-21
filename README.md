# HLW Mobile App

HLW is a Flutter WebView wrapper for **https://www.hlwb06.com**.

## Current features

- Black and gold HLW branding.
- Opens the website inside the app.
- Web page loading progress.
- Back and refresh controls.
- Basic network error screen.
- Shared Flutter codebase for Android and iOS.

## Requirements

- Flutter stable (Dart 3.3 or newer)
- Android Studio / Android SDK for Android builds
- Xcode on macOS for iOS builds

## Run locally

This repository contains the Flutter application source. Generate the native platform folders once, then fetch packages:

```bash
flutter create . --platforms=android,ios
flutter pub get
flutter run
```

To build Android:

```bash
flutter build apk --release
```

To build iOS (on macOS with Xcode):

```bash
flutter build ios --release
```

## Notes

- The app loads the public website; website availability and features remain controlled by the website.
- Some external sign-in, payment, download, or file-upload flows may require additional WebView handling and device testing.
- iOS App Store distribution requires Apple Developer account setup, signing, and review. Android distribution requires release signing.
- This repository is source code, not yet a signed installable app package.
