class Episode {
  final String id;
  final String title;
  final String description;
  final String audioUrl;
  final String imageUrl;
  final Duration duration;
  final DateTime publishDate;

  Episode({
    required this.id,
    required this.title,
    required this.description,
    required this.audioUrl,
    required this.imageUrl,
    required this.duration,
    required this.publishDate,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      audioUrl: json['audioUrl'],
      imageUrl: json['imageUrl'],
      duration: Duration(seconds: json['duration']),
      publishDate: DateTime.parse(json['publishDate']),
    );
  }
}