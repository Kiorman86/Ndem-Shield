import 'package:system_alert_window/system_alert_window.dart';
import 'api_service.dart';
import 'package:geolocator/geolocator.dart';

class OverlayService {
  static bool _isRunning = false;

  static Future<void> start() async {
    if (_isRunning) return;
    _isRunning = true;
    await SystemAlertWindow.requestPermissions();
    SystemAlertWindow.registerOnClickListener((tag) async {
      if (tag == 'trigger') {
        Position? pos;
        try {
          pos = await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.high,
              timeLimit: const Duration(seconds: 5));
        } catch (_) {}
        await ApiService.sendAlert(pos?.latitude, pos?.longitude);
      }
    });
    await SystemAlertWindow.showSystemWindow(
      height: 20,
      width: 20,
      header: '',
      body: '',
      margin: SystemWindowMargin(top: 0, left: 0, right: 0, bottom: 0),
      gravity: SystemWindowGravity.CENTER,
      notificationTitle: 'Service en cours',
      notificationBody: 'CalculPlus fonctionne',
    );
  }

  static Future<void> stop() async {
    if (!_isRunning) return;
    await SystemAlertWindow.closeSystemWindow();
    _isRunning = false;
  }
}