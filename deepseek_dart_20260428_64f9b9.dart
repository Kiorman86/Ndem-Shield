import 'package:flutter/material.dart';
import 'calculatrice_skin.dart';
import 'prayer_skin.dart';
import 'health_skin.dart';

enum AppSkin { calculatrice, prieres, sante }

class SkinManager {
  static AppSkin currentSkin = AppSkin.calculatrice;

  static Widget getSkinWidget() {
    switch (currentSkin) {
      case AppSkin.calculatrice:
        return const CalculatriceSkin();
      case AppSkin.prieres:
        return const PrayerSkin();
      case AppSkin.sante:
        return const HealthSkin();
    }
  }
}