import 'package:flutter/material.dart';
import '../models/anime_item.dart';

class FavoritesProvider with ChangeNotifier {
  final List<AnimeItem> _favorites = [];

  List<AnimeItem> get favorites => _favorites;

  bool isFavorite(AnimeItem item) {
    return _favorites.any((favItem) => favItem.id == item.id);
  }

  void toggleFavorite(AnimeItem item) {
    if (isFavorite(item)) {
      _favorites.removeWhere((favItem) => favItem.id == item.id);
    } else {
      _favorites.add(item);
    }
    notifyListeners();
  }
}