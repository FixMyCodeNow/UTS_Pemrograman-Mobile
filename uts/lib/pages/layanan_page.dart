import 'package:flutter/material.dart';
import '../widgets/menu_popup.dart';

class LayananPage extends StatelessWidget {
  const LayananPage({super.key});

  @override
  Widget build(BuildContext context) {
    final layanan = [
      {
        'title': 'Studi S1 Bachelor',
        'img': 'assets/images/bachelor.png',
      },
      {
        'title': 'Studi S2 Master',
        'img': 'assets/images/master.png',
      },
      {
        'title': 'Persiapan Ausbuildung',
        'img': 'assets/images/ausbildung.jpg',
      },
      {
        'title': 'Kursus Bahasa Asing',
        'img': 'assets/images/bahasajerman.png',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/images/inaklug.png', height: 30),
            const SizedBox(width: 8),
            const Text('Inaklug'),
          ],
        ),
        backgroundColor: const Color(0xFF3F51B5),
        actions: const [MenuPopup()],
      ),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: layanan.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final item = layanan[index];
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Gambar background
                  Image.asset(item['img']!, fit: BoxFit.cover),
                  // Overlay ungu transparan
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF673AB7).withOpacity(0.6),
                          const Color(0xFF512DA8).withOpacity(0.6),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  // Teks di tengah
                  Center(
                    child: Text(
                      item['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Satriyo Akbar Maulana
// 41823010133