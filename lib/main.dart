import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// Aplikasi Daftar UKM UMSIDA (Versi Mobile Friendly)
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar UKM UMSIDA',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: HomePage(),
      debugShowCheckedModeBanner: false, // Menghilangkan label debug
    );
  }
}

/// Model Data UKM
class UKM {
  final String nama;
  final String deskripsi;
  final String gambar; // Menyimpan URL atau path gambar

  UKM({required this.nama, required this.deskripsi, required this.gambar});
}

/// Halaman Utama
class HomePage extends StatelessWidget {
  // Data Dummy UKM (Hardcoded)
  final List<UKM> daftarUKM = [
    UKM(
      nama: 'UKM Musik',
      deskripsi:
          'Wadah bagi mahasiswa pecinta musik untuk berkarya, berlatih, dan tampil di berbagai acara kampus.',
      gambar:
          'https://cdn-icons-png.flaticon.com/512/3003/3003948.png', // ikon musik
    ),
    UKM(
      nama: 'UKM Futsal',
      deskripsi:
          'Komunitas olahraga untuk mahasiswa yang hobi bermain futsal dan sering mengikuti turnamen antar kampus.',
      gambar:
          'https://cdn-icons-png.flaticon.com/512/3083/3083429.png', // ikon futsal
    ),
    UKM(
      nama: 'UKM Pagar Nusa',
      deskripsi:
          'Unit kegiatan bela diri pencak silat yang berfokus pada pelestarian budaya dan pengembangan fisik serta mental.',
      gambar:
          'https://cdn-icons-png.flaticon.com/512/5115/5115822.png', // ikon silat
    ),
    UKM(
      nama: 'UKM Kewirausahaan',
      deskripsi:
          'Mendorong mahasiswa untuk berpikir kreatif dan inovatif dalam berbisnis serta mengembangkan jiwa entrepreneur.',
      gambar:
          'https://cdn-icons-png.flaticon.com/512/3135/3135715.png', // ikon bisnis
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar UKM UMSIDA'), centerTitle: true),
      body: ListView.builder(
        itemCount: daftarUKM.length,
        padding: const EdgeInsets.all(8.0),
        itemBuilder: (context, index) {
          final ukm = daftarUKM[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.indigo.shade100,
                backgroundImage: NetworkImage(ukm.gambar),
              ),
              title: Text(
                ukm.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                ukm.deskripsi,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: () {
                // Navigasi ke halaman detail
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DetailPage(ukm: ukm)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// Halaman Detail UKM
class DetailPage extends StatelessWidget {
  final UKM ukm;

  const DetailPage({required this.ukm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ukm.nama), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar UKM di bagian atas
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                ukm.gambar,
                height: 180,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            // Judul UKM
            Text(
              ukm.nama,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 12),
            // Deskripsi UKM
            Text(
              ukm.deskripsi,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
            const SizedBox(height: 30),
            // Tombol Daftar
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.how_to_reg),
                label: const Text(
                  'Daftar Sekarang',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Pendaftaran Berhasil!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
