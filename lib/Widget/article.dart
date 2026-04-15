class Article {
  final String? id;
  final String title;
  final String author;
  final String content;

  Article({
    this.id,
    required this.title,
    required this.author,
    required this.content,
  });

  factory Article.fromFirestore(Map<String, dynamic> data, String? id) {
    return Article(
      id: id,
      title: data['title'] ?? '',
      author: data['author'] ?? '',
      content: data['content'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'author': author,
      'content': content,
    };
  }
}