# Panduan Penanganan Event di BASIK

## 1. Konsep Dasar & Arsitektur Event
**BASIK** menerapkan mekanisme penanganan *event* (*event handling*) yang disederhanakan untuk memudahkan pembuatan aplikasi 2D. Dibandingkan menggunakan penambah pendengar event (*event listener*) manual yang rumit, BASIK bekerja secara otomatis. 

Ketika sebuah *event* terjadi (seperti klik mouse atau penekanan tombol keyboard), sistem BASIK secara otomatis mencari deklarasi fungsi *callback* yang sesuai di dalam kode program Anda dan langsung memanggilnya. Jika fungsi tersebut terdeklarasikan, instruksi di dalamnya akan dieksekusi seketika.

## 2. Daftar Callback Event dan Pemanggil Data Input

### Callback Event Bawaan
BASIK menyediakan sejumlah fungsi *callback* bawaan yang dipanggil otomatis saat aksi tertentu dipicu oleh pengguna:
* **Event Mouse & Touch:**
  * `mouseDitekan`: Dipanggil saat tombol mouse mulai ditekan.
  * `mouseDilepas`: Dipanggil saat tombol mouse mulai dilepaskan.
  * `mouseGerak`: Dipanggil saat kursor mouse digerakkan di atas kanvas.
  * `mouseDitap`: Dipanggil saat layar atau mouse di-*tap*.
  * `mouseMulaiDrag`: Dipanggil tepat ketika aksi *drag* dimulai.
  * `mouseSelesaiDrag`: Dipanggil ketika aksi *drag* dihentikan.
* **Event Keyboard:**
  * `keyboardDitekan`: Dipanggil saat ada tombol keyboard yang ditekan.
  * `keyboardDilepas`: Dipanggil saat tombol keyboard dilepaskan.
* **Event Sistem / Game Loop:**
  * `update`: Dipanggil secara terus-menerus pada setiap pembaharuan aplikasi.

### Pembaca Data Input Terpisah
Informasi detail atau data numerik mengenai *event* diambil melalui fungsi pembantu terpisah:
* **Posisi & Pergerakan Mouse:** `mouseX()` dan `mouseY()` mengembalikan posisi koordinat terkini kursor. `mouseGerakX()` dan `mouseGerakY()` memberikan besar pergerakan horizontal dan vertikal kursor.
* **Status & Drag Mouse:** `mouseDitekan()` mengembalikan nilai *boolean* apakah mouse sedang ditahan. `mouseDidrag()` mengecek status *drag*, sementara `mouseDragX()` dan `mouseDragY()` mengukur pergeseran dari titik awal drag (`mouseDragAwalX()` dan `mouseDragAwalY()`).
* **Status Keyboard:** `tombolDitahan(key)` mengecek apakah tombol spesifik sedang ditahan. `tombolEvent()` mengembalikan nilai *string* tombol terakhir yang memicu *event*.

## 3. Penanganan Event & Interaksi pada Objek `Gambar`
Selain *callback* global, objek `Gambar` yang dimuat menggunakan perintah `muatGambar()` memiliki properti interaktif internal untuk mendeteksi aksi pengguna:
* **Properti Status Interaksi:** `diTekan` (atau `ditekan`) bernilai *true* jika objek gambar disentuh/ditekan. `diDrag` menandakan gambar sedang ditarik.
* **Tipe Drag & Posisi Awal:** `tipeDrag` menentukan mode *drag* (1 = geser, 2 = rotasi, 3 = geser tanpa sentuh, 4 = rotasi tanpa sentuh). Nilai koordinat awal *drag* tersimpan di `dragAwalX` dan `dragAwalY`.
* **Deteksi Area & Kolisi:** `poinDidalamGambar(img, x, y)` mengecek apakah titik koordinat berada di dalam area objek gambar. Fungsi `gambarTabrakan(img1, img2)` mengecek terjadinya tabrakan antar-objek gambar.

---

## 4. Contoh Kode Program Interaktif Utuh

Berikut adalah contoh program lengkap yang menampilkan interaksi stempel gambar, pembacaan tombol keyboard, serta animasi *update loop*:

