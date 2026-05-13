class Announcement {
  final String title;
  final String content;
  final bool isLive;

  Announcement({required this.title, required this.content, required this.isLive});

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      title: json['title'] as String,
      content: json['content'] as String,
      isLive: json['is_live'] as bool,
    );
  }
}
