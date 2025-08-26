import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class ApiService {
  static const String baseUrl = 'https://pokeapi.co/api/v2/pokemon?limit=20';

  // Fungsi utama untuk ambil list Pokemon
  static Future<List<Pokemon>> fetchPokemonList() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      List<Pokemon> pokemons = [];

      // Loop setiap Pokémon dan ambil detail-nya
      for (var result in results) {
        final detailRes = await http.get(Uri.parse(result['url']));
        final detailData = jsonDecode(detailRes.body);

        final name = result['name'];
        final imageUrl =
            detailData['sprites']['other']['official-artwork']['front_default'];

        final List types = detailData['types'];
        final pokemonTypes = types
            .map<String>((t) => t['type']['name'].toString())
            .toList();

        pokemons.add(
          Pokemon(name: name, imageUrl: imageUrl, types: pokemonTypes),
        );
      }

      return pokemons;
    } else {
      throw Exception('Gagal mengambil data Pokémon');
    }
  }
}
