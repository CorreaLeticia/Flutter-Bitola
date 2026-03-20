import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final correnteController = TextEditingController();
  final distanciaController = TextEditingController();

  double b127 = 0;
  double b220 = 0;

  InputDecoration campo(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void calcular() {
    double corrente = double.tryParse(correnteController.text) ?? 0;
    double distancia = double.tryParse(distanciaController.text) ?? 0;

    setState(() {
      b127 = (2 * corrente * distancia) / 294.64;
      b220 = (2 * corrente * distancia) / 510.4;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Bitola"),
          backgroundColor: Colors.deepPurple,
        ),
        body: Container(
          color: Colors.deepPurple.shade50,
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 8),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: distanciaController,
                    decoration: campo("Distância (m)"),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: correnteController,
                    decoration: campo("Corrente (A)"),
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: calcular,
                    child: const Text("Calcular"),
                  ),

                  const SizedBox(height: 20),

                  Text("127V: ${b127.toStringAsFixed(2)} mm²"),
                  Text("220V: ${b220.toStringAsFixed(2)} mm²"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
