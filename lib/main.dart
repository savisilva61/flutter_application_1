import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile'),
          backgroundColor: const Color.fromARGB(255, 3, 46, 81),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: const [
              // Profile Picture
              CircleAvatar(radius: 60, backgroundImage: AssetImage('')),
              SizedBox(height: 15),

              // Name
              Text(
                'Savindi Silva',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              // Email
              Text(
                'savindi@email.com',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              SizedBox(height: 30),

              // Info Cards
              ProfileTile(icon: Icons.phone, text: '+94 77 123 4567'),
              ProfileTile(icon: Icons.location_on, text: 'Sri Lanka'),
              ProfileTile(icon: Icons.school, text: 'Computer Science Student'),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Widget for profile info
class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String text;

  const ProfileTile({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(text),
      ),
    );
  }
}
