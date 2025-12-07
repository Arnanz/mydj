import 'package:flutter/material.dart';
import 'package:mydj/data/login_info.dart';
import 'package:mydj/pages/lihat_jurnal_page.dart';
import 'package:mydj/pages/buat_jurnal_page.dart';
import 'package:mydj/pages/akun_page.dart';
import 'package:mydj/pages/tentang_aplikasi_page.dart';

class SimpleHomePage extends StatefulWidget {
  const SimpleHomePage({super.key, required this.title});
  final String title;

  @override
  State<StatefulWidget> createState() {
    return _SimpleHomePageState();
  }
}

class _SimpleHomePageState extends State<SimpleHomePage> {
  void _openLihatJurnalPage(BuildContext context)
  {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LihatJurnalPage(title: 'Lihat Jurnal') // Halaman kedua (Widget)
    ),
    );
  }
  void _openBuatJurnalPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BuatJurnalPage(title: 'Buat Jurnal'),
      ),
    );
  }

  void _openAkunPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => akunPage(title: 'Akun'),
      ),
    );
  }

  void _openTentangAplikasiPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => tentangAplikasiPage(title: 'Tentang Aplikasi'),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column( // 👈 Bungkus semuanya ke dalam Column
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
                'assets/images/logo_kemdikbud.png',
                width: 150,
                height: 150
            ),
            const SizedBox(height: 40),
            // Baris pertama: dua tombol sejajar
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _openLihatJurnalPage(context),
                  child: const Text('Lihat Jurnal'),
                ),

                const SizedBox(width: 20),
                ElevatedButton(
                    onPressed: () => _openBuatJurnalPage(context),
                    child: const Text('Buat Jurnal'),
                ),
              ],
            ),
            const SizedBox(height: 20), // 👈 Jarak antar baris
            // Baris kedua: dua tombol baru di bawah
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _openAkunPage(context),
                  child: const Text('Akun'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () => _openTentangAplikasiPage(context),
                  child: const Text('Tentang Aplikasi'),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}
