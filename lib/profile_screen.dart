import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),

          // Foto profil bulat
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.grey.shade200,
            child: ClipOval(
              child: Image.asset(
                'assets/profile.jpg',
                width: 95,
                height: 95,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // List info profil dengan divider
          _infoTile(Icons.person_outline, 'Sabrina Putri Amelia'),
          _infoTile(Icons.phone_outlined, '1462300130'),
          _infoTile(Icons.email_outlined, 'sabrina@gmail.com'),
          _infoTile(Icons.location_on_outlined, 'Surabaya'),
          _infoTile(Icons.camera_alt_outlined, 'sabrina_amelia'),
        ],
      ),
    );
  }

  Widget _infoTile(IconData icon, String text) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFF3A86FF), size: 22),
              const SizedBox(width: 16),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1, color: Colors.grey.shade200),
      ],
    );
  }
}