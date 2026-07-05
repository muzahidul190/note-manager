# Notes Management App

A simple Flutter notes application built with GetX and Cloud Firestore.

## Features

- Create a note with a title and description
- View all notes from the Firestore `notes` collection
- Update existing notes
- Delete notes

## Packages

- `get`
- `firebase_core`
- `cloud_firestore`

## Firebase Setup

This project includes a placeholder `lib/firebase_options.dart` so the source
code is complete for review. Before running the app with your own Firestore
database, configure Firebase for your project:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Then make sure Cloud Firestore is enabled in the Firebase console.

## Run

```bash
flutter pub get
flutter run
```

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
# note-manager
