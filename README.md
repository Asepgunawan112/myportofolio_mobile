# myportofolio_mobile

[![CI](https://github.com/Asepgunawan112/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/Asepgunawan112/myportofolio_mobile/actions/workflows/main.yaml)

Aplikasi _mobile_ berbasis Flutter yang terintegrasi dengan layanan web Django untuk pengelolaan dan tampilan data portofolio (_Certificate_ dan _Experience_)

---

## Tautan Integrasi Backend

- **Repositori Backend Django:** https://github.com/Asepgunawan112/myportofolio
- **URL API Deployed (PWS):** https://ayyasi-myportofolio.pws.cs.ui.ac.id

---

## Instruksi Setup & Menjalankan Aplikasi

### 1. Instalasi Dependensi & Code Generation

Jalankan perintah berikut pada direktori utama proyek Flutter untuk mengunduh dependensi dan menghasilkan file serialisasi JSON (`*.g.dart`):

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### 2. Menjalankan Aplikasi

#### Metode 1: Django Lokal + Chrome / Flutter Web

Gunakan metode ini untuk pengujian pengembangan secara lokal menggunakan browser Chrome:

```bash
# Terminal 1 (di direktori repositori Django)
python manage.py runserver

# Terminal 2 (di direktori repositori Flutter)
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

#### Metode 2: Django Deployed (PWS / PaaS) + Flutter / Build APK

Gunakan metode ini untuk menguji aplikasi terhadap server Django yang sudah di-_deploy_ maupun saat membangun berkas APK rilis:

```bash
# Menjalankan Flutter secara lokal mengarah ke backend yang sudah di-deploy
flutter run --dart-define=API_BASE_URL=[https://ayyasi-myportofolio.pws.cs.ui.ac.id](https://ayyasi-myportofolio.pws.cs.ui.ac.id)

# Membangun APK release yang terhubung ke backend yang sudah di-deploy
flutter build apk --release --dart-define=API_BASE_URL=[https://ayyasi-myportofolio.pws.cs.ui.ac.id](https://ayyasi-myportofolio.pws.cs.ui.ac.id)
```

---

## AI Disclosure

Dalam pengerjaan tugas ini, _generative AI_ (Gemini) dimanfaatkan sebagai asisten pengembangan untuk membantu:

- Melakukan _troubleshooting_ konfigurasi Android NDK/Gradle pada lingkungan lokal serta _pipeline_ CI/CD GitHub Actions (`.github/workflows/main.yaml`).
- Menyesuaikan aturan _linter_ (`analysis_options.yaml`) dan pemformatan kode Dart agar lolos pemeriksaan `very_good_workflows`.
- Menyusun kerangka dokumentasi teknis pada `README.md`.

Seluruh implementasi logika aplikasi, integrasi _endpoint_ autentikasi maupun CRUD dengan _backend_ Django, serta pengujian fungsional _end-to-end_ dikerjakan dan diverifikasi secara mandiri.

---

### Tugas 07

1. Widget-tree adalah suatu struktur hierarki yang membentuk elemen-elemen ui di tampilan apps. Parents dalam widget adalah elemen yang membungkus dan child adalah elemen yang dibungkus (seperti div di html). Cara kerjanya adalah elemen yang ada di parent akan diwariskan ke elemen child. Contoh penerapannya ada pada pembentukkan grid dimana row dan collumn diatur oleh parent lalu isi elemen yang mana adalah content dari grid tersebut adalah childnya.

2.

- MaterialApp->widget root yang menjadi dasar ui apps (contoh penggunaannya adalah set color pallete global).
- scaffold->layout dasar dari apps
  -Appbar->Toolbar/Navbar
- Myapp->Widget utama yang menginisialisasi konfigurasi MaterialApp dan mengarahkan tampilan awal ke MyHomePage.
- MyHomePage->widget yang mengatur ui utama di halaman menu portofolio.
- InfoCard-> reuseable widget yang digunakan di project ini untuk membuat card nama,NPM,kelas.
- ItemCard-> reusable widget yang saat ini digunakan untuk membuat card di menu utama yang berisi konten yang ketika diclick memunculkan SnackBar
- Column & Row->menyusun posisi widget secara vertikal (column) dan horizontal (row).
- Container & SizedBox->mengatur dimensi lebar dan jarak dalam pada kartu, sedangkan SizedBox memberi jarak spasi kosong antar-elemen.
- Card & Material->Membuat panel kartu dengan efek bayangan pada InfoCard, sedangkan Material membentuk permukaan tombol berwarna dan sudut membulat pada ItemCard.
- InfoCard->Reusable widget untuk menampilkan kartu informasi identitas (NPM, Name, Class).
- Text & Icon->Text menampilkan tulisan/label, sedangkan Icon menampilkan ikon vektor bawaan Flutter.
- GridView.count->Menyusun daftar kartu menu dalam tata letak kisi (grid) berjumlah 3 kolom.

3. MaterialApp adalah material bawaan fliutter dimana widget ini mengatur tampilan global seperti color pallete, text font, navigasi main, dan format lokal lainnya pada aplikasi yang sedang dibuat dan inilah yang menjadi alasan widget ini menjadi root widget.

4. Stateless widget bisa dibilang sebagai widget yang menampilkan data statis atau tampilan yang tidak akan berubah-ubah seperti. Misalnya pada program ini adalah nama, npm, kelas yang mana atribut tersebut bersifat statis yang dibuat dengan syntax static final. Sementara itu, statefull adalah widget yang menampilkan data dinamis yang bisa berubah-ubah berdasarkan variabel/atribut state yang dibuat. Contoh dari statefull widget adalah tampilan pada saat setup aplikasi flutter yaitu widget yang berisi angka counter, ketika tombol counter diclick, angka yang ada pada widget tersebut berubah. Jadi, gunakan stateless saat ingin menampilkan data statis yang hanya bisa diubah dengan mengganti atribut (di class atau di parent) dan gunakan statefull ketika ingin menampilkan data dinamis (tidak hanya counter, bisa juga untuk menampilkan animasi, tampilan dinamis, atau tampilan yang dapat berubah-ubah lainnya).

5. BuildContext digunakan untuk menginisialisasi refrensi ke widget tree. Hal ini penting karena flutter menggunanakn widget tree untuk membangun hierarki widget. Salah satu cara penggunaanya adalah ketika kita mau mengakses suatu atribut parent ketika sedang membuat widget yang berada di child, use context adalah jalur untuk mengaksesnya. Contohnya :
   `Theme.of(context).colorScheme.primary,`
   disini widget mengambil atribut colorscheme.primary dari parent dengan (context) nya.
   Sumber: "https://medium.com/@dihsar/understanding-flutter-buildcontext-a-guide-for-developers-367579309f3a"

6. Hot reload itu seperti refresh pada browser, aplikasi mereload tampilan di aplikasi (menjalankan ulang build tanpa mematikan aplikasi) merender ulang widget tanpa mereset state. Sementara itu, hot restart adalah proses merestart ulang aplikasi layaknya me-run ulang program karena pada hot reload, state akan dimuat ualng (kembali ke initial state). kIta harus menggunakan Hot restart ketika kita membuat perubahan pada bagian state, merubah jenis state (misal dari statefull ke stateless), mengubah kode di dalam main. Untuk full restart kita harus menggunakannya ketika menggunakan atribut dari source eksternal yang mana mengharuskan project untuk direfresh.

---

### AI Disclosure

AI yang digunakan : Gemini

1. Saya menggunakan AI untuk mengetahui cara menggunakan hex code color untuk mengubah warna di widget.
2. Saya menggunakan AI untuk membantu mengidentifikasi state yang saya tidak ketahui, karena yang saya ketahui hanyalah materialAPP dan MyApp di main, dan stateless widget di menu.
3. Untuk pengertian stateless dan statefull saya menggunakan refrensi apa yang disampaikan di kelas
4. Untuk perbedaan hot reload, hot restart, dan full restart saya meminta pengertian nya ke AI dan melihat refrensi di website flutter. Meskipun begitu, ketiga metode tersebut sudah pernah dipakai ketika saya mengerjakan tugas ini.

---

### Tugas 08

1. -Navigator.push()-> Method push() menambahkan suatu route ke dalam stack route yang dikelola oleh Navigator. Jadi ketika suatu route sedang dibuka pengguna, lalu pengguna mentrigger suatu event yang menyebabkan navigator.push(), maka route pengguna tersebut akan tertimpa oleh route baru berdasarkan route yang dituju navigator. Konsepnya adalah push kedalam stack yang mana posisi pengguna akan selalu berada di top stack.
   -pushReplacement()-> Mirip seperti push() biasa, tetapi pushReplacement() akan menggantikan dan menghapus route yang ada di bawahnya, bukan menimpanya seperti push.
   -pop()->Menghapus route yang sedang tampil lalu navigator memindahkan screen ke route yang ada di bawahnya (kebalikan push). Ini seperti sebuah fitur untuk kembali ke route awal setelah suatu route dipush.
   Untuk metode yang digunakan pada kartu aksi adalah push() yang mengarahkan pengguna ke form. Left drawer menggunakan pushreplacement untuk membuat pengguna kembali ke halaman utama-> `onTap: () {
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => MyHomePage()),
);}` ketika mentrigger tombol home, maka stack akan push home dan mengahpus route sebelumnya.
2. Ketiga elemen tersebut menjaga struktur tiap halaman tetap seragam karena menjalankan perannya masing-masing sebagai kerangka layout yang konsisten di setiap halaman (screen). Scaffold menjadi struktur kerangka dasar halaman, AppBar memastikan tampilan dan tata letak header selalu seragam di bagian atas layar, dan Drawer dibuat sebagai reusable widget yang dipanggil di dalam Scaffold tiap halaman untuk menyediakan menu perpindahan rute yang sama. Contoh penggunaan warna tema di lebih dari satu halaman: form proyek-> `   return Scaffold(
appBar: AppBar(
  title: const Text('Form Proyek'),
  backgroundColor: Theme.of(context).colorScheme.primary,
  foregroundColor: Colors.white,
),`, form pengalaman-> `appBar: AppBar(
   title: const Text("Form Pengalaman"),
   backgroundColor: Theme.of(context).colorScheme.primary,
   foregroundColor: Colors.white,

3. Tata letak pada form yang menggunakan form,SingleChildScrollView, Column, padding dipilih agar menjadi flexible dan responsif di tampilan mobile sehingga terhindar dari error tampilan. Peran widget pengatur jarak dan widget penggulir adalah ketika layar handphone mengecil, aplikasi akan terhindar dari error tampilan dan tetap akan responsif karena padding dan sizedbox mengatur jarak antara widget dengan batas layar sehingga fitur akan tetap berfungsi dengan baik. SingleChildScrollView juga menjaga tampilan agar tetap dapat terlihat di layar kecil (contoh kasusnya adalah ketika form yang tertutup keyboard di layar kecil). ![alt text](static/image.png)

4. GlobalKey<FormState> digunakan suatu class untuk mengakses state (FormState) dari widget Form dan menghubungkan fungsi yang ada di class yang mengakses FormState tersebut. Validator digunakan untuk memvalidasi input pengguna di masing-masing textfield dan membuat pesan errornya masing-masing-> ` validator: (value) {
  if (value == null || value.trim().isEmpty) {
    return "Judul Pengalaman tidak boleh kosong!";
  }
  return null; //jika input benar maka validator return null.
},`. Untuk validate(), fungsi inilah yang berperan menjalankan validator yang telah dibuat. Ketika validate() dijalankan (tombol kirim ditekan), maka validate() akan membuat tampilan pesan error dan juga yang berperan menerima value null atau empty dari validator lalu validate membuat status false atau true. Jenis input yang ditolak pada program ini adalah input kosong, yaitu null atau " "(value==null || value.trim().isempty()). Pemilihan jenis input atau papan ketik saja belum cukup karena itu hanyalah tampilan yang muncul di pengguna. Oleh karena itu, pengguna masih bisa memasukkan input dengan cara lain seperti misalnya melalui copy-paste input atau menggunakan keyboard external, sehingga input diluar aturan masih dapat dilakukan.

---

# AI Disclosure

1. Di tugas 8 ini, saya hanya mengulang kode yang sudah diberikan di tutorial. Saya menggunakan AI untuk memperbaiki sedikit error yang didapat dari kesalahan memasukkan kode (error saat kelebihan posisi {} atau ()).
2. Saya juga menggunakan AI untuk memberikan refrensi terhadap penggunaan validate() dan Globalkey<FormState>, sisanya saya dapat dari materi tutorial 8 dan 9.

---

### Tugas 09

1. Penggunaan @JsonSerializable berguna sebagai type safety dalam komunikasi API DRF django dengan aplikasi mobile. Jika kita memakai Map<String,dynamic> mentah yang mana itu akan bekerja secara manual ketika kode dicompile, ketidak sesuaian tipe data dan format penulisan (misalkan key data) baru akan diketahui di tahap runtime (karena kesalahan format dari flutter ke DRF akan lolos compile di flutter), sehingga kasus ini menjadi rawan akan runtime error. Peran @JsonSerializable(fieldRename: FieldRename.snake) disini sebagai pemformat perintah atau format objek data ke dalam Json DRF dimana flutter memakai camelCase sementar a DRF django memakai snake_case. @JsonKey(includeToJson: false) juga berperan sebagai safety pada tipe data read only atau isi objek ketika terdapat redundasi format data ketika dikirimkan dari apps flutter ke DRF django. Contoh dari bug yang dapat dicegah di models experience dan certificate dengan penggunaan fitur DRF ini adalah bug pengiriman `id:null` (atau read-only property) @JsonKey(includeToJson: false) yang membuat property id: null tidak dikirim dari apps ke DRF sehingga tidak memunculkan redundansi data id yang seharusnya dihasilkan oleh server django. Selain itu, perbedaan format key dari flutter ke django seperti yang sudah dijelaskan sebelumnya menjadi manfaat dari @JsonSerializable(fieldRename: FieldRename.snake) saat mengirimkan object data dari apps flutter ke server django.

2. Karena future biasanya akan membawa data yang dipakai berulang-ulang tanpa perubahan (one-time-fetch, ex. fetch data). Jika future dimasukan ke dalam build yang mana build bisa dijalankan berkali-kali, ini akan membuat server menerima banyak request dalam waktu yang singkat karena build dijalankan berulang kali. Fungsi initstate() hadir dengan fungsi menyimpan future dalam bentuk state di dalamnya dalam satu waktu sehingga proses future seperti request ke API hanya bisa dijalankan sesuai kebutuhan. Untuk pertanyaan selanjutnya, ApiClient mengembalikan ApiException karena ini adalah pesan yang berguna untuk mendeskripsikan error dari server DRF dan juga error handler di flutter yang mana akan berguna juga bagi pengguna untuk melihat error apa yang dilempar(throw exception). Jika ApiClient mengembalikan null, aplikasi tidak bisa mengetahui apakah data itu error atau memang kosong.
   Source: https://www.google.com/goto?url=CAESYwHEIkXX-qJ7uc5KQ9pvs96v1PCh1lP7t7kdak1t0QcB3qUiK-HDFwaABBqFBb87uwqW7lAPYiEMRUrBxz6My1tJ894LhnjAWUwkS8MiamKNxiRL8C6crG_gfGsiOcy75cWpsQ&gsessionid=3AyLFeufOXaWTv_vRQvswsYj0zRBjcR_s4MplZRculdSH6Q0x8vGyQ

3. myportofolio_mobile menggunakan TokenAuthentication karena token tersebut memakai HTTP header eksplisit yang dihasilkan manual oleh apps dari DRF melampirkannya secara manual ke dalam HTTP header (Authorization: Token <key>). Apps mobile tidak mengelola validasi csrf dan cookie secara otomatis. Server hanya mencocokkan string token statis milik pengguna di tabel authtoken_token tanpa melacak status sesi browser. Sedangkan pada SessionAuthentication, token menggunakan cookie browser (sessionid) yang dikirim otomatis oleh browser pada setiap request yang disimpan dan diakses melalui session di cookie. Karena SessionAuth merupakan token yang berbasis di browser, karena itulah backend django tetap menggunakannya sebagai token untuk autentikasi, SessionAuth juga tetap diaktifkan untuk melayani pengguna di bagian website protofolio.

4. - build-> memanggil reusable workflow flutter_package.yml@v2 dari very_good_workflows (`VeryGoodOpenSource/very_good_workflows/.github/workflows/flutter_package.yml@v2`). Di balik layar, workflow tersebut menjalankan perintah setup yang ditentukan (code generation) lalu memeriksa format dart (dart format), menjalankan flutter analyze, dan menjalankan test yang dibutuhkan (Berkas \*.g.dart dikecualikan).

- build_apk-> Setelah build sukses, karena memiliki `needs: build`. Job ini memasang Flutter dan dependensi, menjalankan build_runner, membangun APK release dengan API_BASE_URL, lalu mengunggah APK sebagai artefak bernama app-release-apk.

- Berkas \*.g.dart adalah hasil turunan dari model dan anotasi JSON, jadi tidak perlu disimpan sebagai sumber di Git. .gitignore hanya mencegah Git melacak dan memasukkan berkas itu ke repo, tidak menghalangi CI membuat atau menggunakannya. CI dapat menggunakan hasil generator tanpa berkas .g.dart harus di-commit. analysis_options.yaml juga mengecualikannya dari pemeriksaan analyzer, tetapi berkasnya tetap tersedia untuk kompilasi.

---

### AI DISCLOSURE

- Saya meminta refrensi dan penjelasan dari gemini ai untuk bahasan-bahasan yang ada di pertanyaan refleksi. Walaupun begitu semua jawaban yang ada di sini hasil ketik saya sendiri.
- Untuk beberapa error yang terdapat di CI saya meminta bantuan AI untuk membantu menyelesaikannya (salah satu langkahnya adalah perubahan versi di gradle lalu diubah kembali seperti semula).
- Refactor dari project ke certificate memakai bantuan ai (field diganti manual) karena langkah-langkahnya yang cukup repetitif.
- Sisanya untuk pengerjaan, saya hanya melakukan ulang apa yang dicontohkan di tutorial.

---
