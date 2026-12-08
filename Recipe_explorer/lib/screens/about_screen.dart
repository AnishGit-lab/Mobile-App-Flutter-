import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const AboutScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('About MoM Recipe')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const SizedBox(height: 15),
          Center(
            child: CircleAvatar(
              radius: 65,
              backgroundColor: theme.colorScheme.primaryContainer,
              backgroundImage: const AssetImage(
                'assets/images/MY_pp_Photo.jpg',
              ),
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              'MoM Recipe',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'Discover, cook and enjoy delicious recipes.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 28),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Developer Information',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.person_outline),
                    title: Text('Name'),
                    subtitle: Text('Kandel Anish'),
                  ),
                  const Divider(),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.badge_outlined),
                    title: Text('Student ID'),
                    subtitle: Text('2024891090'),
                  ),
                  const Divider(),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.school_outlined),
                    title: Text('Application'),
                    subtitle: Text('Mobile App Design - Flutter'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: SwitchListTile(
              secondary: Icon(
                isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
              title: const Text('Dark Mode'),
              subtitle: const Text('Change the application appearance'),
              value: isDarkMode,
              onChanged: onThemeChanged,
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              'Made with Flutter ❤️',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}