import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:vibration/vibration.dart';

class FcmService {
  static Future<void> init() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.data['type'] == 'confirmation') {
        _playConfirmationVibration();
      }
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static Future<void> _playConfirmationVibration() async {
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 200);
      await Future.delayed(const Duration(milliseconds: 300));
      Vibration.vibrate(duration: 200);
      await Future.delayed(const Duration(milliseconds: 300));
      Vibration.vibrate(duration: 200);
    }
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (message.data['type'] == 'confirmation') {
    // Vibration discrète
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 200);
    }
  }
}