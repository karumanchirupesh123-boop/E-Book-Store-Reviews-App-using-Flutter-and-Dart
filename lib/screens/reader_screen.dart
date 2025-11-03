import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../providers/library_manager.dart';

class ReaderScreen extends StatefulWidget {
  final Book book;
  const ReaderScreen({super.key, required this.book});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  double _fontSize = 16;
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    final manager = context.watch<LibraryManager>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title, style: const TextStyle(fontSize: 16)),
        actions: [
          IconButton(icon: Icon(_dark ? Icons.light_mode : Icons.dark_mode), onPressed: () => setState(() => _dark = !_dark)),
          IconButton(icon: const Icon(Icons.bookmark), onPressed: () => manager.toggleBookmark(widget.book.id)),
        ],
      ),
      body: Container(
        color: _dark ? Colors.black : null,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  widget.book.excerpt * 120,
                  style: TextStyle(fontSize: _fontSize, height: 1.6, color: _dark ? Colors.white70 : Colors.black87),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: () => setState(() => _fontSize = (_fontSize - 2).clamp(10, 48)), icon: const Icon(Icons.remove)),
                Text('${_fontSize.toInt()}'),
                IconButton(onPressed: () => setState(() => _fontSize = (_fontSize + 2).clamp(10, 48)), icon: const Icon(Icons.add)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
