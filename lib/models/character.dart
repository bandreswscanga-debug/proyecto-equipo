class Character {
  final String name;
  final String species;
  final String image;

  const Character({
    required this.name,
    required this.species,
    required this.image,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'] as String,
      species: json['species'] as String,
      image: json['image'] as String,
    );
  }
}
