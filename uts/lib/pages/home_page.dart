import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/menu_popup.dart'; // biarkan jika kamu sudah punya widget ini

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color primaryBlue = Color(0xFF3F51B5);
  static const Color primaryDeep = Color(0xFF512DA8);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // ===== SLIVER APP BAR (header dengan gambar) =====
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            backgroundColor: primaryBlue,
            elevation: 0,
            titleSpacing: 0,
            title: Row(
              children: [
                const SizedBox(width: 12),
                // logo bulat kecil di kiri
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage('assets/images/inaklug.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Inaklug',
                  style: GoogleFonts.roboto(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            actions: const [MenuPopup()],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // gambar header besar
                  Image.asset(
                    'assets/images/picgedung.png',
                    fit: BoxFit.cover,
                  ),
                  // gradient overlay untuk efek seperti referensi
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.08),
                          Colors.black.withOpacity(0.25),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== BODY =====
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Tentang Kami header (warna biru seperti contoh) ---
                  Text(
                    'Tentang Kami',
                    style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // --- Paragraf singkat ---
                  Text(
                    'INAKLUG adalah Konsultan Pendidikan Internasional di Indonesia '
                    'yang telah membantu lebih dari 3000 mahasiswa Indonesia untuk '
                    'melanjutkan studi ke luar negeri di berbagai jenjang dan bidang.',
                    style: GoogleFonts.roboto(
                      color: Colors.black87,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // --- Gambar besar seperti contoh (rounded corners) ---
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/images/picgedung.png',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 180,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // --- Layanan Kami judul ---
                  Text(
                    'Layanan Kami',
                    style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // --- Grid layanan (1 kolom) ---
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 1,
                    childAspectRatio: 1.5,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    children: [
                      _serviceItem(
                        context,
                        title: 'Studi S1\nBachelor',
                        image: 'assets/images/bachelor.png',
                        overlay: Colors.purple.shade400,
                      ),
                      _serviceItem(
                        context,
                        title: 'Studi S2\nMaster',
                        image: 'assets/images/master.png',
                        overlay: Colors.indigo.shade400,
                      ),
                      _serviceItem(
                        context,
                        title: 'Perawat dan\nCaregiver',
                        image: 'assets/images/nurse2.jpg',
                        overlay: Colors.teal.shade400,
                      ),
                      _serviceItem(
                        context,
                        title: 'Kursus\nBahasa Asing',
                        image: 'assets/images/kursus.png',
                        overlay: Colors.blueGrey.shade600,
                      ),
                      _serviceItem(
                        context,
                        title: 'Konseling\nKarier',
                        image: 'assets/images/phd.jpg',
                        overlay: Colors.indigoAccent.shade200,
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // === Artikel Promosi (Ungu polos, di atas Artikel Terbaru) ===
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: primaryDeep,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'GRATIS KONSELING STUDI DI LUAR NEGERI',
                          style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Dapatkan konsultasi gratis untuk mewujudkan impian kuliah di luar negeri bersama Inaklug!',
                          style: GoogleFonts.roboto(
                            color: Colors.white70,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 38,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Text(
                              'Mulai Konseling',
                              style: GoogleFonts.roboto(
                                color: primaryDeep,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // --- Artikel Terbaru (judul) ---
                  Text(
                    'Artikel Terbaru',
                    style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // artikel 1 (hapus tombol "mulai konseling")
                  _articleCard(
                    context,
                    title: 'PERSIAPAN STUDI DI JERMAN',
                    subtitle: 'Langkah-langkah penting sebelum studi di Jerman.',
                    image: 'assets/images/artikel2.jpg',
                    btnText: 'Baca Selengkapnya',
                  ),

                  const SizedBox(height: 12),

                  // artikel 2
                  _articleCard(
                    context,
                    title: 'PROGRAM STUDI FAVORIT DI JERMAN',
                    subtitle: 'Temukan jurusan unggulan di universitas ternama.',
                    image: 'assets/images/artikel3.jpg',
                    btnText: 'Baca Selengkapnya',
                  ),

                  const SizedBox(height: 28),

                  // footer kecil
                  _footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- HELPERS ----------------

  Widget _serviceItem(BuildContext ctx,
      {required String title, required String image, required Color overlay}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(image, fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  overlay.withOpacity(0.85),
                  overlay.withOpacity(0.45),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _articleCard(BuildContext ctx,
      {required String title,
      required String subtitle,
      required String image,
      required String btnText}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Image.asset(
            image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 180,
          ),
          Positioned(
            left: 16,
            right: 16,
            top: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.roboto(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: GoogleFonts.roboto(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: 160,
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.12),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide.none,
                      ),
                    ),
                    child: Text(
                      btnText,
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _footer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3F51B5), Color(0xFF1A237E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Text(
        'Copyright 2025 - Inaklug Indonesia. Hak Cipta Dilindungi Undang-Undang',
        textAlign: TextAlign.center,
        style: GoogleFonts.roboto(color: Colors.white70, fontSize: 12),
      ),
    );
  }
}

// Satriyo Akbar Maulana
// 41823010133
