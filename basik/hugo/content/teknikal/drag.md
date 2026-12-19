# Panduan Lengkap Fitur Built-in Drag Gambar di BASIK

**Bottom Line Up Front (BLUF):** Framework **BASIK** menyediakan fasilitas penanganan *drag* bawaan (*built-in*) langsung pada objek `Gambar`, sehingga Anda tidak perlu menulis fungsi matematika penjejakan kursor yang rumit secara manual. Cukup dengan mengatur nilai properti `tipeDrag` pada objek `Gambar`, gambar dapat menggeser posisinya atau memutar sudutnya secara otomatis saat berinteraksi dengan kursor mouse atau layar sentuh.

---

### Mengapa Fitur Built-in Drag di BASIK Sangat Membantu?

Saat membuat gim atau aplikasi interaktif 2D, interaksi menyeret (*drag and drop*) atau mengarahkan objek ke kursor merupakan fitur yang sangat sering digunakan. Jika dibangun secara manual dari awal, pengembang harus mencatat koordinat kursor saat klik dimulai, menghitung selisih pergerakan mouse setiap *frame*, dan memperbarui koordinat objek secara manual. 

BASIK menyederhanakan seluruh alur kerja tersebut. Dengan memanfaatkan objek `Gambar` yang dimuat via `muatGambar()`, perilaku *drag* dapat langsung diaktifkan cukup dengan menentukan mode interaksi yang diinginkan.

---

### Properti Utama Objek `Gambar` Terkait Fitur Drag

Setiap objek `Gambar` di BASIK memiliki beberapa properti bawaan yang khusus menangani dan memantau status *drag*:

* **tipeDrag**: Properti angka (`number`) untuk memilih mode *drag* bawaan yang ingin digunakan (nilai 1 hingga 4).
* **diDrag**: Properti *boolean* yang bernilai `true` ketika gambar sedang dalam proses diseret/di-drag oleh pengguna.
* **diTekan**: Properti *boolean* yang bernilai `true` ketika gambar sedang diklik atau disentuh.
* **dragAwalX**: Menyimpan posisi koordinat X awal objek pada saat aksi *drag* mulai dilakukan.
* **dragAwalY**: Menyimpan posisi koordinat Y awal objek pada saat aksi *drag* mulai dilakukan.
* **x** dan **y**: Menyimpan koordinat posisi gambar di atas kanvas.
* **rotasi**: Menyimpan derajat sudut putaran gambar (0 hingga 360 derajat).

---

### 4 Pilihan Mode `tipeDrag` yang Tersedia di BASIK

BASIK menyediakan **4 opsi nilai** untuk properti `tipeDrag` pada objek `Gambar`:

#### 1. Mode Geser dengan Sentuhan (`tipeDrag = 1`)
Pada mode ini, gambar akan berpindah lokasi (memperbarui koordinat `x` dan `y`) mengikuti pergerakan kursor mouse hanya ketika pengguna **mengklik dan menekan** gambar tersebut. Mode ini merupakan pilihan standar untuk membuat fitur *drag and drop* elemen antarmuka (UI), *card game*, atau potongan *puzzle*.

#### 2. Mode Rotasi dengan Sentuhan (`tipeDrag = 2`)
Ketika `tipeDrag` diisi nilai `2`, perilaku interaksi berubah dari pergeseran posisi menjadi rotasi. Saat gambar diklik dan diseret, posisi koordinat `x` dan `y` gambar tetap diam, namun nilai properti `rotasi` gambar akan berputar mengikuti arah drag kursor. Mode ini cocok untuk membuat kemudi setir, pengatur volume (*knob*), atau roda keberuntungan.

#### 3. Mode Geser Tanpa Sentuh (`tipeDrag = 3`)
Mode ini membuat objek gambar selalu berpindah mengikuti posisi kursor secara otomatis tanpa perlu diklik terlebih dahulu. Begitu aplikasi berjalan, gambar akan terikat dan mengekor pergerakan mouse di atas kanvas. Mode ini ideal untuk kursor kustom atau objek pengejar (*follower*).

#### 4. Mode Rotasi Tanpa Sentuh (`tipeDrag = 4`)
Nilai `tipeDrag = 4` membuat gambar selalu memutar sudut rotasinya menghadap ke kursor mouse secara *real-time* tanpa perlu mengklik gambar. Sudut gambar akan terus berputar mengikuti pergerakan kursor. Mode ini sangat cocok untuk meriam pertahanan (*turret*), karakter penembak, atau mata karakter yang mengikuti penunjuk mouse.

---

### Fungsi Event & Helper Pendukung Drag di BASIK

Selain properti pada objek `Gambar`, BASIK menyediakan event handler otomatis dan fungsi penolong untuk memantau aktivitas *drag* di tingkat aplikasi:

* **mouseMulaiDrag()**: Fungsi event otomatis yang dipanggil oleh BASIK ketika pengguna mulai menyeret mouse.
* **mouseSelesaiDrag()**: Fungsi event otomatis yang dipanggil oleh BASIK saat pengguna melepaskan drag mouse.
* **mouseDidrag()**: Mengembalikan nilai `true` jika kursor mouse sedang dalam kondisi diseret.
* **mouseDragX()**: Mengembalikan jarak pergeseran horizontal mouse dihitung dari titik awal drag.
* **mouseDragY()**: Mengembalikan jarak pergeseran vertikal mouse dihitung dari titik awal drag.
* **mouseDragAwalX()**: Mengembalikan koordinat X kursor mouse pada momen drag dimulai.
* **mouseDragAwalY()**: Mengembalikan koordinat Y kursor mouse pada momen drag dimulai.

