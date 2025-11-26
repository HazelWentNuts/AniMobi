import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_item.dart';

class ApiService {
  static const String _baseUrl = 'https://api.jikan.moe/v4';
  static const int _maxPages = 40;
  static const int _maxItems = 1000;

  Future<List<AnimeItem>> fetchTopAnime() async {
    List<AnimeItem> allAnime = [];

    for (int page = 1; page <= _maxPages; page++) {
      final url = Uri.parse('$_baseUrl/top/anime?page=$page');

      try {
        final response = await http.get(url);

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final List<dynamic> animeListJson = data['data'];

          final pageAnime = animeListJson
              .map((json) => AnimeItem.fromJson(json))
              .toList();

          allAnime.addAll(pageAnime);

          if (allAnime.length >= _maxItems) {
            break;
          }

          await Future.delayed(const Duration(milliseconds: 100));
        } else {
          print('Ostrzeżenie: Nie udało się załadować strony $page. Status: ${response.statusCode}');
          break;
        }
      } catch (e) {
        print('Błąd podczas pobierania strony $page: $e');
        break;
      }
    }

    return allAnime.take(_maxItems).toList();
  }
}