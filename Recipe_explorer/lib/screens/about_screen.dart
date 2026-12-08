
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const AboutScreen({
    super.key,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About MoM Recipe')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 12),
          Center(
            child: CircleAvatar(
              radius: 65,
              backgroundImage:
                  const AssetImage('assets/images/MY_pp_Photo.jpg'),
              backgroundColor: Colors.black12,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'MoM Recipe',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Discover recipes from around the world.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 28),
          const Card(
            child: ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Student Name'),
              subtitle: Text('Kandel Anish'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.badge_outlined),
              title: Text('Student ID'),
              subtitle: Text('2024891090'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.school_outlined),
              title: Text('Course'),
              subtitle: Text('Mobile App Design (Flutter)'),
            ),
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark Mode'),
            value: darkMode,
            onChanged: onDarkModeChanged,
          ),
          const SizedBox(height: 20),
          const Text(
            'Recipe data provided by TheMealDB.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
