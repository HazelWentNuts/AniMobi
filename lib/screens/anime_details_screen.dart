import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../models/anime_item.dart';
import '../providers/favorites_provider.dart';

class AnimeDetailsScreen extends StatelessWidget {
  final AnimeItem item;

  const AnimeDetailsScreen({super.key, required this.item});

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Text.rich(
        TextSpan(
          text: '$label: ',
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          children: <TextSpan>[
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.normal, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Anime Details', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              favoritesProvider.isFavorite(item) ? Icons.star : Icons.star_border,
              color: Colors.white,
            ),
            onPressed: () {
              favoritesProvider.toggleFavorite(item);
            },
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 16, thickness: 2),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 150,
                  height: 200,
                  color: const Color(0xFF109B3E),
                  child: item.imageUrl.isNotEmpty
                      ? CachedNetworkImage(
                    imageUrl: item.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: Colors.white)),
                    errorWidget: (context, url, error) => const Center(child: Icon(Icons.broken_image, color: Colors.white)),
                  )
                      : const Center(child: Text('Brak obrazu', style: TextStyle(color: Colors.white))),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailRow('Authors', item.authors.join(', ')),
                      _buildDetailRow('Rating', '${item.score.toStringAsFixed(2)}/10'),
                      _buildDetailRow('Tags', item.tags.join(', ')),
                      _buildDetailRow('Target audience', item.targetAudience),
                      _buildDetailRow('Status', item.status),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              'Synopsis:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              item.synopsis,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}