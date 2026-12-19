# mymovielist
Aplikasi katalog film pribadi untuk mencatat film yang sudah ditonton atau yang ingin ditonton. Dibuat dengan Flutter sebagai project UTS Take-Home Pemrograman Perangkat Bergerak 2026/2027, Fakultas Informatika, Telkom University.

## Screenshot
![Beranda](docs/Beranda.png)
![Daftar Film](docs/List_Film.png)
![Tambah Film](docs/Tambah_Film.png)
![Validasi Form](docs/Tambah_Film1.png)
![Detail Film](docs/Detail_Film.png) 
![Edit Film](docs/Edit_Film.png) 
![Hapus Film](docs/Hapus_Film.png) 
![Kamera](docs/Camera.png) 
![Poster dari Kamera](docs/Detail_Film_Camera.png) 
![Profil](docs/Profile.png) 

## Fitur wajib
- Bottom Navigation 3 tab (Beranda, Daftar Film, Profil) dengan IndexedStack sehingga state tab tidak hilang.
- Beranda: header gradient, kartu statistik yang tumpang tindih (Total Film, Rata Rating, Genre Top) dengan Stack, dan ListView horizontal 3 film terbaru.
- Daftar Film: ListView vertikal, chip filter genre reaktif, dan FAB tambah film.
- Tambah film: FAB menampilkan Snackbar dengan action TAMBAH, lalu membuka Dialog Form (judul, catatan, dropdown genre, slider rating 0 sampai 10 step 0.5, date picker) dengan validasi judul minimal 2 karakter.
- Detail (tap), Edit (long press), dan Hapus dengan konfirmasi (double tap).
- Profil: form biodata 4 field dengan icon prefix dan tombol Simpan.
- State management GetX: FilmController, Obx, Get.to / Get.back, dan Get.snackbar dengan warna berbeda per aksi.
- Kamera: preview kamera belakang, ganti kamera depan atau belakang tanpa restart, capture dengan thumbnail 60x60, ModalBottomSheet, dan pakai foto sebagai poster film.
- Fungsi statistik Dart (hitungRataRating, genreTerbanyak, filterFavorit) beserta unit test.

## Tech Stack
This project is a starting point for a Flutter application.
1. Framework: Flutter (Material 3)
2. Bahasa: Dart
3. State management dan navigasi: get (GetX)
4. Kamera: camera
5. Pengujian: flutter_test
6. CI/CD: GitHub Actions

## Struktur Folder
```text
mymovielist/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── film.dart
│   ├── controllers/
│   │   └── film_controller.dart
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── beranda_page.dart
│   │   ├── film_list_page.dart
│   │   ├── profil_page.dart
│   │   ├── film_detail_page.dart
│   │   ├── film_edit_page.dart
│   │   └── kamera_page.dart
│   ├── utils/
│   │   ├── statistik.dart
│   │   └── format_tanggal.dart
│   └── widgets/
│       ├── kartu_film.dart
│       ├── chip_filter.dart
│       ├── form_film_dialog.dart
│       └── empty_state.dart
├── test/
│   └── statistik_test.dart
├── docs/
│   └── screenshots/
└── .github/
    └── workflows/
        └── ci.yml
```

## Cara Menjalankan
Prasyarat: Flutter SDK terpasang dan emulator Android (atau perangkat fisik) siap dipakai.
- git clone https://github.com/[USERNAME]/mymovielist-[NIM].git
- cd mymovielist-[NIM]
- flutter pub get
- flutter run

Menjalankan pengujian dan analisis kode:
- flutter test
- flutter analyze

## Catatan Kamera (Android)
- Permission kamera sudah ada di android/app/src/main/AndroidManifest.xml: <uses-permission android:name="android.permission.CAMERA" />
- minSdk diatur ke 21 di android/app/build.gradle.kts.
- Fitur kamera diuji di emulator atau perangkat Android. Pada emulator, aktifkan kamera di Device Manager (Advanced Settings, Back Camera: VirtualScene atau Webcam0).
- Izinkan akses kamera saat aplikasi memintanya.

## Pengujian
test/statistik_test.dart berisi 10 unit test untuk tiga fungsi statistik:
- hitungRataRating: list kosong, satu film, pembulatan 2 desimal
- genreTerbanyak: list kosong, genre terbanyak, kondisi seri
- filterFavorit: batas rating, urutan descending, hasil kosong, list asli tidak berubah

## Catatan
- Data film disimpan di memori (belum permanen), jadi akan kembali ke kondisi awal setelah aplikasi ditutup.
- Loading saat menyimpan film adalah jeda singkat untuk memperlihatkan indikator proses, karena data belum memakai database.

## Credit
- Materi Praktikum Pemrograman Perangkat Bergerak (Modul 3 sampai Modul 10), Laboratorium Praktikum Informatika, Telkom University.
- Dokumentasi resmi Flutter, Dart, GetX, dan camera.
