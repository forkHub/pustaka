[Beranda]({{< ref "/" >}})


### 🚀 Tutorial: Rotasi Objek Gambar dengan Mouse di BASIK

Tutorial ini menjelaskan cara membuat objek gambar (roket) yang dapat diputar secara interaktif menggunakan gerakan mouse.

---

Berikut adalah kode lengkap yang digunakan:

```javascript
mulai();
let roket = muatGambar("roket");
roket.tipeDrag = 2;
posisiGambar(roket, 260, 220);
pusatGambar(roket, 32, 46);

//game loop
function update() {
	bl();
	stempel(roket);
	tulis("Putar roket dengan mouse", 10, 20);
}
```


### 1. Alur Eksekusi Program

Program BASIK dieksekusi melalui dua tahap utama:

1. **Fase Inisialisasi (Dijalankan Sekali di Awal)**
   * Program menginisialisasi kanvas layar melalui `mulai()`.
   * File gambar dimuat dari folder aset dengan `muatGambar()`.
   * Mode interaksi disetel ke `tipeDrag = 2` untuk mengaktifkan fungsi rotasi.
   * Koordinat posisi awal dan titik pusat rotasi diatur menggunakan `posisiGambar()` dan `pusatGambar()`.

2. **Fase Loop Utama (`function update()`)**
   * Fungsi `update()` dipanggil secara otomatis oleh sistem secara berulang-ulang pada setiap frame.
   * Di dalam fungsi `update()`, terjadi 3 langkah rutin:
     1. Layar dibersihkan dengan `bl()` agar tampilan frame sebelumnya tidak menumpuk.
     2. Gambar roket digambar ulang ke kanvas sesuai sudut rotasi terkini menggunakan `stempel()`.
     3. Teks petunjuk ditulis ke layar dengan `tulis()`.

---

### 2. Penjelasan Kode Baris demi Baris

* **`mulai();`**  
  Menyiapkan kanvas utama untuk aplikasi BASIK.

* **`let roket = muatGambar("roket");`**  
  Memuat file gambar `"roket"` dari folder `asset` dan menyimpannya ke dalam variabel objek `roket`.

* **`roket.tipeDrag = 2;`**  
  Mengatur properti rotasi saat objek di-*drag* dengan mouse. Nilai `1` digunakan untuk menggeser posisi objek, sedangkan nilai `2` digunakan untuk memutar objek.

* **`posisiGambar(roket, 260, 220);`**  
  Menentukan posisi koordinat gambar roket pada layar.

* **`pusatGambar(roket, 32, 46);`**  
  Menentukan titik poros rotasi (`pusatX` dan `pusatY`) agar roket berputar tepat di titik tengah/alasnya, bukan di sudut kiri atas gambar.

* **`function update() { ... }`**  
  Fungsi loop utama tempat logika animasi dan pembaruan layar dijalankan secara kontinu:
  * **`bl();`**: Singkatan dari `bersihkanLayar()`, menghapus frame sebelumnya.
  * **`stempel(roket);`**: Merender gambar roket ke kanvas.
  * **`tulis("Putar roket dengan mouse", 10, 20);`**: Menampilkan teks di posisi koordinat (10, 20).

---

🎯 Coba kembangkan sendiri dengan menambahkan **objek kedua yang bisa digeser (bukan diputar)** untuk membandingkan perbedaan `tipeDrag = 1` dan `tipeDrag = 2` dalam satu layar