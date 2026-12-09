import 'package:flutter/material.dart';

import 'personatge.dart';

// Pantalla amb la informació d'un personatge
class DetallPage extends StatelessWidget {
  const DetallPage({super.key, required this.personatge});

  final Personatge personatge;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: Text(personatge.nom),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              Image.asset(personatge.imatge, height: 200),
              const SizedBox(height: 10),
              Text(
                personatge.nom,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(personatge.id),
              const SizedBox(height: 20),
              Text('Tipus: ${personatge.tipus}'),
              Text('Nivell: ${personatge.nivell}'),
              const SizedBox(height: 20),
              Text(personatge.descripcio, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
