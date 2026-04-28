import 'package:flutter/material.dart';
import '../skins/skin_manager.dart';
import '../services/overlay_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    OverlayService.start(); // Active l'overlay discret
  }

  @override
  Widget build(BuildContext context) {
    return SkinManager.getSkinWidget();
  }
}