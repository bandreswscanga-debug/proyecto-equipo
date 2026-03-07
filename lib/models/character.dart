class Character {
  final int id;
  final String name;
  final String image;
  final String status;
  final String species;

  const Character({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
    required this.species,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      status: json['status'] ?? '',
      species: json['species'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'status': status,
      'species': species,
    };
  }

  Character copyWith({
    int? id,
    String? name,
    String? image,
    String? status,
    String? species,
  }) {
    return Character(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      status: status ?? this.status,
      species: species ?? this.species,
    );
  }

  @override
  String toString() {
    return 'Character(id: $id, name: $name, status: $status, species: $species)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Character &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.status == status &&
        other.species == species;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        image.hashCode ^
        status.hashCode ^
        species.hashCode;
  }
}