import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Frequently asked', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ExpansionTile(
              title: Text('How do I download a book for offline reading?'),
              children: [Padding(padding: EdgeInsets.all(8), child: Text('Open the book detail and use the download action.'))],
            ),
            ExpansionTile(
              title: Text('How do I backup my library?'),
              children: [Padding(padding: EdgeInsets.all(8), child: Text('Enable sync in settings (placeholder).'))],
            ),
            ExpansionTile(
              title: Text('Contact support'),
              children: [Padding(padding: EdgeInsets.all(8), child: Text('Email support@ereader.app'))],
            ),
          ],
        ),
      ),
    );
  }
}
