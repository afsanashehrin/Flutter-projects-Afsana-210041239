class StoryModel {
  final String by;
  final int id;
  final int score;
  final int time;
  final String title;
  final String type;
  final String? url;
  final int descendants;
  final List<int> kids; // <-- ADD THIS LINE

  StoryModel({
    required this.by,
    required this.id,
    required this.score,
    required this.time,
    required this.title,
    required this.type,
    this.url,
    required this.descendants,
    required this.kids,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      by: json['by'] ?? 'Anonymous',
      id: json['id'] ?? 0,
      score: json['score'] ?? 0,
      time: json['time'] ?? 0,
      title: json['title'] ?? 'No title',
      type: json['type'] ?? '',
      url: json['url'],
      descendants: json['descendants'] ?? 0,
      kids: (json['kids'] as List?)?.cast<int>() ?? [],
    );
  }

  Map<String, dynamic> toJson() => {
        'by': by,
        'id': id,
        'score': score,
        'time': time,
        'title': title,
        'type': type,
        'url': url,
        'descendants': descendants,
        'kids': kids,
      };
}
