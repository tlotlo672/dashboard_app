// lib/firebase_options.dart

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Android Firebase options - fill with your actual Firebase config values
const FirebaseOptions firebaseOptionsAndroid = FirebaseOptions(
  apiKey: "AIzaSyDIWMpgp8pu_1ZmtqUYAAM4C7GxdZWm9zg",
  appId:"1:441527090966:android:3bf3fc67efa6be0ff6da37" ,
  messagingSenderId:"441527090966"  ,
  projectId: "shoapp-4c678",
  storageBucket: "shoapp-4c678.firebasestorage.app", // optional
);

/// iOS Firebase options - fill with your actual Firebase config values
const FirebaseOptions firebaseOptionsIOS = FirebaseOptions(
  apiKey: 'YOUR_IOS_API_KEY',
  appId: 'YOUR_IOS_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  iosBundleId: 'YOUR_IOS_BUNDLE_ID',
  storageBucket: 'YOUR_STORAGE_BUCKET', // optional
  androidClientId: 'YOUR_ANDROID_CLIENT_ID', // optional
  iosClientId: 'YOUR_IOS_CLIENT_ID', // optional
);

/// Web Firebase options - fill with your actual Firebase config values
const FirebaseOptions firebaseOptionsWeb = FirebaseOptions(
  apiKey: "AIzaSyDIWMpgp8pu_1ZmtqUYAAM4C7GxdZWm9zg",
  appId: "1:441527090966:android:3bf3fc67efa6be0ff6da37" ,
  messagingSenderId: "441527090966",
  projectId: "shoapp-4c678",
  authDomain: 'YOUR_AUTH_DOMAIN',
  storageBucket: "shoapp-4c678.firebasestorage.app",
  measurementId: 'YOUR_MEASUREMENT_ID', // optional
);

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return firebaseOptionsWeb;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return firebaseOptionsAndroid;
      case TargetPlatform.iOS:
        return firebaseOptionsIOS;
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        throw UnsupportedError(
            'DefaultFirebaseOptions are not supported for this platform.');
      default:
        throw UnsupportedError(
            'DefaultFirebaseOptions are not supported for this platform.');
    }
  }
}