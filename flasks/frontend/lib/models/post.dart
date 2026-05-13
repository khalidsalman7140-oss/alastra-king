class Post {
  final String title;
  final String body;
  final String? imageUrl;

  Post({required this.title, required this.body, this.imageUrl});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      title: json['title'] as String,
      body: json['body'] as String,
      imageUrl: json['image_url'] as String?,
    );
  }
}
