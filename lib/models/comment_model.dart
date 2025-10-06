class CommentModel {
  final String by;
  final String text;
  final int id;
  final List<int> kids;

  CommentModel({
    required this.by,
    required this.text,
    required this.id,
    required this.kids,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      by: json['by'] ?? 'Anonymous',
      text: (json['text'] ?? '').replaceAll(RegExp(r'<[^>]*>'), ''), // remove HTML tags
      id: json['id'],
      kids: (json['kids'] as List?)?.cast<int>() ?? [],
    );
  }
}
