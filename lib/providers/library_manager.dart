import 'package:flutter/foundation.dart';
import '../models/book.dart';

class LibraryManager extends ChangeNotifier {
  final List<Book> _library = [];
  final Set<String> _bookmarks = {};

  List<Book> get library => List.unmodifiable(_library);
  Set<String> get bookmarks => Set.unmodifiable(_bookmarks);

  LibraryManager() {
    seedSample();
  }

  void seedSample() {
    if (_library.isNotEmpty) return;
    _library.addAll([
      Book(
        id: '1',
        title: 'The Flutter Way',
        author: 'A. Developer',
        excerpt: 'A guide to building apps with Flutter...',
        isOfflineAvailable: true,
      ),
      Book(
        id: '2',
        title: 'Dart for Designers',
        author: 'B. Coder',
        excerpt: 'Learn Dart from zero to hero...',
      ),
      Book(
        id: '3',
        title: 'UI Design Patterns',
        author: 'C. Architect',
        excerpt: 'Patterns make scalable UI...',
      ),
    ]);
  }

  void addBook(Book book) {
    _library.add(book);
    notifyListeners();
  }

  void toggleBookmark(String id) {
    if (_bookmarks.contains(id)) {
      _bookmarks.remove(id);
    } else {
      _bookmarks.add(id);
    }
    notifyListeners();
  }

  bool isBookmarked(String id) => _bookmarks.contains(id);

  void toggleOffline(String id) {
    final index = _library.indexWhere((b) => b.id == id);
    if (index != -1) {
      final book = _library[index];
      _library[index] = book.copyWith(isOfflineAvailable: !book.isOfflineAvailable);
      notifyListeners();
    }
  }
}
