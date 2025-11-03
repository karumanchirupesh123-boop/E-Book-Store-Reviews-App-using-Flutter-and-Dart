import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_manager.dart';
import '../widgets/book_list_tile.dart';

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final library = context.watch<LibraryManager>().library;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Library',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (library.isEmpty)
            const Expanded(
              child: Center(
                child: Text(
                  'No books added yet.\nStart exploring!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                itemCount: library.length,
                itemBuilder: (context, index) {
                  final book = library[index];
                  return BookListTile(book: book);
                },
              ),
            ),
        ],
      ),
    );
  }
}
