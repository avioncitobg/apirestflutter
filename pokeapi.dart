import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

/**/
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: PokemonPage(), //es el tratamiento de las rutas
      debugShowCheckedModeBanner: false,
    );
  }
}

/*pokemonPage o interfas del pokemon*/
class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

/*constructor*/
class _PokemonPageState extends State<PokemonPage> {
  String nombre = '';
  String imagen = '';
  int experiencia = 0;
  String habilidad = '';

  Future<void> obtenerPokemon() async {
    final url = Uri.parse('https://pokeapi.co/api/v2/pokemon/pikachu');

    /*obtenemos la respuesta*/
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        nombre = data["name"];
        experiencia = data["base_experience"];
        imagen = data["sprites"]["front_default"];
        habilidad = data["abilities"][1]["ability"]["name"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    obtenerPokemon();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Consumiendo la api de pokemon')),
      body: Center(
        child: Column(
          children: [
            if (imagen.isNotEmpty) Image.network(imagen),
            Text("Nombre: ${nombre.toUpperCase()}"),
            Text("Experiencia: $experiencia"),
            Text("Habilidad: $habilidad"),
          ],
        ),
      ),
    );
  }
}
