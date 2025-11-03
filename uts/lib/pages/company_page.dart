import 'package:flutter/material.dart';
import '../widgets/menu_popup.dart';

class CompanyPage extends StatelessWidget {
  const CompanyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/images/inaklug.png', height: 30),
            const SizedBox(width: 8),
            const Text('Inaklug'),
          ],
        ),
        actions: const [MenuPopup()],
        backgroundColor: const Color(0xFF3F51B5),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF3F51B5), Color(0xFF512DA8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔹 Ganti bagian "Tentang Kami" jadi Stack seperti di contoh
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/dresden2.jpg',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 160,
                ),
              ),
              Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.2),
                      Colors.black.withOpacity(0.4),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              const Text(
                'Tentang Kami',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
     const SizedBox(height: 16),
const Text(
  'PROFIL',
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),
const SizedBox(height: 6),
const Text(
  'Didedikasikan pada tahun 2018, ini membuktikan bahwa INAKLUG merupakan konsultan pendidikan internasional yang berpengalaman, terpercaya, dan juga memiliki jaringan lembaga terkemuka serta mitra dari anak-anak muda Indonesia untuk menuntut ilmu di berbagai negara maju dunia.',
  style: TextStyle(height: 1.5),
),
const SizedBox(height: 16),


          // 🔹 Bagian Visi & Misi tetap seperti semula
          section('Visi', 'assets/images/visi.png',
              'Membangun Sumber Daya Indonesia yang memepunyai daya saing tinggi, secara internasional untuk menghadapi persaingan di era globalisasi serta membangun karakter pemimpin indonesia masa depan yang tangguh, mandiri dan profesional.'),
          section('Misi', 'assets/images/misi.png',
              'membangun sumber daya indonesia yang mempunyai daya saing tinggi , tangguh secara internasional untuk menghadapi persaingan di era globalisasi serta membangun karakter pemimpin indonesia di masa depan yang tangguh , mandiri , dan profesional'),
        ],
      ),
    );
  }

  Widget section(String title, String img, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(img, fit: BoxFit.cover),
        ),
        const SizedBox(height: 8),
        Text(desc),
      ],
    );
  }
}

// Satriyo Akbar Maulana
// 41823010133
