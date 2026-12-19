# mymovielist
Aplikasi katalog film pribadi untuk mencatat film yang sudah ditonton atau yang ingin ditonton. Dibuat dengan Flutter sebagai project UTS Take-Home Pemrograman Perangkat Bergerak 2026/2027, Fakultas Informatika, Telkom University.

## Screenshot
<img width="379" height="787" alt="Beranda" src="https://github.com/user-attachments/assets/ed9b4d3e-bd95-43a7-a766-6a11f91d9254" />
<img width="378" height="786" alt="Detail_Film" src="https://github.com/user-attachments/assets/5b1c5a81-9c5a-4912-9f25-68d7a4af4fec" />
<img width="381" height="785" alt="Camera" src="https://github.com/user-attachments/assets/aa5b1786-054a-4e3e-8e98-3dab8ba53889" />
<img width="381" height="787" alt="Detail_Film_Camera" src="https://github.com/user-attachments/assets/85b66b60-f74a-47a6-b4a8-468d733684c8" />
<img width="379" height="786" alt="List_Film" src="https://github.com/user-attachments/assets/504ca911-7168-491d-bfbd-2f03c4af7926" />
<img width="377" height="785" alt="Tambah_Film" src="https://github.com/user-attachments/assets/037090aa-8bec-461f-b3cd-e89000d0b683" />
<img width="382" height="785" alt="Tambah_Film1" src="https://github.com/user-attachments/assets/0ccfeff0-5b82-45fe-869a-57d9f9213469" />
<img width="380" height="786" alt="Edit_Film" src="https://github.com/user-attachments/assets/5cd74596-6c9d-4066-8f0e-d8c1684249d7" />
<img width="379" height="787" alt="Hapus_Film" src="https://github.com/user-attachments/assets/e65cf801-e8a9-4d9f-8dc7-ea7440313c77" />
<img width="380" height="784" alt="Profile" src="https://github.com/user-attachments/assets/0b4f8b50-9294-450e-a6a1-9ebc95d18271" />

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
- CV. Elvaretta Buana. (2025). Buku ajar pemrograman mobile berbasis Flutter. CV. Elvaretta Buana. (ISBN: 978-623-99856-6-0)
- Cipta Publishing. (2025). Pemrograman perangkat bergerak berbasis Dart dan Flutter. Cipta Publishing.
- Walee, N. A., & Shalan, A. (2024). Flutter-based cross-platform data visualization of real-time road incident analysis & prediction. International Conference on Artificial Intelligence, Robotics and Control (AIRC), 133–137. https://doi.org/10.1109/airc61399.2024.10672460
