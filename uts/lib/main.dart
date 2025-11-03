import 'package:flutter/material.dart';
import 'package:uts/pages/artikel.dart';
import 'package:uts/pages/hubungi_kami.dart';
import 'pages/home_page.dart';
import 'pages/company_page.dart';
import 'pages/layanan_page.dart';


void main() {
  runApp(const InaklugApp());
}

class InaklugApp extends StatelessWidget {
  const InaklugApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inaklug',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
      routes: {
        '/home': (_) => const HomePage(),
        '/company': (_) => const CompanyPage(),
        '/layanan': (_) => const LayananPage(),
        '/artikel': (_) => const ArtikelPage(),
        '/hubungi': (_) => const HubungiKamiPage(),
      },
    );
  }
}


//Satriyo Akbar Maulana
//41823010133