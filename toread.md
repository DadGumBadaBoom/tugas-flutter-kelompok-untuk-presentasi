# Penjelasan Kode Flutter: Aplikasi Daftar UKM UMSIDA

File ini berfungsi untuk membantu menjelaskan kode Flutter baris demi baris saat presentasi tugas.

---

## 1. Struktur Dasar Aplikasi

```dart
void main() {
  runApp(MyApp());
}
```
- Fungsi `main()` adalah titik awal aplikasi Flutter.
- `runApp(MyApp())` menjalankan widget utama yang akan membangun UI aplikasi.

---

## 2. Widget Utama: `MyApp`

```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar UKM UMSIDA',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
```

- `MyApp` adalah widget utama yang menggunakan `MaterialApp`.
- `title` menentukan judul aplikasi.
- `theme` mengatur tema warna utama.
- `home` menunjuk ke halaman awal aplikasi (`HomePage`).
- `debugShowCheckedModeBanner` diset `false` agar tulisan *debug* di pojok layar hilang.

---

## 3. Model Data UKM

```dart
class UKM {
  final String nama;
  final String deskripsi;
  final String gambar;

  UKM({required this.nama, required this.deskripsi, required this.gambar});
}
```

- Model `UKM` digunakan untuk menyimpan data setiap Unit Kegiatan Mahasiswa.
- Setiap objek UKM memiliki tiga atribut: nama, deskripsi, dan gambar.

---

## 4. Halaman Utama (`HomePage`)

```dart
class HomePage extends StatelessWidget {
  final List<UKM> daftarUKM = [ ... ];
```

- `HomePage` menampilkan daftar UKM dalam bentuk list.
- `daftarUKM` berisi data dummy UKM yang dibuat langsung (hardcoded).

### ListView dan Card

```dart
ListView.builder(
  itemCount: daftarUKM.length,
  itemBuilder: (context, index) {
    final ukm = daftarUKM[index];
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundImage: NetworkImage(ukm.gambar)),
        title: Text(ukm.nama),
        subtitle: Text(ukm.deskripsi, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: Icon(Icons.arrow_forward_ios_rounded),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(ukm: ukm),
            ),
          );
        },
      ),
    );
  },
)
```

- `ListView.builder` menampilkan daftar UKM berdasarkan jumlah data.
- `Card` membuat tampilan tiap item lebih rapi dan terpisah.
- `ListTile` menampilkan nama, deskripsi singkat, dan ikon.
- `onTap` digunakan untuk **navigasi** ke halaman detail UKM menggunakan `Navigator.push`.

---

## 5. Halaman Detail (`DetailPage`)

```dart
class DetailPage extends StatelessWidget {
  final UKM ukm;

  const DetailPage({required this.ukm});
```

- `DetailPage` menerima objek `ukm` yang dikirim dari halaman utama.
- Menampilkan gambar, nama, deskripsi, dan tombol daftar.

### Tampilan Isi Detail

```dart
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Image.network(
    ukm.gambar,
    height: 180,
    width: double.infinity,
    fit: BoxFit.contain,
  ),
),
```

- `ClipRRect` membuat sudut gambar membulat.
- `Image.network` menampilkan gambar dari URL (diambil dari properti `ukm.gambar`).

### Tombol Daftar

```dart
ElevatedButton.icon(
  icon: Icon(Icons.how_to_reg),
  label: Text('Daftar Sekarang'),
  onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pendaftaran Berhasil!')),
    );
  },
)
```

- `ElevatedButton.icon` membuat tombol dengan ikon dan teks.
- Ketika ditekan, akan muncul **SnackBar** bertuliskan *“Pendaftaran Berhasil!”*.

---

## 6. Konsep Penting yang Dipelajari

| Konsep | Penjelasan Singkat |
|--------|--------------------|
| **StatelessWidget** | Widget yang tidak berubah selama aplikasi berjalan. Contoh: `MyApp`, `HomePage`, `DetailPage`. |
| **ListView.builder** | Membuat daftar panjang secara efisien dari data list. |
| **Navigator.push** | Untuk berpindah halaman antar layar. |
| **SnackBar** | Notifikasi singkat yang muncul di bawah layar. |
| **Card & ListTile** | Komponen tampilan untuk membuat list rapi di layar mobile. |

---

## 7. Cara Menjalankan
1. Buat project baru:
   ```bash
   flutter create daftar_ukm
   ```
2. Ganti isi `lib/main.dart` dengan kode utama aplikasi.
3. Jalankan:
   ```bash
   flutter run
   ```

---

## 8. Kesimpulan

Aplikasi ini memperkenalkan konsep dasar Flutter:
- Struktur widget,
- Navigasi antar halaman,
- Pembuatan list,
- Dan penggunaan komponen UI dasar.

Cocok untuk latihan dan media belajar mahasiswa yang baru mengenal Flutter.
