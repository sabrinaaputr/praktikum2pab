import 'package:flutter/material.dart';
import 'pinjam_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, dynamic>> kategori = [
    {
      'nama': 'Fiksi & Novel',
      'judul': 'Hujan',
      'penulis': 'Tere Liye',
      'sinopsis': 'Novel tentang persahabatan, cinta, dan kehilangan yang menemani masa remaja hingga dewasa.',
      'rating': 4.5,
    },
    {
      'nama': 'Teknologi & IT',
      'judul': 'Clean Code',
      'penulis': 'Robert C. Martin',
      'sinopsis': 'Panduan menulis kode yang bersih, mudah dipahami, dan mudah dirawat.',
      'rating': 4.8,
    },
    {
      'nama': 'Sains & Matematika',
      'judul': 'A Brief History of Time',
      'penulis': 'Stephen Hawking',
      'sinopsis': 'Perjalanan menakjubkan ke dalam alam semesta, dari big bang hingga lubang hitam.',
      'rating': 4.7,
    },
    {
      'nama': 'Sejarah Dunia',
      'judul': 'Sapiens',
      'penulis': 'Yuval Noah Harari',
      'sinopsis': 'Sejarah singkat umat manusia dari zaman purba hingga era modern.',
      'rating': 4.6,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F3F7),
      appBar: AppBar(
        backgroundColor: const Color(0xffF7F3F7),
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFF3A86FF),
                image: const DecorationImage(
                  image: AssetImage('assets/library.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.black.withOpacity(0.3),
                ),
                child: const Center(
                  child: Text(
                    'Ruang Baca Digital',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pilih Kategori',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: kategori.length,
                itemBuilder: (context, index) {
                  final item = kategori[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffCBE6FF),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.menu_book, color: Color(0xFF3A86FF)),
                        title: Text(
                          item['nama'],
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          item['judul'],
                          style: const TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PinjamPage(
                                judul: item['judul'],
                                penulis: item['penulis'],
                                sinopsis: item['sinopsis'],
                                rating: item['rating'],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}