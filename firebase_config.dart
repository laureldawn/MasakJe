import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBiCyCPdbzfyKYFgV6baTXIrMS_VpCd1zE",
            authDomain: "masakje-5a0d2.firebaseapp.com",
            projectId: "masakje-5a0d2",
            storageBucket: "masakje-5a0d2.firebasestorage.app",
            messagingSenderId: "630814862677",
            appId: "1:630814862677:web:28f85feb8c0eb41564d3dc",
            measurementId: "G-28SW9MJZTR"));
  } else {
    await Firebase.initializeApp();
  }
}
