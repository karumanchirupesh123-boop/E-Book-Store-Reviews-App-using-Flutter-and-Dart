import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../providers/library_manager.dart';
import 'reader_screen.dart';

class DetailScreen extends StatelessWidget {
  final Book? book;
  const DetailScreen({super.key, this.book});

  @override
  Widget build(BuildContext context) {
    final manager = context.watch<LibraryManager>();
    final b = book ?? manager.library.first;
    final bookmarked = manager.isBookmarked(b.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(b.title),
        actions: [
          IconButton(
            icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () => manager.toggleBookmark(b.id),
          ),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'toggle_offline') manager.toggleOffline(b.id);
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'toggle_offline',
                child: Text(b.isOfflineAvailable ? 'Remove offline' : 'Download for offline'),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(b.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('by ${b.author}', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(b.excerpt * 20),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReaderScreen(book: b))),
                  icon: const Icon(Icons.chrome_reader_mode),
                  label: const Text('Read'),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () => manager.toggleBookmark(b.id),
                  icon: const Icon(Icons.bookmark),
                  label: const Text('Bookmark'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
