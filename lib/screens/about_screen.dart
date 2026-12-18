
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // Student and application details
  static const String studentName = 'Kumal Prabina';
  static const String studentId = '2024791271';
  static const String appName = 'Recipe Explorer';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Profile Photo
              CircleAvatar(
                radius: 55,
                backgroundColor: Colors.orange.shade100,
                backgroundImage: const AssetImage(
                  'assets/images/profile.jpeg',
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                appName,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text('Mobile App Design • Flutter'),

              const Divider(height: 32),

              _infoRow('Student name', studentName),
              _infoRow('Student ID', studentId),
              _infoRow('Data source', 'TheMealDB API'),

              const SizedBox(height: 20),

              const Text(
                'This app lets users browse meal categories, search for recipes, '
                'view ingredients and cooking instructions, and save favorite meals '
                'on their device.',
                textAlign: TextAlign.center,
                style: TextStyle(height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(value),
          ],
        ),
      );
}
