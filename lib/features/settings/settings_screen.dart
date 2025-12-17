
import 'package:flutter/material.dart';
import 'package:myapp/app/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Dark Mode'),
            trailing: Switch(
              value: themeProvider.themeMode == ThemeMode.dark,
              onChanged: (value) {
                themeProvider.toggleTheme();
              },
            ),
          ),
          ListTile(
            title: const Text('System Theme'),
            trailing: Switch(
              value: themeProvider.themeMode == ThemeMode.system,
              onChanged: (value) {
                themeProvider.setSystemTheme();
              },
            ),
          ),
          const Divider(),
          const ListTile(
            title: Text('Account'),
            leading: Icon(Icons.account_circle),
          ),
          const ListTile(
            title: Text('Notifications'),
             leading: Icon(Icons.notifications),
          ),
           const ListTile(
            title: Text('About'),
             leading: Icon(Icons.info),
          ),
        ],
      ),
    );
  }
}
