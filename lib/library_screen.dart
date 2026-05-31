import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  static const List<Map<String, dynamic>> books = [
    {'title': 'Fiksi & Novel',      'color': Color(0xFF6C63FF)},
    {'title': 'Teknologi & IT',     'color': Color(0xFF3A86FF)},
    {'title': 'Sains & Matematika', 'color': Color(0xFF06D6A0)},
    {'title': 'Sejarah Dunia',      'color': Color(0xFFFFB703)},
    {'title': 'Kesehatan',          'color': Color(0xFFEF476F)},
    {'title': 'Bahasa & Sastra',    'color': Color(0xFFFF6B6B)},
  ];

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
          'Pustaka',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: books.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final book = books[index];
            final color = book['color'] as Color;
            return Container(
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.3), width: 1.5),
              ),
              child: Center(
                child: Text(
                  book['title'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: color.withOpacity(0.85),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}