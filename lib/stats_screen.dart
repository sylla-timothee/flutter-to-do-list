import 'package:evaluation_flutter1/main.dart';
import 'package:flutter/material.dart';

// ─── Écran Statistiques (F6) ─────────────────────────────────────────────────
class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistiques'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Center(
            child: IconButton(
              icon: const Icon(Icons.bar_chart),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          ListBody(children: [const Text('Sur tant de tâches il y a tant de tâches accomplies.')],)
        ],
      ),
    );
  }
}