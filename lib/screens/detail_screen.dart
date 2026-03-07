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

      body: const Center(
        child: Text("Detail Screen"),
      ),

    );

  }

}