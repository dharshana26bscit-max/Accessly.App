import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseBootstrap {
  FirebaseBootstrap._();

  static bool _isInitialized = false;

  static bool get isInitialized => _isInitialized;

  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      _isInitialized = true;
    } catch (e) {
      _isInitialized = false;
      debugPrint(
        'Firebase not yet configured ($e). Running with local fallback data.',
      );
    }
  }
}
