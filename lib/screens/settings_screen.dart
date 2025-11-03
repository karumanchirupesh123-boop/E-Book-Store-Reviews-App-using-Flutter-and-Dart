import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart'; // For ThemeProvider

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _autoDownload = true;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            value: _autoDownload,
            onChanged: (v) => setState(() => _autoDownload = v),
            title: const Text('Auto-download over Wi-Fi'),
          ),
          ListTile(
            title: const Text('Font family'),
            subtitle: const Text('Serif / Sans'),
            onTap: () {},
          ),
          ListTile(
            title: const Text('Sync & backups'),
            subtitle: const Text('Manage sync settings'),
            onTap: () {},
          ),
          SwitchListTile(
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme(value);
            },
            title: const Text('Dark Mode'),
          ),
          const ListTile(
            title: Text('About'),
            subtitle: Text('Version 0.1.0'),
          ),
        ],
      ),
    );
  }
}
