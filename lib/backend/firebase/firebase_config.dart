import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAy5WjC4GPRD2yNCpkZ8hJCQbefbasb8HI",
            authDomain: "mubarmi-j-d9x73r.firebaseapp.com",
            projectId: "mubarmi-j-d9x73r",
            storageBucket: "mubarmi-j-d9x73r.firebasestorage.app",
            messagingSenderId: "519544037368",
            appId: "1:519544037368:web:bc61107057156c7c49c00d"));
  } else {
    await Firebase.initializeApp();
  }
}
