// Classe que representa un personatge del fitxer JSON
class Personatge {
  final String id;
  final String nom;
  final String tipus;
  final String nivell;
  final String descripcio;
  final String imatge;

  Personatge({
    required this.id,
    required this.nom,
    required this.tipus,
    required this.nivell,
    required this.descripcio,
    required this.imatge,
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
    );
  }
}
