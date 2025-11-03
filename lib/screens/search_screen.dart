import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_manager.dart';
import '../widgets/book_list_title.dart'; // <-- add this import


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final manager = context.watch<LibraryManager>();
    final results = manager.library.where((b) {
      final t = '${b.title} ${b.author} ${b.excerpt}'.toLowerCase();
      return t.contains(_query.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search books, authors...'),
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: results.length,
                itemBuilder: (_, i) => BookListTile(book: results[i]),
              ),
            )
          ],
        ),
      ),
    );
  }
}