```javascript
// Inisialisasi kanvas BASIK
mulai(800, 600);

let skor = 0;
let posisiPemainX = 400;
let posisiPemainY = 300;

// Callback otomatis saat mouse ditekan
function mouseDitekan() {
  // Menstempel gambar roket di posisi klik mouse
  stempel("roket", mouseX(), mouseY());
  skor += 10;
}

// Callback otomatis saat tombol keyboard ditekan
function keyboardDitekan() {
  let tombol = tombolEvent();
  tulis("Tombol ditekan: " + tombol, 20, 50);
}

// Loop pembaharuan utama aplikasi
function update() {
  // Membersihkan layar setiap frame
  bl();

  // Membaca input penahanan tombol keyboard untuk pergerakan
  if (tombolDitahan("ArrowLeft")) {
    posisiPemainX -= 5;
  }
  if (tombolDitahan("ArrowRight")) {
    posisiPemainX += 5;
  }

  // Menampilkan informasi teks dan status mouse
  tulis("Skor: " + skor, 20, 20);
  tulis("Posisi Mouse X: " + mouseX() + ", Y: " + mouseY(), 20, 80);

  // Menggambar pemain di posisi terbaru
  stempel("roket", posisiPemainX, posisiPemainY);
}
```

---

## 5. Bedah Kode (Breakdown per Bagian)

* **Inisialisasi (`mulai(800, 600)`)**: Perintah utama untuk membuka aplikasi BASIK dan menyiapkan kanvas berukuran 800x600 piksel.
* **Fungsi `mouseDitekan()`**: Begitu tombol mouse ditekan, BASIK mendeteksi deklarasi ini dan langsung mengeksekusinya. Fungsi `stempel()` mencetak objek gambar di lokasi koordinat yang dibaca oleh `mouseX()` dan `mouseY()`.
* **Fungsi `keyboardDitekan()`**: Dipanggil otomatis setiap kali ada tombol keyboard yang ditekan. Fungsi `tombolEvent()` mengambil data tombol tersebut untuk ditampilkan di layar melalui perintah `tulis()`.
* **Fungsi `update()` & `bl()`**: Fungsi `update()` berjalan otomatis setiap *frame*. Pemanggilan `bl()` (singkatan dari `bersihkanLayar()`) memastikan layar dibersihkan terlebih dahulu agar tampilan gambar tidak bertumpuk.
* **Pemeriksaan `tombolDitahan()`**: Di dalam *loop* `update()`, perintah `tombolDitahan("ArrowLeft")` memeriksa secara *real-time* apakah tombol panah sedang ditekan untuk memperbarui posisi objek.

---

## 6. Rangkuman Pembelajaran

1. **Efisiensi Kode**: Anda tidak perlu memanggil pendaftaran pendengar event secara manual; cukup buat fungsi dengan nama standar seperti `mouseDitekan()` atau `keyboardDitekan()`.
2. **Pemisahan Callback dan Data**: *Callback* berfungsi sebagai pemicu aksi (*trigger*), sedangkan detail nilai (seperti koordinat `mouseX()` atau nama tombol `tombolEvent()`) dibaca menggunakan fungsi pembantu terpisah.
3. **Fleksibilitas Objek**: Selain *callback* global, setiap objek `Gambar` menyimpan status interaksinya sendiri seperti `diTekan` atau `diDrag`.

---

## 7. Tantangan Praktis (Hands-On Challenge)

Cobalah modifikasi contoh kode di atas dengan menambahkan fitur berikut:
1. **Efek Ubah Ukuran**: Saat gambar ditekan, ubah ukurannya menggunakan properti `panjang` dan `lebar` pada objek `Gambar`.
2. **Deteksi Tabrakan**: Muat dua gambar menggunakan `muatGambar()` dan periksa apakah terjadi interaksi tabrakan menggunakan `gambarTabrakan(img1, img2)` di dalam fungsi `update()`.

🎮 Ingin kita buatkan aplikasi atau gim simulasi interaktif sederhana langsung menggunakan kanvas BASIK ini?