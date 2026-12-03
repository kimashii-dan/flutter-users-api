import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../profile/profile_screen.dart';
import 'about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _hosts = ['jsonplaceholder.typicode.com', 'example.invalid'];

  Future<void> _pickHost(BuildContext context) async {
    final host = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('API host'),
        children: [
          for (final h in _hosts)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, h),
              child: Text(h),
            ),
        ],
      ),
    );
    if (host == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('api_host', host);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Profile'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
            ),
          ),
          ListTile(
            title: const Text('About'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
            ),
          ),
          if (kDebugMode)
            ListTile(
              title: const Text('Developer: API host'),
              onTap: () => _pickHost(context),
            ),
        ],
      ),
    );
  }
}
