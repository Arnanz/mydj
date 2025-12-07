import 'package:flutter/material.dart';
import 'package:mydj/pages/login_page.dart';
import 'package:mydj/pages/simple_home_page.dart';
import 'package:mydj/data/data_provider.dart';
import 'package:mydj/pages/startup_page.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(
      ChangeNotifierProvider( // <-- Tambahkan ini.
          create: (context) => DataProvider(),
          child: MyApp(), // <-- Sekarang widget utama aplikasi kita menjadi child dari Provider.
      )
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'MyDJ',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const StartupPage() // <-- Kita ganti dengan halaman login yang kita buat
    );
  }
}