```dart
import 'package:flutter/material.dart'; // Import library Flutter untuk UI

void main() { // Titik awal aplikasi Flutter
  runApp(MyApp()); // Menjalankan widget utama MyApp
}

class MyApp extends StatelessWidget { // Widget utama aplikasi (tidak memiliki state)
  @override
  Widget build(BuildContext context) { // Fungsi build untuk membangun UI
    return MaterialApp( // Widget pembungkus utama aplikasi Flutter
      title: 'Daftar UKM UMSIDA', // Judul aplikasi
      theme: ThemeData( // Tema global aplikasi
        primarySwatch: Colors.indigo, // Warna utama aplikasi
      ),
      home: HomePage(), // Halaman pertama yang ditampilkan
      debugShowCheckedModeBanner: false, // Menghilangkan tulisan 'debug' di pojok kanan atas
    );
  }
}

class UKM { // Model data untuk menyimpan informasi UKM
  final String nama; // Nama UKM
  final String deskripsi; // Deskripsi singkat UKM
  final String gambar; // URL gambar UKM

  UKM({required this.nama, required this.deskripsi, required this.gambar}); // Konstruktor model
}

class HomePage extends StatelessWidget { // Halaman utama aplikasi
  final List<UKM> daftarUKM = [ // Data dummy UKM (hardcoded)
    UKM(
      nama: 'UKM Musik', // Nama UKM
      deskripsi: 'Wadah bagi mahasiswa pecinta musik untuk berkarya, berlatih, dan tampil di berbagai acara kampus.', // Deskripsi UKM
      gambar: 'https://cdn-icons-png.flaticon.com/512/3003/3003948.png', // Gambar UKM Musik
    ),
    UKM(
      nama: 'UKM Futsal', // Nama UKM
      deskripsi: 'Komunitas olahraga untuk mahasiswa yang hobi bermain futsal dan sering mengikuti turnamen antar kampus.', // Deskripsi UKM
      gambar: 'https://cdn-icons-png.flaticon.com/512/3083/3083429.png', // Gambar UKM Futsal
    ),
    UKM(
      nama: 'UKM Pagar Nusa', // Nama UKM
      deskripsi: 'Unit kegiatan bela diri pencak silat yang berfokus pada pelestarian budaya dan pengembangan fisik serta mental.', // Deskripsi UKM
      gambar: 'https://cdn-icons-png.flaticon.com/512/5115/5115822.png', // Gambar UKM Pagar Nusa
    ),
    UKM(
      nama: 'UKM Kewirausahaan', // Nama UKM
      deskripsi: 'Mendorong mahasiswa untuk berpikir kreatif dan inovatif dalam berbisnis serta mengembangkan jiwa entrepreneur.', // Deskripsi UKM
      gambar: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png', // Gambar UKM Kewirausahaan
    ),
  ];

  @override
  Widget build(BuildContext context) { // Membangun tampilan halaman utama
    return Scaffold( // Struktur dasar layar Flutter (AppBar + Body)
      appBar: AppBar( // Bagian atas aplikasi
        title: const Text('Daftar UKM UMSIDA'), // Judul di AppBar
        centerTitle: true, // Menengahkan judul di AppBar
      ),
      body: ListView.builder( // Membuat daftar scrollable
        itemCount: daftarUKM.length, // Jumlah item berdasarkan jumlah UKM
        padding: const EdgeInsets.all(8.0), // Jarak dari tepi layar
        itemBuilder: (context, index) { // Membangun setiap item dalam list
          final ukm = daftarUKM[index]; // Mengambil data UKM berdasarkan index
          return Card( // Widget Card untuk tampilan elegan
            elevation: 4, // Efek bayangan Card
            margin: const EdgeInsets.symmetric(vertical: 8), // Jarak antar Card
            shape: RoundedRectangleBorder( // Membulatkan sudut Card
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile( // Menampilkan 1 baris data UKM
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), // Padding dalam ListTile
              leading: CircleAvatar( // Lingkaran kecil di kiri (gambar UKM)
                radius: 28, // Ukuran lingkaran
                backgroundColor: Colors.indigo.shade100, // Warna latar belakang
                backgroundImage: NetworkImage(ukm.gambar), // Mengambil gambar dari URL
              ),
              title: Text( // Menampilkan nama UKM
                ukm.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold, // Teks tebal
                  fontSize: 16, // Ukuran teks
                ),
              ),
              subtitle: Text( // Menampilkan deskripsi singkat UKM
                ukm.deskripsi,
                maxLines: 2, // Batasi maksimal 2 baris
                overflow: TextOverflow.ellipsis, // Potong teks jika terlalu panjang
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded), // Ikon panah ke kanan
              onTap: () { // Aksi ketika item ditekan
                Navigator.push( // Navigasi ke halaman detail
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(ukm: ukm), // Kirim data UKM ke halaman detail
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

class DetailPage extends StatelessWidget { // Halaman detail UKM
  final UKM ukm; // Menerima data UKM dari halaman utama

  const DetailPage({required this.ukm}); // Konstruktor wajib dengan data UKM

  @override
  Widget build(BuildContext context) { // Membangun UI halaman detail
    return Scaffold(
      appBar: AppBar( // AppBar di halaman detail
        title: Text(ukm.nama), // Menampilkan nama UKM di judul
        centerTitle: true, // Menengahkan judul
      ),
      body: SingleChildScrollView( // Agar halaman bisa di-scroll jika isi banyak
        padding: const EdgeInsets.all(16.0), // Jarak dari tepi layar
        child: Column( // Menyusun elemen secara vertikal
          crossAxisAlignment: CrossAxisAlignment.start, // Teks rata kiri
          children: [
            ClipRRect( // Membuat gambar dengan sudut membulat
              borderRadius: BorderRadius.circular(12),
              child: Image.network( // Menampilkan gambar dari URL
                ukm.gambar, // Gambar UKM
                height: 180, // Tinggi gambar
                width: double.infinity, // Lebar penuh
                fit: BoxFit.contain, // Menyesuaikan ukuran gambar
              ),
            ),
            const SizedBox(height: 16), // Spasi antara gambar dan teks
            Text( // Menampilkan nama UKM
              ukm.nama,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 12), // Spasi antar elemen
            Text( // Menampilkan deskripsi UKM
              ukm.deskripsi,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
            const SizedBox(height: 30), // Spasi sebelum tombol
            Center( // Menempatkan tombol di tengah
              child: ElevatedButton.icon( // Tombol dengan ikon dan teks
                icon: const Icon(Icons.how_to_reg), // Ikon di tombol
                label: const Text(
                  'Daftar Sekarang', // Teks tombol
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom( // Mengatur gaya tombol
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8), // Membulatkan sudut tombol
                  ),
                ),
                onPressed: () { // Aksi ketika tombol ditekan
                  ScaffoldMessenger.of(context).showSnackBar( // Menampilkan notifikasi
                    const SnackBar(
                      content: Text('Pendaftaran Berhasil!'), // Pesan SnackBar
                      duration: Duration(seconds: 2), // Lama muncul SnackBar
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
```