class Book {
  final String id;
  final String title;
  final String author;
  final String excerpt;
  final bool isOfflineAvailable;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.excerpt,
    this.isOfflineAvailable = false,
  });

  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? excerpt,
    bool? isOfflineAvailable,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      excerpt: excerpt ?? this.excerpt,
      isOfflineAvailable: isOfflineAvailable ?? this.isOfflineAvailable,
    );
  }
}

