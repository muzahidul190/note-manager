import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError('Firebase is not configured for this platform.');
    }
  }

  // Replace these placeholder values by running:
  // flutterfire configure
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'replace-with-your-api-key',
    appId: '1:1234567890:web:replacewithyourappid',
    messagingSenderId: '1234567890',
    projectId: 'replace-with-your-project-id',
    authDomain: 'replace-with-your-project-id.firebaseapp.com',
    storageBucket: 'replace-with-your-project-id.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCsiqcjOrypBgjYVO0vylCKXNiP0PNW-hQ',
    appId: '1:479788950840:android:0fddef5b21e90b73d78dcd',
    messagingSenderId: '479788950840',
    projectId: 'notes-manager-pro',
    storageBucket: 'notes-manager-pro.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'replace-with-your-api-key',
    appId: '1:1234567890:ios:replacewithyourappid',
    messagingSenderId: '1234567890',
    projectId: 'replace-with-your-project-id',
    storageBucket: 'replace-with-your-project-id.appspot.com',
    iosBundleId: 'com.example.notesManagementApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'replace-with-your-api-key',
    appId: '1:1234567890:ios:replacewithyourappid',
    messagingSenderId: '1234567890',
    projectId: 'replace-with-your-project-id',
    storageBucket: 'replace-with-your-project-id.appspot.com',
    iosBundleId: 'com.example.notesManagementApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'replace-with-your-api-key',
    appId: '1:1234567890:web:replacewithyourappid',
    messagingSenderId: '1234567890',
    projectId: 'replace-with-your-project-id',
    authDomain: 'replace-with-your-project-id.firebaseapp.com',
    storageBucket: 'replace-with-your-project-id.appspot.com',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'replace-with-your-api-key',
    appId: '1:1234567890:web:replacewithyourappid',
    messagingSenderId: '1234567890',
    projectId: 'replace-with-your-project-id',
    storageBucket: 'replace-with-your-project-id.appspot.com',
  );
}