---

### Contoh Kode Lengkap

Berikut contoh kode JavaScript lengkap menggunakan BASIK yang mendemonstrasikan keempat pilihan `tipeDrag` pada objek gambar:

```javascript
// Memulai aplikasi kanvas BASIK berukuran 800x600 piksel
mulai(800, 600);

// Memuat objek Gambar dari folder aset
let gbrGeser = muatGambar("roket");
let gbrRotasi = muatGambar("koin");
let gbrFollow = muatGambar("bintang");
let gbrTurret = muatGambar("panah");

// Menentukan posisi awal masing-masing gambar di kanvas
posisiGambar(gbrGeser, 150, 200);
posisiGambar(gbrRotasi, 350, 200);
posisiGambar(gbrFollow, 550, 200);
posisiGambar(gbrTurret, 400, 450);

// Mengatur pilihan tipeDrag pada masing-masing objek Gambar
gbrGeser.tipeDrag = 1;   // Geser saat diklik
gbrRotasi.tipeDrag = 2;  // Rotasi saat diklik
gbrFollow.tipeDrag = 3;  // Geser otomatis tanpa klik
gbrTurret.tipeDrag = 4;  // Rotasi otomatis tanpa klik

// Fungsi utama update yang dijalankan BASIK di setiap frame
function update() {
    // Membersihkan kanvas setiap frame
    bersihkanLayar();
    
    // Menstempel/menggambar ulang objek ke kanvas
    stempel(gbrGeser);
    stempel(gbrRotasi);
    stempel(gbrFollow);
    stempel(gbrTurret);
}

// Event otomatis saat aksi drag dilepaskan
function mouseSelesaiDrag() {
    if (gbrGeser.diDrag) {
        // Logika ketika gbrGeser selesai diseret
    }
}
```

---

### Breakdown Penjelasan Kode

Berikut adalah penjelasan detail fungsi setiap baris perintah pada kode di atas:

* **mulai(800, 600);**: Menginisialisasi kanvas BASIK dengan panjang 800 piksel dan lebar 600 piksel.
* **let gbrGeser = muatGambar("roket");**: Memuat gambar `"roket"` dan menyimpannya ke dalam variabel sebagai objek `Gambar` interaktif.
* **posisiGambar(gbrGeser, 150, 200);**: Menentukan titik koordinat awal X (150) dan Y (200) untuk gambar tersebut di kanvas.
* **gbrGeser.tipeDrag = 1;**: Mengaktifkan mode drag geser berbasis klik. Gambar hanya akan berpindah posisi koordinatnya saat ditekan dan diseret oleh mouse.
* **gbrRotasi.tipeDrag = 2;**: Mengaktifkan mode rotasi berbasis klik. Menyeret gambar ini akan mengubah sudut properti `rotasi` tanpa menggeser koordinat posisi.
* **gbrFollow.tipeDrag = 3;**: Mengaktifkan mode geser tanpa klik. Gambar akan bergerak otomatis mengikuti posisi koordinat kursor mouse.
* **gbrTurret.tipeDrag = 4;**: Mengaktifkan mode rotasi tanpa klik. Gambar akan otomatis berputar mengarahkan bagian depannya ke kursor mouse.
* **bersihkanLayar();**: Membersihkan sisa jejak visual dari frame sebelumnya agar tampilan animasi tetap bersih.
* **stempel(gbrGeser);**: Menggambar objek `Gambar` ke layar sesuai dengan koordinat `x`, `y`, dan `rotasi` terbarunya.
* **function update()**: Fungsi siklus utama di BASIK yang terus dipanggil berulang kali untuk memperbarui logika dan visual layar.

---

### Kesimpulan

Fitur built-in drag pada BASIK menghilangkan kebutuhan menulis kode kalkulasi kursor yang rumit. Melalui properti `tipeDrag` (nilai 1 hingga 4) pada objek `Gambar`, Anda dapat dengan cepat memilih apakah gambar akan menggeser posisi atau memutar rotasi, baik dengan interaksi klik maupun secara otomatis mengekor kursor.

---

### Challenge (Tantangan Praktik)

Dapatkah Anda membuat mekanisme **Papan Puzzle Sederhana** memanfaatkan fitur ini?

Cobalah muat 2 objek `Gambar` (misalnya `kunci` dan `gembok`). Atur `gbrKunci.tipeDrag = 1;`. Lalu di dalam fungsi event `mouseSelesaiDrag()`, gunakan fungsi `gambarTabrakan(gbrKunci, gbrGembok)` untuk memeriksa apakah kunci berhasil ditaruh tepat di atas gembok!

🧩 Jika Anda ingin mencoba tantangan puzzle tersebut, saya bisa bantu buatkan contoh kode lengkap pendeteksi pencocokan posisi puzzle di BASIK.