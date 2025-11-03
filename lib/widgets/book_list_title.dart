import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/models/book.dart';
import '/providers/library_manager.dart';
import '/screens/detail_screen.dart';

class BookListTile extends StatelessWidget {
  final Book book;
  const BookListTile({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final manager = context.watch<LibraryManager>();
    final bookmarked = manager.isBookmarked(book.id);

    return Card(
      child: ListTile(
        title: Text(book.title),
        subtitle: Text(book.author),
        trailing: IconButton(
          icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border),
          onPressed: () => manager.toggleBookmark(book.id),
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
        ),
      ),
    );
  }
}
