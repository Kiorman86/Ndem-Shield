import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HealthSkin extends StatelessWidget {
  const HealthSkin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCE4EC),
      appBar: AppBar(
        backgroundColor: Colors.pink[100],
        title: const Text("Santé+"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Prochaines règles dans 14 jours",
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ApiService.sendAlert(null, null);
              },
              child: const Text("Enregistrer un symptôme"),
            ),
          ],
        ),
      ),
    );
  }
}