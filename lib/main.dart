import 'package:flutter/material.dart';
import 'pages/ana_sayfa.dart';

void main() {
  runApp(const DovizUygulamasi());
}

// Uygulamanın ana sınıfı
class DovizUygulamasi extends StatelessWidget {
  const DovizUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Döviz & Altın Uygulaması",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light, // Açık tema
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark, // Koyu tema
      ),
      home: const AnaSayfa(),
    );
  }
}
