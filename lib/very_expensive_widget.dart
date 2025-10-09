import 'package:flutter/material.dart';

class VeryExpensiveWidget extends StatelessWidget {
  const VeryExpensiveWidget({super.key});
  @override
  Widget build(BuildContext context) {
    debugPrint("!!! WIDGET MAHAL INI DI-REBUILD !!!");
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.red.shade100,
      child: const Text("Saya adalah widget mahal yang tidak butuh counter, tapi ikut di-rebuild."),
    );
  }
}