enum Sender { user, bot }

class ChatMessage {
  final String id;
  final String sessionId; // NEW: Link to chat session
  final Sender sender;
  final String text;
  final DateTime createdAt;

  ChatMessage({
    required this.id,
    required this.sessionId,
    required this.sender,
    required this.text,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'sessionId': sessionId,
        'sender': sender.name,
        'text': text,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
      id: json['id'],
      sessionId: json['sessionId'],
      sender: Sender.values.firstWhere(
        (e) => e.name == json['sender'],
        orElse: () => Sender.user,
      ),
      text: json['text'],
      createdAt: DateTime.parse(json['createdAt']),
    );
}