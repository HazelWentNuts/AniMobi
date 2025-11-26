import 'package:flutter/material.dart';
import '../models/anime_item.dart';
import '../services/api_service.dart';
import 'anime_details_screen.dart';
import 'favorites_screen.dart';
import 'package:animobi/widgets/anime_list_title.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late Future<List<AnimeItem>> _animeListFuture;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _animeListFuture = _apiService.fetchTopAnime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AniMobi', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.star),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritesScreen()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<AnimeItem>>(
        future: _animeListFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Wystąpił błąd: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final animeList = snapshot.data!;
            return ListView.builder(
              itemCount: animeList.length,
              itemBuilder: (context, index) {
                final item = animeList[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0),
                  child: AnimeListTile(
                    item: item,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnimeDetailsScreen(item: item),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text('Brak danych do wyświetlenia.'));
          }
        },
      ),
    );
  }
}