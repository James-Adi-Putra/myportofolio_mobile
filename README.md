[![CI](https://github.com/James-Adi-Putra/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/James-Adi-Putra/myportofolio_mobile/actions/workflows/main.yaml)

# myportofolio_mobile

Aplikasi mobile Flutter untuk portofolio pribadi yang terintegrasi dengan backend Django REST Framework (`myportofolio`).

## Backend & Integrasi API
- **Repositori Backend Django:** [https://github.com/James-Adi-Putra/myportofolio](https://github.com/James-Adi-Putra/myportofolio)
- **Endpoint Utama:**
  - `GET /api/v1/projects/` (Publik) & `POST /api/v1/projects/` (Terautentikasi Token)
  - `GET /api/v1/experience/` (Publik) & `POST /api/v1/experience/` (Terautentikasi Token)
  - `POST /api/v1/auth/token/` & `POST /api/v1/auth/logout/`

## Setup & Cara Menjalankan
1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Generate file JSON serialization (`*.g.dart`):**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Jalankan aplikasi:**
   - **Android Emulator** (default menggunakan `http://10.0.2.2:8000`):
     ```bash
     flutter run
     ```
   - **Chrome / Web** atau **Custom Backend URL** (gunakan `--dart-define=API_BASE_URL`):
     ```bash
     flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
     ```
   - **Build Release APK:**
     ```bash
     flutter build apk --release --dart-define=API_BASE_URL=https://<url-backend-deploy>
     ```

---

### Tugas 7
1. Widget tree adalah susunan semua widget di aplikasi Flutter yang berbentuk pohon, dengan satu root di atas. Widget yang membungkus widget lain disebut parent, dan yang dibungkus disebut child. Parent mengatur posisi dan memberi data ke child, dan kalau state berubah, widget itu beserta child-nya dibangun ulang. Di proyek ini, MaterialApp membungkus MyHomePage, yang mengembalikan Scaffold berisi AppBar dan body dengan Column yang menampung InfoCard dan ItemCard.
2. MaterialApp sebagai root aplikasi, Scaffold sebagai kerangka halaman, AppBar sebagai bar judul, Text untuk teks, Icon untuk ikon, Padding untuk jarak, Column dan Row untuk menyusun widget secara vertikal dan horizontal, Center untuk menengahkan, SizedBox untuk jarak kosong, Container untuk mengatur lebar dan padding, GridView.count untuk kisi tombol tiga kolom, Card untuk kartu info, Material untuk latar berwarna ItemCard, dan InkWell agar kartu bisa ditekan. Selain itu ada widget buatan sendiri, yaitu MyHomePage, InfoCard, dan ItemCard. Untuk notifikasi dipakai library fluttertoast, yang bukan widget bawaan.
3. MaterialApp menyediakan dasar Material Design untuk aplikasi, seperti judul, tema, halaman awal, dan navigasi. Widget seperti Scaffold dan AppBar butuh informasi dari atasnya, misalnya tema lewat Theme.of(context). Karena itu MaterialApp ditaruh di root supaya seluruh widget di bawahnya memakai tema dan layanan yang sama.
4. StatelessWidget tidak punya state, jadi tampilannya hanya bergantung pada properti yang diberikan dan tidak berubah sendiri. StatefulWidget punya kelas State yang menyimpan data berubah, dan tampilannya diperbarui saat state berubah. Pilih StatelessWidget untuk tampilan tetap seperti halaman menu di proyek ini, dan StatefulWidget untuk tampilan yang berubah, misalnya counter atau isian form.
5. BuildContext adalah penanda posisi sebuah widget di widget tree. Lewat context, widget bisa mengambil data dari widget di atasnya. Context diterima sebagai parameter di metode build, dan di proyek ini dipakai pada Theme.of(context) untuk mengambil warna tema serta MediaQuery.of(context) untuk mengambil lebar layar.
6. Hot reload memasukkan perubahan kode ke aplikasi yang sedang berjalan dan membangun ulang widget tree tanpa menghilangkan state, tanpa menjalankan ulang main() dan initState(). Hot restart menjalankan aplikasi dari awal sehingga state hilang. Hot reload tidak cukup kalau perubahan ada di main() atau initState() (perlu hot restart), atau kalau mengubah kode native atau menambah dependensi di pubspec.yaml (perlu full restart, yaitu stop lalu run lagi). Contohnya saat saya menambahkan fluttertoast, aplikasi harus dijalankan ulang penuh.

## Strategi Prompting
Saya kirim pesan error atau screenshot-nya agar Claude bisa menebak penyebabnya dari kondisi nyata di laptop saya karena terjadi beberapa crash dan tidak sesuai hasil yang diharapkan

## AI Disclosure
Saya menggunakan Claude sebagai bantuan dalam beberapa bagian tugas ini, dengan rincian sebagai berikut:
1. Membantu mendiagnosis masalah instalasi: PATH tidak terbaca, error `WHERE` dan Git tidak ditemukan, serta isi folder Flutter yang tidak lengkap setelah diekstrak.
2. Membantu menjelaskan penyebab toast berwarna gradient di Chrome (web) 

## Bagian yang saya kerjakan sendiri
1. Menjalankan seluruh instalasi dan konfigurasi sendiri di laptop sampai flutter berjalan.
2. Menambahkan library fluttertoast untuk umpan balik saat tombol ditekan, menggantikan `SnackBar`(Creativity).
3. Menambahkan field color pada model ItemHomepage agar setiap tombol memiliki warna sendiri tanpa logika pewarnaan yang berulang
4. Mengganti data contoh Burhan dengan identitas saya sendiri, lalu menjalankan dan menguji aplikasi di Chrome

## Refleksi Proses
Tugas 07 membuat saya paham bahwa Flutter menyusun tampilan dari widget yang bersarang, dan bahwa memecahnya menjadi komponen yang bisa dipakai ulang seperti InfoCard dan ItemCard membuat kode lebih rapi. dan beberapa error saat di environment mengajarkan saya bagaimana jika terjadi situasi serupa kedepannya saat terjadi error di laptopku. Tugas 08 progresnya cukup lancar karena ada penjelasan cara bagaimana mengganti warna

---

### Tugas 8
1. Navigator.push() menambahkan halaman baru ke stack navigasi sehingga tombol Back pada perangkat atau Navigator.pop() dapat kembali ke halaman sebelumnya. Navigator.pushReplacement() menambahkan halaman baru sekaligus menggantikan halaman yang sedang aktif, sehingga tidak ada halaman lama di stack dan tombol Back tidak akan kembali ke halaman yang digantikan. Navigator.pop() mengeluarkan halaman teratas dari stack dan kembali ke halaman di bawahnya. Kami menggunakan Navigator.push() pada kartu aksi di halaman utama untuk membuka formulir sehingga pengguna dapat kembali dengan menekan tombol Back. Kami juga menggunakan Navigator.pushReplacement() di drawer untuk mengubah halaman yang sedang ditampilkan dengan MyHomePage, sehingga pengguna tidak akan kembali ke halaman formulir yang telah dibuka sebelumnya ketika mereka menekan tombol Back
2. Scaffold menyediakan kerangka dasar yang selalu ada (AppBar di atas, body di tengah, dan Drawer di sisi) sehingga setiap layar memiliki struktur yang konsisten. Misalnya, AppBar menampilkan judul dan warna tema, dan Drawer menawarkan navigasi keseluruhan halaman. Karena keduanya diatur di setiap halaman, seperti MyHomePage, ProjectFormPage, dan ExperienceFormPage, warna tema biru-indigo yang dipilih pada ThemeData muncul di AppBar dan pada background kartu, sehingga warna portofolio muncul di lebih dari satu halaman
3. Dalam SingleChildScrollView, formulir dipilih menggunakan kolom karena layar ponsel sering terbatas tinggi. Sementara itu, SingleChildScrollView memungkinkan pengguna menggulir ketika keyboard muncul atau ketika konten melebihi tinggi layar. Widget Padding dan SizedBox berfungsi untuk mengatur jarak antar field sehingga tampilan tidak menempel dan rapi, dan SingleChildScrollView menjaga semua input tetap dapat dijangkau
4. GlobalKey<FormState> memungkinkan akses ke state formulir, sehingga metode validasi() dapat dipanggil dengan menekan tombol Save. Setiap TextFormField memiliki validator yang mengembalikan kesalahan string jika nilai tidak memenuhi aturan. Salah satu contoh nilai yang ditolak adalah string yang hanya berisi spasi pada kolom judul pengalaman (value?.trim().isEmpty). Hal ini disebabkan oleh fakta bahwa spasi sendiri tidak menyediakan informasi yang berguna. Hanya dengan menentukan jenis input (seperti TextInputType.text) atau papan ketik tidak akan cukup untuk memastikan bahwa data yang disimpan di backend adalah valid. Ini karena validasi bisnis harus dilakukan dengan panjang maksimum, format URL, atau urutan tanggal

## Strategi Prompting
Saya kirim pesan error dan pengecekan step yang sudah aku kerjakan dan yang belum aku bertanya ke claude kenapa terjadi eror sesuai dengan kondisi nyata yang terjadi pada laptopku, terus aku coba uji lokal terlebih dahulu setiap step untuk mengurangi eror.

## AI Disclosure
Saya menggunakan Claude sebagai bantuan dalam beberapa bagian tugas ini, dengan rincian sebagai berikut:
1. AI sempat menyarankan penggunaan import 'package:material_ui/material_ui.dart'; berdasarkan catatan Flutter 3.50 pada modul. Namun, setelah saya analisis secara kritis pada environment lokal proyek yang menggunakan Flutter 3.47, paket tersebut belum ada di pubspec.yaml sehingga justru memicu error.
2. Ketika mengintegrasikan form baru ke dalam drawer, AI sempat menghasilkan duplikasi ListTile pada file left_drawer.dart

## Bagian yang saya kerjakan sendiri
1. Melakukan refactoring manual pemindahan file ke screens/ dan widgets/, serta memperbaiki seluruh jalur import yang terputus
2. Menyesuaikan model Experience secara mandiri agar field, pilihan dropdown (EXPERIENCE_CHOICES)dan validasi tanggal selaras persis dengan model Django dari tugas web sebelumnya
3. Mempertahankan impor standar package:flutter/material.dart

## Refleksi Proses
Tugas 8 memberikan pemahaman bagi saya mengenai manajemen routing stack di Flutter (push, pushReplacement, pop) serta pengelolaan form interaktif menggunakan GlobalKey<FormState>



### Tugas 9
1. @JsonSerializable(fieldRename: FieldRename.snake) otomatis mengonversi nama field camelCase di Dart (endedAt, starCount) ke snake_case di Django (ended_at, star_count), sehingga mencegah typo key yang rawan terjadi pada Map<String, dynamic> mentah. @JsonKey(includeToJson: false) memastikan field read-only seperti id, categoryDisplay, dan starCount tidak ikut terkirim saat POST. Bug yang dicegah pada model Experience adalah salah nama key, misalnya "endedAt" alih-alih "ended_at", yang membuat data tidak terbaca oleh serializer DRF. Pendekatan ini juga mencegah field read-only ikut terkirim dan ditolak server.
2. build() bisa dipanggil berulang kali setiap rebuild. Jika Future dibuat di sana, request HTTP akan terkirim terus-menerus. Karena itu Future diinisialisasi sekali di initState() dan hanya diperbarui lewat _reload(). ApiClient melempar ApiException (berisi statusCode dan message) alih-alih mengembalikan null agar UI bisa membedakan jenis error, misalnya 401 untuk login ulang dan 400 untuk menampilkan pesan lewat SnackBar.
3. SessionAuthentication menyimpan status login di server melalui cookie session dan memerlukan CSRF token, sehingga cocok untuk browser. TokenAuthentication bersifat stateless: klien mengirim header Authorization: Token <key> pada setiap request. myportfolio_mobile memakai token karena aplikasi Flutter tidak mengelola cookie dan CSRF seperti browser. SessionAuthentication tetap aktif agar web portofolio dan Django Admin tetap bisa digunakan lewat browser.
4. Job build (very_good_workflows) menjalankan pengecekan format (dart format), analisis statis (flutter analyze), dan pengujian (flutter test). Jika job tersebut lulus, job build_apk menjalankan flutter pub get dan build_runner, membangun APK release, lalu mengunggahnya sebagai artefak app-release-apk. File *.g.dart dimasukkan ke .gitignore agar repositori bersih dari file hasil generate yang rawan konflik. CI tetap bisa memakainya karena menjalankan dart run build_runner build --delete-conflicting-outputs sebelum analisis dan build.

## Strategi Prompting (Tugas 9)
Saya mengirimkan potongan kode yang sudah ada (seperti serializer Django dan model `Project` sebagai referensi), pesan error aktual dari Flutter Web/Emulator, serta hasil respons JSON langsung dari API Django agar AI dapat menganalisis perbedaan nama field, URL endpoint, dan format data secara akurat sebelum diterapkan.

## AI Disclosure (Tugas 9)
Saya menggunakan AI gemini sebagai asisten dalam menyelesaikan tugas 9 dengan tinjauan kritis:
1. Membantu merancang integrasi `ExperienceListScreen`, `ExperienceDetailScreen`, dan refactor autentikasi token pada `ExperienceFormPage`.
2. Membantu mendiagnosis error *fetch* akibat perbedaan URL singular (`/api/v1/experience/`) dan kebutuhan `--dart-define=API_BASE_URL=http://localhost:8000` saat dijalankan di Chrome.
3. AI sempat menyarankan menggunakan `Image.network` untuk thumbnail, namun setelah saya uji langsung pada data JSON dari Django, ternyata seluruh thumbnail menggunakan format `.svg` sehingga perlu saya sesuaikan sendiri menggunakan package `flutter_svg`.
4. Memastikan model `Experience` tetap mengikuti pola *hybrid* (`@JsonSerializable` + manual `fromJson`) dan nilai kategori dropdown menggunakan *lowercase* sesuai `EXPERIENCE_CHOICES` di backend Django.

## Bagian yang Saya Kerjakan Sendiri
1. Memastikan konsistensi struktur endpoint Django (`/api/v1/experience/`) dengan `ApiClient` di Flutter.
2. Menguji integrasi secara langsung (GET list, detail SVG, dan POST terautentikasi dengan token) serta menjalankan `dart run build_runner build --delete-conflicting-outputs`.
3. Memperbaiki konfigurasi Android Gradle Plugin & `compileSdk` serta memantau workflow GitHub Actions hingga `build` dan `build_apk` berhasil menghasilkan artefak APK.

## Refleksi Proses
Tugas 9 memberikan pemahaman bagi saya cara menghubungkan backend django ke flutter jadi saya bisa menggunakan backend django ke flutter mengubah website portfolio bisa tampil juga dalam versi mobile