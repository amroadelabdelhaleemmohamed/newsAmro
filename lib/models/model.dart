class NewsModel {
  final String title;
  final String summary;
  final String content;
  final String imageUrl;
  final String? id;
  final String? createdAt;
  final String author;
  final String category;

  NewsModel({
    required this.title,
    required this.summary,
    required this.content,
    required this.imageUrl,
    this.id,
    this.createdAt,
    required this.author,
    required this.category,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    //استقبال
    return NewsModel(
      title: json['title'] ?? '',
      summary: json['summary'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['image_url'] ?? '',
      id: json['id'] ?? '',
      createdAt: json['created_at'] ?? '',
      author: json['author'] ?? '',
      category: json['category'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    //ارسال
    return {
      'title': title,
      'summary': summary,
      'content': content,
      'image_url': imageUrl,
      if (id != null) 'id': id,
      //if (createdAt != null) 'created_at': createdAt,
      'author': author,
      'category': category,
    };
  }
}
