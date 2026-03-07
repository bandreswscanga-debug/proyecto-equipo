import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/character.dart';

class HomeScreen extends StatefulWidget {

  @override
  _HomeScreenState createState() => _HomeScreenState();

}

class _HomeScreenState extends State<HomeScreen> {

  late Future<List<Character>> characters;

  @override
  void initState() {
    super.initState();
    characters = ApiService().fetchCharacters();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Characters"),
      ),

      body: FutureBuilder<List<Character>>(

        future: characters,

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );

          }

          if (snapshot.hasError) {

            return const Center(
              child: Text("Error loading characters"),
            );

          }

          final data = snapshot.data!;

          return ListView.builder(

            itemCount: data.length,

            itemBuilder: (context, index) {

              final character = data[index];

              return ListTile(
                leading: Image.network(character.image),
                title: Text(character.name),
                subtitle: Text(character.species),
              );

            },

          );

        },

      ),

    );

  }

}