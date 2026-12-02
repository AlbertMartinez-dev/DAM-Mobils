import 'package:flutter/material.dart';

// Classe que representa un personatge del fitxer JSON
class Personatge {
  final String id;
  final String nom;
  final String tipus;
  final String nivell;
  final String descripcio;
  final String imatge;
  int puntuacio;

  Personatge({
    required this.id,
    required this.nom,
    required this.tipus,
    required this.nivell,
    required this.descripcio,
    required this.imatge,
    required this.puntuacio,
  });

  // Crea un personatge a partir d'un element del JSON
  factory Personatge.fromJson(Map<String, dynamic> json) {
    return Personatge(
      id: json['id'],
      nom: json['nom'],
      tipus: json['tipus'],
      nivell: json['nivell'],
      descripcio: json['descripcio'],
      imatge: json['imatge'],
      puntuacio: json['puntuacio'],
    );
  }

  // Cada tipus té el seu color
  Color get color {
    switch (tipus) {
      case 'Planta':
        return Colors.green;
      case 'Foc':
        return Colors.deepOrange;
      case 'Aigua':
        return Colors.blue;
      case 'Elèctric':
        return Colors.amber;
      case 'Fantasma':
        return Colors.deepPurple;
      case 'Drac':
        return Colors.indigo;
      case 'Psíquic':
        return Colors.pink;
      case 'Lluita':
        return Colors.brown;
      default:
        return Colors.blueGrey;
    }
  }
}
