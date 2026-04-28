import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import '../services/api_service.dart';
import 'package:geolocator/geolocator.dart';

class CalculatriceSkin extends StatefulWidget {
  const CalculatriceSkin({super.key});

  @override
  State<CalculatriceSkin> createState() => _CalculatriceSkinState();
}

class _CalculatriceSkinState extends State<CalculatriceSkin> {
  String _expression = "";
  String _resultat = "0";
  bool _alerteEnvoyee = false;
  final String _codeSecret = "555+=";

  void _onKeyPress(String key) {
    if (key == "C") {
      setState(() {
        _expression = "";
        _resultat = "0";
        _alerteEnvoyee = false;
      });
      return;
    }
    if (key == "=") {
      _evaluateExpression();
      return;
    }
    setState(() {
      _expression += key;
      _resultat = _expression;
    });
    if (_expression.endsWith(_codeSecret) && !_alerteEnvoyee) {
      _declencherAlerte();
    }
  }

  void _evaluateExpression() {
    try {
      Parser p = Parser();
      Expression exp = p.parse(_expression.replaceAll("=", ""));
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      String resultStr;
      if (eval == eval.truncateToDouble()) {
        resultStr = eval.toInt().toString();
      } else {
        resultStr = eval.toStringAsFixed(2);
      }
      setState(() {
        _resultat = resultStr;
        _expression = _resultat;
      });
    } catch (e) {
      setState(() {
        _resultat = "Erreur";
      });
    }
  }

  Future<void> _declencherAlerte() async {
    _alerteEnvoyee = true;
    Position? pos;
    try {
      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.whileInUse || perm == LocationPermission.always) {
        pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 5),
        );
      }
    } catch (_) {}

    await ApiService.sendAlert(pos?.latitude, pos?.longitude);
    setState(() {
      _expression = "";
      _resultat = "0";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              height: 150,
              child: Text(
                _resultat,
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
              ),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                children: [
                  '7','8','9','+',
                  '4','5','6','-',
                  '1','2','3','*',
                  '0','.','=', '/',
                ].map((touche) => Padding(
                  padding: const EdgeInsets.all(4),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => _onKeyPress(touche),
                    child: Text(touche, style: const TextStyle(fontSize: 24)),
                  ),
                )).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[200],
                ),
                onPressed: () => _onKeyPress("C"),
                child: const Text("C"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}