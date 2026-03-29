import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for this platform - '
          'you can reconfigure this by calling the FlutterFire CLI again.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCbaBdW1qQRqAhX8HbpIMz-OIeQYyeeMRE',
    appId: '1:189446721820:web:8fbaa1fd7b79019a48ead9',
    messagingSenderId: '189446721820',
    projectId: 'student-form-dead7',
    authDomain: 'student-form-dead7.firebaseapp.com',
    storageBucket: 'student-form-dead7.firebasestorage.app',
  );
}
