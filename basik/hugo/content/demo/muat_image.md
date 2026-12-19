[Beranda]({{< ref "/" >}})

# Tutorial Pemrograman BASIK: Membuat Tampilan Luar Angkasa

Panduan ini akan membahas cara menyusun tampilan visual bertema luar angkasa menggunakan BASIK. 

Dalam tutorial ini, kita akan membuat tampilan yang terdiri dari gambar latar belakang bintang, beberapa objek bintang yang tersebar, serta sebuah roket yang diatur ukuran dan kemiringannya.

Pendekatan tutorial ini berfokus pada logika dan keterbacaan kode agar kamu dapat memahami fungsi setiap perintah secara intuitif.

---

## Kode Program Utuh

Berikut adalah kode JavaScript utuh menggunakan framework BASIK yang akan kita bahas:

```javascript
mulai();

let bg = muatGambar("bg_bintang");
let bintang = muatGambar("bintang");

let roket = muatGambar("roket");
ukuranGambar(roket, 100, 200);
roket.rotasi = 45;

function update() {
	stempel(bg);
	stempel(bintang, 100, 100);	
	stempel(bintang, 400, 300);	
	stempel(bintang, 600, 250);
	stempel(bintang, 600, 400);
	stempel(roket, 160, 120);
}
```

---

## Breakdown Perintah dan Alur Kerja Kode

Untuk memahami alur kerja program di atas, mari kita bedah baris demi baris berdasarkan fungsinya:

### 1. Inisialisasi Aplikasi (`mulai()`)
* **`mulai();`**
  Perintah ini adalah langkah dasar untuk mengawali dan menjalankan aplikasi BASIK. Saat dipanggil, BASIK secara otomatis menyiapkan kanvas tempat objek visual digambarkan (secara bawaan berukuran panjang 800 piksel dan lebar 600 piksel dengan mode layar penuh).

### 2. Pemuatan Aset Gambar (`muatGambar()`)
* **`let bg = muatGambar("bg_bintang");`**
  Fungsi `muatGambar()` bertugas memuat file gambar dari direktori aset proyek ke dalam memori aplikasi. Hasil dari perintah ini disimpan ke dalam variabel `bg` sebagai sebuah **objek Gambar**. Pada baris ini, kita memuat gambar latar belakang bernama `"bg_bintang"`.
* **`let bintang = muatGambar("bintang");`**
  Fungsi ini memuat aset gambar bernama `"bintang"` dan menyimpannya ke dalam variabel `bintang`. Dengan menyimpannya ke dalam variabel, kita dapat menstempel gambar bintang tersebut berkali-kali di berbagai posisi kanvas tanpa harus memuat ulang dari berkas file.
* **`let roket = muatGambar("roket");`**
  Memuat aset gambar `"roket"` dan menyimpannya ke dalam variabel `roket`. Memuat gambar ke dalam objek variabel terlebih dahulu sangat penting jika kita ingin mengubah properti khusus seperti ukuran atau rotasinya sebelum digambarkan ke layar.

### 3. Manipulasi Properti Objek Gambar
* **`ukuranGambar(roket, 100, 200);`**
  Perintah `ukuranGambar()` digunakan untuk menyesuaikan dimensi panjang dan lebar dari suatu objek gambar. 
  * Parameter pertama (`roket`) adalah objek gambar yang akan diubah ukurannya.
  * Parameter kedua (`100`) menentukan panjang gambar dalam piksel.
  * Parameter ketiga (`200`) menentukan lebar gambar dalam piksel.
* **`roket.rotasi = 45;`**
  Setiap objek `Gambar` pada BASIK memiliki properti `rotasi` untuk mengatur derajat kemiringan objek. Nilai `45` memutar objek roket searah jarum jam sebesar 45 derajat dari posisi aslinya (rentang nilai rotasi berada di antara 0 hingga 360 derajat).

### 4. Fungsi Pembaruan Layar (`function update()`)
* **`function update() { ... }`**
  Di dalam BASIK, `update` merupakan fungsi penangan kejadian (**event handler**) khusus yang dijalankan secara otomatis dan terus-menerus setiap kali aplikasi melakukan pembaruan tampilan (**frame update**). Seluruh Perintah untuk menggambar objek ke layar diletakkan di dalam blok fungsi ini.

### 5. Menstempel Gambar ke Kanvas (`stempel()`)
* **`stempel(bg);`**
  Fungsi `stempel()` digunakan untuk menampilkan gambar ke atas kanvas. Jika koordinat posisi tidak ditentukan secara eksplisit, gambar `bg` akan ditempatkan menutupi area kanvas bawaan.
* **`stempel(bintang, 100, 100);`**
  Menstempel objek `bintang` pada posisi koordinat horizontal **x = 100** dan vertikal **y = 100**.
* **`stempel(bintang, 400, 300);`**
  Menstempel objek `bintang` kedua pada posisi koordinat **x = 400** dan **y = 300**.
* **`stempel(bintang, 600, 250);`**
  Menstempel objek `bintang` ketiga pada posisi koordinat **x = 600** dan **y = 250**.
* **`stempel(bintang, 600, 400);`**
  Menstempel objek `bintang` keempat pada posisi koordinat **x = 600** dan **y = 400**.
* **`stempel(roket, 160, 120);`**
  Menstempel objek `roket` (yang ukurannya telah diubah menjadi 100x200 dan diputar 45 derajat) pada koordinat **x = 160** dan **y = 120**.

---

## Konsep Penting dalam Pemrograman BASIK

1. **Urutan Penempelan Layering**
   Proses penggambaran dilakukan secara berurutan dari atas ke bawah di dalam fungsi `update()`. Oleh karena itu, perintah `stempel(bg)` dipanggil paling awal agar berada di lapisan paling belakang, kemudian ditimpa oleh objek `bintang` dan `roket` di atasnya.

2. **Perbedaan Penstempelan Teks vs Objek Gambar**
   BASIK memungkinkan penstempelan langsung menggunakan nama file string (misalnya `stempel("roket", x, y)`) untuk kemudahan pemula. Namun, jika kamu membutuhkan kontrol lebih seperti rotasi dan pengubahan ukuran, penggunaan fungsi `muatGambar()` untuk membuat objek gambar adalah metode yang direkomendasikan.

---

## Tantangan Praktis (Hands-on Challenge)

Cobalah ubah beberapa bagian kode ini untuk melihat hasilnya secara langsung:
* Ubah nilai `roket.rotasi = 45;` menjadi `90` atau `180` untuk mengubah arah hadap roket.
* Tambahkan satu baris `stempel(bintang, 200, 450);` di dalam fungsi `update()` untuk menambah bintang di area bawah.
* Sesuaikan ukuran roket menjadi simetris dengan `ukuranGambar(roket, 150, 150);`.

