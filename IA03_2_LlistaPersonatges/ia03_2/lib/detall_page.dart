import 'package:flutter/material.dart';

import 'personatge.dart';

// Pantalla amb la informació d'un personatge
class DetallPage extends StatefulWidget {
  const DetallPage({super.key, required this.personatge});

  final Personatge personatge;

  @override
  State<DetallPage> createState() => _DetallPageState();
}

class _DetallPageState extends State<DetallPage> {
  late double _valorSlider;

  @override
  void initState() {
    super.initState();
    // El slider comença amb la puntuació que ja tenia
    _valorSlider = widget.personatge.puntuacio.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final personatge = widget.personatge;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: personatge.color,
        foregroundColor: Colors.white,
        title: Text(personatge.nom),
      ),
      body: Container(
        // Fons amb degradat del color del tipus a blanc
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [personatge.color.withValues(alpha: 0.5), Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Hero(
                tag: personatge.id,
                child: Image.asset(personatge.imatge, height: 220),
              ),
              Text(
                personatge.nom,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                personatge.id,
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  Chip(
                    label: Text(personatge.tipus),
                    backgroundColor: personatge.color,
                    labelStyle: const TextStyle(color: Colors.white),
                  ),
                  Chip(label: Text(personatge.nivell)),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                personatge.descripcio,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              // Puntuació
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 36),
                  Text(
                    ' ${_valorSlider.round()} / 10',
                    style: const TextStyle(fontSize: 30),
                  ),
                ],
              ),
              Slider(
                value: _valorSlider,
                min: 0,
                max: 10,
                divisions: 10,
                activeColor: personatge.color,
                label: _valorSlider.round().toString(),
                onChanged: (valor) {
                  setState(() {
                    _valorSlider = valor;
                  });
                },
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: personatge.color,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.save),
                label: const Text('Desar puntuació'),
                // Tornem a la llista enviant la puntuació nova
                onPressed: () => Navigator.pop(context, _valorSlider.round()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
