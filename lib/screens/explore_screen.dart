import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_manager.dart';
import '../widgets/book_list_title.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final manager = context.watch<LibraryManager>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Explore', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: manager.library.length,
                itemBuilder: (_, i) => BookListTile(book: manager.library[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
