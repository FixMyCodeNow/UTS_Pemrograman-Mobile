import 'package:flutter/material.dart';
import '../widgets/menu_popup.dart';

class ArtikelPage extends StatelessWidget {
  const ArtikelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final articles = [
      {'title': 'Belajar Bahasa Jerman', 'img': 'assets/images/artikel1.jpg'},
      {'title': 'Pariwisata di Jerman 2025', 'img': 'assets/images/artikel2.jpg'},
      {'title': 'Kuliah di HTW Dresden', 'img': 'assets/images/artikel3.jpg'},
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
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: articles.length,
        itemBuilder: (context, i) {
          final a = articles[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Column(
              children: [
                Image.asset(a['img']!, fit: BoxFit.cover),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(a['title']!,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

//Satriyo Akbar Maulana
//41823010133