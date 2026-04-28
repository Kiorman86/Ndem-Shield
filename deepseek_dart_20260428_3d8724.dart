import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';
import 'services/fcm_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaXXXXX", // Remplacez par votre clé Firebase
      appId: "1:XXXXX:android:XXXXX",
      messagingSenderId: "XXXXX",
      projectId: "ndem-shield",
    ),
  );
  FcmService.init();
  runApp(const CalculPlusApp());
}

class CalculPlusApp extends StatelessWidget {
  const CalculPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalculPlus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}