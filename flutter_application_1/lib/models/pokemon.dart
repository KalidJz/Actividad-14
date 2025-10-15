// Modelo para mapear la respuesta de la PokeAPI

class Pokemon {
  final String name;
  final int height;
  final int weight;
  final Sprites sprites; // Objeto anidado para las imágenes

  Pokemon({
    required this.name,
    required this.height,
    required this.weight,
    required this.sprites,
  });

  // Constructor factory para crear una instancia desde un JSON
  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json['name'],
      height: json['height'],
      weight: json['weight'],
      sprites: Sprites.fromJson(json['sprites']),
    );
  }
}

class Sprites {
  final String? frontDefault; // La imagen puede ser nula

  Sprites({required this.frontDefault});

  factory Sprites.fromJson(Map<String, dynamic> json) {
    return Sprites(
      frontDefault: json['front_default'],
    );
  }
}