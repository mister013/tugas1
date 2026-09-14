import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Routing & Navigation',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Layar pertama yang dimuat adalah BerandaScreen
      home: const BerandaScreen(),
    );
  }
}

// LAYAR 1 (Beranda)
class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  // Daftar 3 nama pengguna
  final List<String> users = const ['Andi', 'Budi', 'Citra'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(users[index]),
            onTap: () {
              // Berpindah ke Layar 2 menggunakan Stack Navigation
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailProfilScreen(nama: users[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// LAYAR 2 (Detail Profil)
class DetailProfilScreen extends StatefulWidget {
  final String nama;

  // Menerima data nama dari Layar 1
  const DetailProfilScreen({super.key, required this.nama});

  @override
  State<DetailProfilScreen> createState() => _DetailProfilScreenState();
}

class _DetailProfilScreenState extends State<DetailProfilScreen> {
  // State untuk melacak status follow
  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar memunculkan tombol back (Kembali) secara otomatis
      appBar: AppBar(title: const Text('Detail Profil')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon besar sebagai foto profil
            const Icon(Icons.account_circle, size: 100, color: Colors.blueGrey),
            const SizedBox(height: 16),

            // Text untuk nama pengguna
            Text(
              widget.nama,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Container deskripsi/bio dengan warna pastel dan padding
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 32),
              decoration: BoxDecoration(
                color: Colors.orange.shade100, // Warna pastel
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Ini adalah deskripsi singkat pengguna. Mahasiswa proaktif yang antusias belajar mobile development.',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),

            // ElevatedButton Follow/Following
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                // Warna tombol berubah berdasarkan status
                backgroundColor: isFollowing ? Colors.grey : Colors.blue,
              ),
              onPressed: () {
                setState(() {
                  isFollowing = !isFollowing;
                });
              },
              child: Text(
                // Teks tombol berubah berdasarkan status
                isFollowing ? 'Following' : 'Follow',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
