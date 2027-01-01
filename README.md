# MyMovieList

MyMovieList adalah katalog film pribadi Flutter yang dikembangkan dari aplikasi UTS. Aplikasi mencatat film yang telah ditonton, mengelola poster, dan kini mengintegrasikan penyimpanan SQLite, REST API MockAPI, diskusi komunitas Firestore, serta pemilihan lokasi melalui OpenStreetMap.

## Fitur UTS

- Beranda dengan statistik katalog dan film terbaru.
- Daftar film dengan pencarian, filter genre, pengurutan, detail, tambah, edit, dan hapus.
- Profil pengguna.
- Kamera untuk mengambil poster film.
- State management dan navigasi GetX.

## Soal 1 — SQLite

Data utama berupa katalog film disimpan lokal oleh `DbHelper` pada tabel `film`. Helper menyediakan `db()`, `createTable()`, `addItem()`, `readItem()`, `updateItem()`, dan `deleteItem()`. Operasi ubah/hapus memakai ID film. Daftar dimuat kembali dari SQLite saat controller dibuat; penghapusan film juga membersihkan lokasi yang terhubung.

Form tambah memakai `FormFilm`. Setiap kartu menyediakan tombol edit (membuka `ModalBottomSheet` dengan data terisi) dan hapus (dialog konfirmasi). Gestur tekan lama untuk edit dan ketuk dua kali untuk hapus juga tetap tersedia.

| Daftar film | Form tambah |
|---|---|
| ![Daftar katalog lokal](docs/SQLiteList.png) | ![Form tambah film](docs/SQLiteForm.png) |

Form edit menggunakan `ModalBottomSheet` dan mengisi data film yang dipilih.
![Form edit film](docs/SQLiteEditSheet.png)

## Soal 2 — REST API MockAPI

`FilmApiService` mengirim GET, POST, PUT, dan DELETE ke resource film MockAPI. `FilmApiController` mengelola data serta kondisi loading dan error, sedangkan `FilmApiPage` menampilkan daftar, kondisi kosong, form tambah/edit, dan dialog konfirmasi hapus. Semua status HTTP 2xx diterima sebagai sukses; respons non-2xx dan kegagalan jaringan ditampilkan sebagai error, bukan keberhasilan.

Resource yang digunakan:

```text
https://6b0e486b9c7de9cee406062c.mockapi.io/film
```

Atribut domain film: `judul`, `genre`, `rating`, dan `catatan` (dengan `id` dari MockAPI).

Screenshot demonstrasi CRUD MockAPI tersedia di `docs/MockAPI.png`.

## Soal 3 — Firebase Cloud Firestore

Data cloud adalah **diskusi/rekomendasi komunitas**, bukan salinan katalog pribadi. Koleksi `diskusi_film_komunitas` menyimpan `judulDiskusi`, `topik`, `isi`, `namaAlias`, `pemilikId`, dan `dibuatPada`. `SharedFilmNotesController` menyediakan stream real-time serta operasi tambah, ubah, dan hapus. `SharedFilmNotesPage` menampilkan stream melalui `StreamBuilder`; edit menggunakan `ModalBottomSheet`, hapus menggunakan dialog konfirmasi.

Data komunitas disimpan di cloud agar diskusi bersama dapat dilihat lintas perangkat dan perubahannya diterima secara real-time. Katalog pribadi dan lokasi tetap berada di SQLite supaya dapat dibaca secara lokal dan tidak bergantung pada koneksi saat membuka koleksi.

Firebase hanya diaktifkan untuk Android/iOS. Repository **tidak** menyimpan `google-services.json`, `GoogleService-Info.plist`, maupun `.env`. Untuk menjalankan fitur:

1. Buat project Firebase, daftarkan aplikasi Android dengan package ID `com.example.mymovielist`, aktifkan **Anonymous** pada Authentication, dan buat database Cloud Firestore.
2. Salin nilai `apiKey`, `appId`, `messagingSenderId`, dan `projectId` dari konfigurasi aplikasi Firebase. Nilai ini diberikan saat menjalankan aplikasi dan tidak disimpan di source control.
3. Terapkan aturan pada [`firestore.rules`](firestore.rules) melalui Firebase Console atau Firebase CLI.
4. Jalankan pada emulator/perangkat Android (bukan web), isi nilai konfigurasi Firebase berikut:

```powershell
flutter run -d <android-device-id> `
  --dart-define=FIREBASE_API_KEY=<apiKey> `
  --dart-define=FIREBASE_APP_ID=<appId> `
  --dart-define=FIREBASE_MESSAGING_SENDER_ID=<messagingSenderId> `
  --dart-define=FIREBASE_PROJECT_ID=<projectId>
```

Jika konfigurasi atau Firebase belum tersedia, halaman komunitas menampilkan keterangan setup dan fitur lain tetap dapat dipakai. Data contoh yang dimasukkan pengguna sebaiknya menggunakan judul diskusi dan alias fiktif.

Status screenshot: belum tersedia; ambil dari emulator/perangkat Android atau iOS setelah Firebase dikonfigurasi dan Firestore berhasil menampilkan data.

## Soal 4 — OpenStreetMap

Halaman **Fitur → Lokasi Film** menampilkan lokasi tersimpan dan film yang terkait. Tombol tambah membuka `MapPickerPage`; peta menampilkan marker lokasi tersimpan. Ketukan pada peta meminta alamat dari layanan reverse-geocoding Nominatim. Pengguna mengonfirmasi titik, lalu halaman peta mengembalikan alamat, latitude, dan longitude melalui `Navigator.pop`. Lokasi tersebut disimpan di tabel `lokasi` dengan `filmId`, sehingga tetap terkait dengan film setelah aplikasi dimulai ulang.

Peta menggunakan tile OpenStreetMap dan menampilkan atribusi kontributor. Koneksi internet diperlukan untuk memuat tile dan mencari alamat. Alur pemilihan titik, reverse-geocoding, dan penyimpanan lokasi sudah diuji manual di browser; alamat hasil uji berhasil dikaitkan dengan film dan ditampilkan kembali pada daftar lokasi.

Screenshot peta dan hasil simpan belum disertakan; ambil dari aplikasi pada perangkat sebelum pengumpulan jika bukti visual diwajibkan.

## Pembagian penyimpanan

| Penyimpanan | Data | Alasan |
|---|---|---|
| SQLite (`film`, `lokasi`) | Katalog pribadi dan lokasi terkait film | Data utama tetap tersedia secara lokal dan bertahan setelah aplikasi ditutup. |
| MockAPI (`film`) | Data katalog untuk demonstrasi CRUD REST | Memenuhi alur komunikasi HTTP terhadap resource API, terpisah dari katalog lokal. |
| Firestore (`diskusi_film_komunitas`) | Diskusi/rekomendasi bersama | Mendukung pembacaan lintas perangkat dan pembaruan real-time. |

## Menjalankan dan menguji

Prasyarat: Flutter SDK terpasang.

```powershell
flutter pub get
flutter run
flutter analyze
flutter test
```

Fitur Firestore memerlukan konfigurasi Firebase dan emulator/perangkat Android/iOS. MockAPI dan reverse-geocoding memerlukan internet.

## Pengujian

- `test/statistik_test.dart`: 10 unit test fungsi statistik.
- `test/film_api_service_test.dart`: memeriksa respons 2xx, `204 No Content`, dan respons gagal non-2xx.
- `test/widget_test.dart`: memeriksa aplikasi utama dan localization widget.

## Kendala dan solusi

- Widget dari package `material_ui` membutuhkan delegate lokalisasi yang sama; delegate telah didaftarkan pada root aplikasi.
- SQLite memakai FFI pada test agar widget test tidak memerlukan plugin SQLite perangkat.
- Konfigurasi Firebase dan aturan Firestore bersifat khusus project, sehingga diberikan saat menjalankan aplikasi dan tidak dimasukkan ke repository.

## Screenshot tambahan UAS

Screenshot SQLite dan MockAPI tersedia di `docs/`. Bukti Firestore live memerlukan konfigurasi Firebase milik sendiri dan harus diambil dari Android/iOS; saya tidak menyertakan gambar simulasi atau mengklaim hasil eksternal yang belum diverifikasi.
