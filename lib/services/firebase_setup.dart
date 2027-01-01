import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseSetup {
  static const _apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const _appId = String.fromEnvironment('FIREBASE_APP_ID');
  static const _messagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
  );
  static const _projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');

  static bool isReady = false;
  static String? errorMessage;

  static bool get _hasOptions =>
      _apiKey.isNotEmpty &&
      _appId.isNotEmpty &&
      _messagingSenderId.isNotEmpty &&
      _projectId.isNotEmpty;

  static Future<void> initialize() async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      errorMessage = 'Firebase hanya diaktifkan pada Android atau iOS.';
      return;
    }

    if (!_hasOptions) {
      errorMessage = 'Konfigurasi Firebase belum diberikan. Ikuti bagian Firebase di README.';
      return;
    }

    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: _apiKey,
          appId: _appId,
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
        ),
      );
      await FirebaseAuth.instance.signInAnonymously();
      isReady = true;
      errorMessage = null;
    } on FirebaseException catch (error) {
      errorMessage =
          'Firebase gagal diinisialisasi: ${error.message ?? error.code}';
    }
  }
}
