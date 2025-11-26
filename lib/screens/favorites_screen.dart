import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import 'package:animobi/widgets/anime_list_title.dart';
import 'anime_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (context, favoritesProvider, child) {
        final favoriteList = favoritesProvider.favorites;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Favourites', style: TextStyle(fontWeight: FontWeight.bold)),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () {},
              ),
            ],
          ),
          body: favoriteList.isEmpty
              ? const Center(
            child: Text(
              'Brak ulubionych anime.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          )
              : ListView.builder(
            itemCount: favoriteList.length,
            itemBuilder: (context, index) {
              final item = favoriteList[index];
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
          ),
        );
      },
    );
  }
}