import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../services/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Pokemon> allPokemons = [];
  List<Pokemon> filteredPokemons = [];
  bool isLoading = true;

  @override //fungsi yg pertama kali di tampilkan
  void initState() {
    super.initState();
    fetchData(); //API
  }

  void fetchData() async {
    allPokemons = await ApiService.fetchPokemonList();
    setState(() {
      filteredPokemons = allPokemons;
      isLoading = false;
    });
  }

  void _searchPokemon(String keyword) {
    setState(() {
      filteredPokemons = allPokemons
          .where((p) => p.name.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( //kerangkane halaman
      appBar: AppBar(
        title: const Text("Pokedex"),
        backgroundColor: Colors.redAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        onChanged: _searchPokemon,
                        decoration: const InputDecoration(
                          hintText: 'Cari Pokémon...',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.all(10),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 1.2,
                            ),
                        itemCount: filteredPokemons.length,
                        itemBuilder: (context, index) {
                          final p = filteredPokemons[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: const [
                                BoxShadow(color: Colors.grey, blurRadius: 3),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network(p.imageUrl, height: 80),
                                const SizedBox(height: 8),
                                Text(
                                  p.name[0].toUpperCase() + p.name.substring(1),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Wrap(
                                  spacing: 4,
                                  children: p.types
                                      .map(
                                        (t) => Chip(
                                          label: Text(t),
                                          backgroundColor: Colors.grey[200],
                                        ),
                                      )
                                      .toList(),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
