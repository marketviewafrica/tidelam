import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBbiFeVXgabO8T0XqYoeNjrhxTPKBONKQw",
            authDomain: "tidelam-81721.firebaseapp.com",
            projectId: "tidelam-81721",
            storageBucket: "tidelam-81721.firebasestorage.app",
            messagingSenderId: "683589388182",
            appId: "1:683589388182:web:8b5cfeab1fce15cc03bfb7",
            measurementId: "G-2WZY0TWT0Z"));
  } else {
    await Firebase.initializeApp();
  }
}
