import 'package:flutter/material.dart';
import '../services/api_servis.dart';
import '../models/doviz_model.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaDurum();
}

class _AnaSayfaDurum extends State<AnaSayfa> {
  final ApiServis apiServis = ApiServis();
  late Future<List<Doviz>> gelecektekiDovizler;

  @override
  void initState() {
    super.initState();
    gelecektekiDovizler = apiServis.dovizleriGetir();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("💱 Döviz & Altın Uygulaması"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueGrey, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FutureBuilder<List<Doviz>>(
          future: gelecektekiDovizler,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Hata: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("Veri bulunamadı"));
            } else {
              final dovizler = snapshot.data!;
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: dovizler.length,
                itemBuilder: (context, index) {
                  final doviz = dovizler[index];
                  return Card(
                    elevation: 6,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.monetization_on,
                          color: Colors.amber, size: 32),
                      title: Text(
                        doviz.ad,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Text(
                        "Fiyat: ${doviz.fiyat.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 0, 0, 0),
                        ),
                      ),
                      trailing: const Icon(Icons.trending_up,
                          color: Colors.green),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
