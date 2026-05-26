// File generated for FlutterFire (Android-only setup).
// To regenerate (e.g. when adding iOS/web), run: flutterfire configure
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'run the FlutterFire CLI again to add it.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for iOS - '
          'register an iOS app in the Firebase console and re-run '
          'flutterfire configure.',
        );
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCK-8SuRx9T_9H05WdFYjZXJSyUuNVCAwY',
    appId: '1:662665166160:android:d4ab3fce3092a4c6064055',
    messagingSenderId: '662665166160',
    projectId: 'reels-project-13c38',
    storageBucket: 'reels-project-13c38.firebasestorage.app',
  );
}
