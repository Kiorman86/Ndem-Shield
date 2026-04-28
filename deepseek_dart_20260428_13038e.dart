import 'package:flutter_background_service/flutter_background_service.dart';
import 'dart:async';
import 'api_service.dart';

class DeadManSwitch {
  static Timer? _timer;

  static Future<void> start(int delayMinutes) async {
    final service = FlutterBackgroundService();
    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: _onStart,
        autoStart: false,
        isForegroundMode: true,
      ),
    );
    service.start();
    service.invoke('start', {'delay': delayMinutes});
  }

  @pragma('vm:entry-point')
  static void _onStart(ServiceInstance service) async {
    service.on('start').listen((event) {
      final delay = event?['delay'] as int? ?? 30;
      _timer = Timer(Duration(minutes: delay), () async {
        await ApiService.sendAlert(null, null);
        service.stopSelf();
      });
    });
    service.on('cancel').listen((event) {
      _timer?.cancel();
      service.stopSelf();
    });
  }

  static Future<void> cancel() async {
    final service = FlutterBackgroundService();
    service.invoke('cancel');
  }
}