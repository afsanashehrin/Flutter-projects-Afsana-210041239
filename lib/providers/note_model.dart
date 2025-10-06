class Note {
  final int? id; // Sembast key
  final String title;
  final String content;

  Note({this.id, required this.title, required this.content});

  // Convert Note to Map (for Sembast)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
    };
  }

  // Convert Map from Sembast to Note
  factory Note.fromMap(Map<String, dynamic> map, int? id) {
    return Note(
      id: id,
      title: map['title'] as String,
      content: map['content'] as String,
    );
  }
}
