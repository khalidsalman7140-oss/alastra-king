class Message {
  final String sender;
  final String text;
  final DateTime createdAt;

  Message({required this.sender, required this.text, required this.createdAt});

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      sender: json['sender'] as String,
      text: json['content'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
