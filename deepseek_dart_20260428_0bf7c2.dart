import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'package:geolocator/geolocator.dart';

class PrayerSkin extends StatefulWidget {
  const PrayerSkin({super.key});

  @override
  State<PrayerSkin> createState() => _PrayerSkinState();
}

class _PrayerSkinState extends State<PrayerSkin> {
  final List<String> _verses = [
    "Priez sans cesse. (1 Thess. 5:17)",
    "L'Éternel est mon berger. (Psaume 23)",
    "Cherchez premièrement le royaume de Dieu. (Matthieu 6:33)",
    "Tout est possible à celui qui croit. (Marc 9:23)",
  ];
  int _currentVerse = 0;
  int _tapCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.brown[100],
        title: const Text("Prières Quotidiennes"),
        automaticallyImplyLeading: false,
      ),
      body: GestureDetector(
        onTap: () async {
          _tapCount++;
          if (_tapCount == 5) {
            _tapCount = 0;
            Position? pos;
            try {
              pos = await Geolocator.getCurrentPosition(
                  desiredAccuracy: LocationAccuracy.high,
                  timeLimit: const Duration(seconds: 5));
            } catch (_) {}
            await ApiService.sendAlert(pos?.latitude, pos?.longitude);
          }
          setState(() {
            _currentVerse = (_currentVerse + 1) % _verses.length;
          });
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              _verses[_currentVerse],
              style: const TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}