import 'package:flutter/material.dart';

import '../models/character.dart';
import '../widgets/character_card.dart';

/**
 * {@template home_screen}
 * A simple screen that displays a list of characters using
 * [CharacterCard] widgets. In a real application this would
 * fetch data from a repository or API and update the list
 * dynamically.
 *
 * The sample data here contains two hard‑coded characters for
 * demonstration. Replace `characters` with your own data source.
 * {@endtemplate}
 */
class HomeScreen extends StatelessWidget {
  // Example list of characters; replace with real data source as needed.
  final List<Character> characters = const [
    Character(name: 'Rick Sanchez', species: 'Human', image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg'),
    Character(name: 'Morty Smith', species: 'Human', image: 'https://rickandmortyapi.com/api/character/avatar/2.jpeg'),
  ];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters'),
      ),
      body: ListView.builder(
        itemCount: characters.length,
        itemBuilder: (context, index) {
          final character = characters[index];

          return CharacterCard(
            character: character,
          );
        },
      ),
    );
  }
}
