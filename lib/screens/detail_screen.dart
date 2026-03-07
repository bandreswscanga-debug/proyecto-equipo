import 'package:flutter/material.dart';
import '../models/character.dart';

class DetailScreen extends StatelessWidget {

  final Character character;

  const DetailScreen({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(character.name),
      ),

      body: Padding(

  padding: const EdgeInsets.all(20),

  child: Column(

    children: [

      Image.network(character.image),

      const SizedBox(height: 20),

      Text(
        character.name,
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
      Text("Status: ${character.status}"),
      Text("Species: ${character.species}"),
    ],

  ),

),

    );

  }

}