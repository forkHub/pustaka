[Beranda]({{< ref "/" >}})

# Tutorial: Memutar Objek Roket Secara Interaktif dengan Basik

Tutorial ini membahas cara membuat aplikasi visual sederhana di mana sebuah objek gambar roket diposisikan di layar dan dapat diputar rotasinya hanya dengan melakukan aksi *drag* (menyeret kursor mouse atau sentuhan) di area kanvas mana saja.

---

### 1. Kode Program Utuh

```javascript
mulai();
let roket = muatGambar("roket");
roket.tipeDrag = 4;
posisiGambar(roket, 320, 240);
pusatGambar(roket, 16, 16);

function update() {
	bl();
	stempel(roket);
	tulis("Drag dimana saja untuk memutar roket", 10, 20);  
}
```

---

### 2. Bedah Kode Langkah demi Langkah

#### Tahap 1: Inisialisasi Aplikasi dan Memuat Aset

* **`mulai();`**
  Perintah awal yang wajib dipanggil untuk memulai dan menginisialisasi aplikasi Basik. Secara otomatis, Basik akan menyiapkan area kanvas dengan ukuran default 800×600 piksel.

* **`let roket = muatGambar("roket");`**
  Fungsi `muatGambar("roket")` memuat berkas gambar roket dari folder aset dan mengembalikan sebuah objek berjenis `Gambar`. Variabel `roket` ini menampung seluruh informasi properti gambar seperti posisi koordinat, ukuran, nilai rotasi, dan status interaksinya.

---

#### Tahap 2: Pengaturan Sifat dan Poros Objek

* **`roket.tipeDrag = 4;`**
  Objek `Gambar` pada Basik memiliki properti `tipeDrag` yang mengatur bagaimana objek merespons interaksi seret (*drag*). 
  * Nilai **`4`** mengaktifkan mode **rotasi tanpa sentuh** (*rotasi bebas tanpa harus menyentuh objek langsung*). 
  * Pengguna tidak perlu menekan langsung di atas gambar roket; cukup menyeret kursor mouse di mana saja pada kanvas, dan sudut `rotasi` pada objek roket akan berputar secara otomatis mengikuti arah *drag*.

* **`posisiGambar(roket, 320, 240);`**
  Fungsi ini menentukan posisi awal objek `roket` di kanvas pada koordinat X = 320 dan Y = 240.

* **`pusatGambar(roket, 16, 16);`**
  Perintah ini menentukan titik pusat (*pivot point* / titik tumpu rotasi) pada objek `roket` dengan mengatur koordinat lokal `pusatX` dan `pusatY`. Dengan menetapkan titik pusat pada posisi (16, 16)—misalnya titik tengah untuk gambar berukuran 32×32 piksel—roket akan berputar tepat di poros tengah gambarnya, bukan berputar mengelilingi sudut kiri atas gambar.

---

#### Tahap 3: Loop Pembaruan Layar (`update`)

* **`function update() { ... }`**
  Basik memiliki sistem pembaruan aplikasi otomatis. Fungsi `update()` yang Anda deklarasikan akan dipanggil oleh sistem Basik secara berulang pada setiap *frame* untuk memperbarui tampilan aplikasi.

* **`bl();`**
  Singkatan dari perintah **`bersihkanLayar()`**. Fungsi ini menghapus dan membersihkan seluruh isi kanvas pada setiap *frame* baru. Jika perintah ini tidak dipanggil, gambar roket dan teks dari *frame* sebelumnya akan tetap tertinggal dan menumpuk di layar.

* **`stempel(roket);`**
  Perintah `stempel()` berfungsi menggambar objek ke kanvas. Dengan memasukkan objek `roket`, Basik akan merender gambar roket sesuai koordinat (X, Y) serta derajat `rotasi` terbaru yang sudah dihitung dari aksi *drag* pengguna.

* **`tulis("Drag dimana saja untuk memutar roket", 10, 20);`**
  Perintah `tulis()` menampilkan teks informasi di layar pada posisi koordinat X = 10 dan Y = 20.

---

### 3. Ringkasan Alur Kerja Interaksi

1. **Persiapan**: Aplikasi berjalan via `mulai()`, objek gambar dimuat, dan mode interaksi rotasi diaktifkan (`tipeDrag = 4`).
2. **Pembaruan Berkelanjutan**: Pada setiap *frame* di fungsi `update()`:
   - Layar dibersihkan terlebih dahulu dengan `bl()`.
   - Ketika mouse atau jari diseret di mana saja pada kanvas, nilai sudut `rotasi` roket diperbarui oleh Basik.
   - Gambar `roket` dirender ke layar sesuai posisi dan rotasinya.
   - Petunjuk teks dicetak di bagian atas kanvas.

---

### 4. Hasil yang Diharapkan

Saat kode ini dijalankan:
* Gambar roket akan muncul di tengah-kiri layar pada posisi (320, 240).
* Teks petunjuk muncul di sudut kiri atas layar.
* Setiap kali Anda menekan dan menggeser mouse/sentuhan di area kanvas mana pun, gambar roket akan berputar secara halus mengikuti gerakan seret Anda.

---

## 5. Penutup

Dengan kode dan langkah-langkah di atas, Kita telah mempelajari cara menggabungkan objek gambar dengan interaksi *drag* pada BASIK. Properti `tipeDrag = 4` memungkinkan roket diputar dari mana saja di kanvas, tanpa harus menekan langsung objeknya.

Cobalah kembangkan sendiri dengan mengubah gambar, ukuran kanvas, atau titik poros rotasi, dll untuk memahami pengaruh setiap pengaturan.