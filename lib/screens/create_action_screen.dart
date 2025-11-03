import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_manager.dart';
import '../models/book.dart';

class CreateActionScreen extends StatefulWidget {
  const CreateActionScreen({super.key});

  @override
  State<CreateActionScreen> createState() => _CreateActionScreenState();
}

class _CreateActionScreenState extends State<CreateActionScreen> {
  final _title = TextEditingController();
  final _author = TextEditingController();
  final _excerpt = TextEditingController();

  void _save() {
    final title = _title.text.trim();
    if (title.isEmpty) return;
    final manager = context.read<LibraryManager>();
    final book = Book(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      author: _author.text.trim(),
      excerpt: _excerpt.text.trim(),
    );
    manager.addBook(book);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a book / action')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(controller: _title, decoration: const InputDecoration(labelText: 'Title')),
            TextField(controller: _author, decoration: const InputDecoration(labelText: 'Author')),
            TextField(controller: _excerpt, decoration: const InputDecoration(labelText: 'Excerpt'), maxLines: 4),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
