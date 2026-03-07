import 'package:flutter/material.dart';
import '../models/character.dart';

class CharacterCard extends StatelessWidget {

  final Character character;

  const CharacterCard({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      // PERSONA 2 — COMMIT 3: mejorar estilo de tarjetas
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),

      elevation: 4,

      child: ListTile(

        leading: CircleAvatar(
          backgroundImage: NetworkImage(character.image),
        ),

        title: Text(
          character.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(character.species),

      ),

    );

  }

}