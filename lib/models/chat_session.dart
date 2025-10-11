class ChatSession {
  final String id;
  final String title;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String conversationContext; // NEW: Store conversation topic/context

  ChatSession({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    this.conversationContext = '', // NEW: Default empty context
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'conversationContext': conversationContext, // NEW: Save context
      };

  factory ChatSession.fromJson(Map<String, dynamic> json) => ChatSession(
        id: json['id'],
        title: json['title'],
        createdAt: DateTime.parse(json['createdAt']),
        updatedAt: DateTime.parse(json['updatedAt']),
        conversationContext: json['conversationContext'] ?? '', // NEW: Load context
      );

  // NEW: Method to update conversation context
  ChatSession copyWith({
    String? title,
    DateTime? updatedAt,
    String? conversationContext,
  }) {
    return ChatSession(
      id: id,
      title: title ?? this.title,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      conversationContext: conversationContext ?? this.conversationContext,
    );
  }
}