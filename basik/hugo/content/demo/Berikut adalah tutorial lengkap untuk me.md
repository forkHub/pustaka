Berikut adalah tutorial lengkap untuk memahami dan menjelaskan kode pemrograman berbasis kerangka kerja (framework) **BASIK**.

---

### 1. Kode Penuh

```javascript
mulai();
let roket = muatGambar("roket");
posisiGambar(roket, 400, 300);
roket.tipeDrag = 3;

function update() {
	bl();
	stempel(roket);
	tulis("Gerakkan roket dengan cara menggeser mouse di mana saja", 10, 20);
}
```

---

### 2. Gambaran Umum

Kode di atas digunakan untuk menciptakan aplikasi interaktif sederhana di mana objek **roket** bergerak secara otomatis mengikuti pergerakan kursor *mouse* di layar canvas tanpa perlu mengkliknya terlebih dahulu.

---

### 3. Penjelasan Kode Per Bagian

#### Bagian A: Inisialisasi dan Persiapan Objek

1. **`mulai();`**
   Perintah ini merupakan langkah pertama untuk menginisialisasi dan menjalankan aplikasi menggunakan BASIK. Perintah ini menyiapkan area *canvas* tempat seluruh grafik dan teks akan digambar.

2. **`let roket = muatGambar("roket");`**
   Perintah `muatGambar("roket")` memuat berkas gambar roket dari folder aset dan mengembalikannya dalam bentuk objek `Gambar`. Hasil pemuatan ini disimpan ke dalam variabel `roket` agar dapat diatur posisi dan perilakunya.

3. **`posisiGambar(roket, 400, 300);`**
   Fungsi ini menetapkan koordinat awal objek `roket` pada layar. Angka `400` menentukan posisi horizontal (X) dan angka `300` menentukan posisi vertikal (Y) di mana roket pertama kali ditempatkan.

4. **`roket.tipeDrag = 3;`**
   Setiap objek `Gambar` memiliki properti `tipeDrag` untuk menentukan cara interaksi dengan kursor. Mengatur nilai `tipeDrag` menjadi `3` mengaktifkan mode **"geser tanpa sentuh"**, sehingga posisi roket otomatis mengikuti pergerakan *mouse* di mana saja pada layar tanpa pengguna perlu menekan tombol *mouse*.

#### Bagian B: Animasi dan Pembaruan Layar (Game Loop)

1. **`function update() { ... }`**
   Fungsi `update()` adalah fungsi khusus bawaan BASIK yang secara otomatis dipanggil berulang kali (frame demi frame) untuk memperbarui tampilan aplikasi secara terus-menerus.

2. **`bl();`**
   Merupakan singkatan dari `bersihkanLayar()`. Fungsi ini bertugas membersihkan seluruh isi kanvas sebelum gambar baru dilukis pada *frame* tersebut. Tanpa pembersihan ini, pergerakan roket akan meninggalkan jejak visual bayangan di sepanjang jalur pergerakannya.

3. **`stempel(roket);`**
   Perintah ini menggambar ulang atau menempelkan objek `roket` ke kanvas sesuai dengan koordinat posisi terbarunya yang telah diperbarui oleh pergerakan *mouse*.

4. **`tulis("Gerakkan roket dengan cara menggeser mouse di mana saja", 10, 20);`**
   Fungsi `tulis()` menampilkan teks instruksi kepada pengguna di atas kanvas pada koordinat posisi X = 10 dan Y = 20.

---

### 4. Kesimpulan Pembelajaran

Dari potongan kode ini, konsep dasar yang berhasil dipelajari meliputi:

1. **Inisialisasi Aplikasi & Aset:** Menggunakan `mulai()` untuk menyiapkan kanvas dan `muatGambar()` untuk mengimpor gambar ke dalam variabel.
2. **Manajemen Objek & Interaksi:** Mengatur koordinat dengan `posisiGambar()` serta mengubah perilaku kontrol input kursor melalui properti `tipeDrag = 3`.
3. **Siklus Pembaruan Grafik (*Game Loop*):** Memanfaatkan kombinasi `update()`, `bl()`, dan `stempel()` untuk menciptakan grafik animasi yang halus dan responsif.

---

### 5. Tantangan Interaktif (Challenge)

Untuk memperdalam pemahaman, cobalah modifikasi kode tersebut dengan tantangan berikut:

1. **Ubah Pesan Teks:** Ganti teks instruksi dalam fungsi `tulis()` dengan kalimat baru dan ubah posisinya ke bagian bawah layar (misalnya pada koordinat X = 10, Y = 550).
2. **Eksperimen Tipe Drag:** Ubah nilai `roket.tipeDrag = 3` menjadi `roket.tipeDrag = 1` (mode geser dengan klik), lalu amati perbedaan cara mengendalikan roket saat program dijalankan.
3. **Tambah Objek Kedua:** Tambahkan variabel gambar baru (misalnya `bintang`) menggunakan `muatGambar()`, atur posisinya, lalu tampilkan di dalam fungsi `update()` menggunakan `stempel()`.

🚀 Kita bisa mencoba menambahkan logika deteksi tabrakan saat roket menyentuh objek lain di layar jika kamu ingin mengembangkannya menjadi gim sederhana.