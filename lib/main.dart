import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Event dan State',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BerandaScreen(),
    );
  }
}

// SCREEN 1: Beranda / Katalog (StatelessWidget)
class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  // Data Katalog
  final List<Map<String, String>> katalog = const [
    {'nama': 'Paket Basic', 'harga': 'Rp 1.000.000'},
    {'nama': 'Paket Pro', 'harga': 'Rp 2.500.000'},
    {'nama': 'Paket Enterprise', 'harga': 'Rp 5.000.000'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Katalog Layanan')),
      body: ListView.builder(
        itemCount: katalog.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.blue),
              title: Text(katalog[index]['nama']!),
              subtitle: Text(katalog[index]['harga']!),
              onTap: () {
                // Stack Navigation ke Screen 2
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailKatalogScreen(
                      nama: katalog[index]['nama']!,
                      harga: katalog[index]['harga']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// SCREEN 2: Detail Katalog (StatefulWidget)
class DetailKatalogScreen extends StatefulWidget {
  final String nama;
  final String harga;

  const DetailKatalogScreen({
    super.key,
    required this.nama,
    required this.harga,
  });

  @override
  State<DetailKatalogScreen> createState() => _DetailKatalogScreenState();
}

class _DetailKatalogScreenState extends State<DetailKatalogScreen> {
  // Variabel State
  bool isFavorit = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar otomatis memunculkan tombol Back
      appBar: AppBar(title: const Text('Detail Katalog')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.devices, size: 100, color: Colors.blueGrey),
            const SizedBox(height: 16),

            Text(
              widget.nama,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              widget.harga,
              style: const TextStyle(fontSize: 18, color: Colors.green),
            ),
            const SizedBox(height: 16),

            // Container dengan warna pastel dan padding
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 32),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Deskripsi lengkap mengenai paket layanan ini. Cocok untuk menunjang produktivitas Anda.',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),

            // Implementasi Event (onPressed) & State (isFavorit)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isFavorit ? Colors.red : Colors.blue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              onPressed: () {
                setState(() {
                  isFavorit = !isFavorit;
                });
              },
              child: Text(
                isFavorit ? 'Hapus dari Favorit' : 'Tambah ke Favorit',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
