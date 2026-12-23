import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => kIsWeb ? web : android;

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDa9graljqbTddok-qLNTt-T9TpKh0vUjk',
    appId: '1:183847641454:web:f5ef0c7cfe5dc85b68617f',
    messagingSenderId: '183847641454',
    projectId: 'finalproject-9453c',
    authDomain: 'finalproject-9453c.firebaseapp.com',
    storageBucket: 'finalproject-9453c.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDa9graljqbTddok-qLNTt-T9TpKh0vUjk',
    appId: '1:183847641454:android:e99b7f7f617c2d9568617f',
    messagingSenderId: '183847641454',
    projectId: 'finalproject-9453c',
    storageBucket: 'finalproject-9453c.firebasestorage.app',
  );
}
