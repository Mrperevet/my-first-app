import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// MAIN APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Team Project',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),
        useMaterial3: true,
      ),
      home: const ProfileListPage(),
    );
  }
}

// MAIN SCREEN
class ProfileListPage extends StatelessWidget {
  const ProfileListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> profiles = [
      {
        'name': 'Perevet',
        'role': 'Mobile development student',
      },
      {
        'name': 'Amina',
        'role': 'UI designer',
      },
      {
        'name': 'Joel',
        'role': 'Backend developer',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Team Project'),
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Meet Our Team',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Our team members and their responsibilities.',
            style: TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 15),

          // Display three profiles
          ...profiles.map(
            (profile) => ProfileCard(
              name: profile['name']!,
              role: profile['role']!,
            ),
          ),

          const SizedBox(height: 16),

          // Static project information
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'About Our Project',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'This is our mobile application '
                    'development team project. '
                    'We work together to create '
                    'useful mobile applications.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// PROFILE CARD WIDGET
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
  });

  final String name;
  final String role;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              child: Icon(Icons.person),
            ),

            const SizedBox(width: 16),

            // Expanded prevents horizontal overflow
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    role,
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}