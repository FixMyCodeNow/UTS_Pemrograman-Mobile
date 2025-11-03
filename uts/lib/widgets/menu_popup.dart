import 'package:flutter/material.dart';

class MenuPopup extends StatelessWidget {
  const MenuPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu),
      onPressed: () {
        showDialog(
          context: context,
          barrierColor: Colors.black26,
          builder: (_) {
            return Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.45,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header: logo dan tombol close
                              Row(
                                children: [
                                  Image.asset('assets/images/inaklug.png',
                                      height: 40),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Inaklug',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () => Navigator.pop(context),
                                  )
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Daftar menu
                              menuItem(context, 'HOME', '/home'),
                              menuItem(context, 'TENTANG KAMI', '/company'),
                              menuItem(context, 'LAYANAN KAMI', '/layanan'),
                              menuItem(context, 'ARTIKEL', '/artikel'),
                              menuItem(context, 'HUBUNGI KAMI', '/hubungi'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget menuItem(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
          Navigator.pushNamed(context, route);
        },
        child: Text(
          title,
          style: const TextStyle(
              color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}


//Satriyo Akbar Maulana
//41823010133