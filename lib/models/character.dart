class Character {
  final String name;
  final String image;
  final String status;
  final String species;

  Character({
    required this.name,
    required this.image,
    required this.status,
    required this.species,
  });
}

List<Character> characters = [
  Character(
    name: "Rick Sanchez",
    image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
    status: "Alive",
    species: "Human",
  ),
  Character(
    name: "Morty Smith",
    image: "https://rickandmortyapi.com/api/character/avatar/2.jpeg",
    status: "Alive",
    species: "Human",
  ),
  Character(
    name: "Summer Smith",
    image: "https://rickandmortyapi.com/api/character/avatar/3.jpeg",
    status: "Alive",
    species: "Human",
  ),
];