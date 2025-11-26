class AnimeItem {
  final int id;
  final String title;
  final String imageUrl;
  final double score;
  final String synopsis;
  final List<String> authors;
  final List<String> tags;
  final String targetAudience;
  final String status;

  AnimeItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.score,
    required this.synopsis,
    required this.authors,
    required this.tags,
    required this.targetAudience,
    required this.status,
  });

  factory AnimeItem.fromJson(Map<String, dynamic> json) {

    final authorsList = (json['authors'] as List? ?? [])
        .map((author) => author['name'].toString())
        .toList();

    final tagsList = (json['genres'] as List? ?? [])
        .map((genre) => genre['name'].toString())
        .toList();

    final targetAudience = (json['demographics'] as List? ?? [])
        .map((demo) => demo['name'].toString())
        .join(', ');

    return AnimeItem(
      id: json['mal_id'] ?? 0,
      title: json['title'] ?? 'Brak tytułu',
      imageUrl: json['images']?['jpg']?['image_url'] ?? '',
      score: (json['score'] as num?)?.toDouble() ?? 0.0,
      synopsis: json['synopsis'] ?? 'Brak opisu.',
      authors: authorsList,
      tags: tagsList,
      targetAudience: targetAudience.isNotEmpty ? targetAudience : 'Brak danych',
      status: json['status'] ?? 'Brak danych',
    );
  }
}