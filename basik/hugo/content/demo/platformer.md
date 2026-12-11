[Beranda]({{< ref "/" >}})

# Panduan Belajar: Membuat Gim Platformer Astronot Sederhana dengan Basik

Selamat datang di panduan pembuatan gim 2D! Pada tutorial ini, kita akan belajar cara membangun sebuah gim *platformer* sederhana menggunakan **Basik**, sebuah *framework* pemrograman yang dirancang khusus agar pembuatan aplikasi visual dan gim menjadi mudah, seru, dan intuitif.

Melalui proyek gim ini, kamu akan memandu seorang **Astronot** untuk bergerak ke kiri dan kanan, melompat melawan gravitasi, berdiri di atas balok halangan, serta mengumpulkan bintang ajaib yang berpindah tempat secara acak. 

Mari kita bedah dan bangun kodenya langkah demi langkah!

---

## 1. Mengenal Konsep Utama Gim Platformer

Sebelum mengetik kode, mari kita gunakan pendekatan **Dekomposisi**—satu dari empat pilar *Computational Thinking*—dengan memecah sistem gim ini menjadi empat bagian utama yang lebih mudah dipahami:

1. **Kanvas & Objek Visual**: Area panggung permainan tempat karakter astronot, halangan (kotak), dan bintang ditampilkan.
2. **Sistem Fisika (Gravitasi & Lompatan)**: Gaya tarik ke bawah yang membuat astronot jatuh dan aturan agar astronot bisa mendarat di lantai atau di atas balok.
3. **Kontrol Pemain (Keyboard Input)**: Respons perintah saat pemain menekan tombol panah kiri, kanan, dan atas pada keyboard.
4. **Interaksi & Skor (Tabrakan Objek)**: Deteksi saat astronot menyentuh bintang sehingga posisi bintang berpindah ke lokasi baru.

---

## 2. Langkah 1: Membuka Kanvas dan Menyiapkan Variabel Fisika

Setiap gim membutuhkan "panggung" untuk tampil dan variabel untuk menyimpan keadaan (*state*) permainan.

<div class='code-cont'>

```javascript
mulai(320, 240);

let velY = 0;
let velX = 2;
let diLantai = false;
let accY = 0.1;
```

</div>

### Penjelasan Kode:
* **`mulai(320, 240);`**: Perintah awal dalam Basik untuk membuat kanvas permainan berukuran lebar 320 piksel dan tinggi 240 piksel. Angka `(0,0)` berada di pojok kiri-atas kanvas, sedangkan `(320, 240)` berada di pojok kanan-bawah.
* **`let velY = 0;`**: Singkatan dari *Velocity Y* (kecepatan vertikal/ke atas-bawah). Nilai positif berarti bergerak turun ke bawah, sedangkan nilai negatif berarti bergerak naik ke atas.
* **`let velX = 2;`**: Kecepatan mendatar (horizontal) astronot saat bergerak ke kanan atau kiri sebesar 2 piksel per *frame*.
* **`let diLantai = false;`**: Variabel sakelar (*boolean*) untuk mencatat apakah astronot sedang menyentuh permukaan pijakan atau sedang melayang di udara.
* **`let accY = 0.1;`**: Singkatan dari *Acceleration Y* (percepatan gravitasi). Angka `0.1` akan terus menambah kecepatan jatuh astronot secara konstan, menirukan efek tarik gravitasi di dunia nyata.

---

## 3. Langkah 2: Memuat Objek Gambar (Sprite)

Agar gim terlihat menarik, kita memuat gambar luar (*asset*) seperti karakter astronot, kotak halangan, dan bintang.

```javascript
let bintang = muatGambar("bintang.png");
ukuranGambar(bintang, 32, 32);
bintang.y = 100;

let astro = muatGambar("astronot.png");
posisiGambar(astro, 32, 32);
ukuranGambar(astro, 32, 32);

let halangan = muatGambar("kotak.png");
ukuranGambar(halangan, 48, 48);
posisiGambar(halangan, 160, 190);
```

### Analogi & Penjelasan Fitur Basik:
Bayangkan perintah `muatGambar()` seperti mengambil mainan cetakan dari kotak penyimpanan, sedangkan `ukuranGambar()` dan `posisiGambar()` seperti mengatur besar kecil serta lokasi mainan tersebut di atas meja panggung.

| Nama Objek | Ukuran (Panjang x Lebar) | Posisi Awal (X, Y) | Peran dalam Gim |
| :--- | :--- | :--- | :--- |
| **`bintang`** | 32 x 32 piksel | X = 0 (default), Y = 100 | Item target yang harus dikumpulkan astronot. |
| **`astro`** | 32 x 32 piksel | X = 32, Y = 32 | Karakter utama yang dikendalikan oleh pemain. |
| **`halangan`** | 48 x 48 piksel | X = 160, Y = 190 | Balok rintangan yang bisa dipijak atau menghalangi jalan. |

---

## 4. Langkah 3: Menghidupkan Gim dengan Fungsi `update()`

Dalam framework Basik, fungsi `update()` adalah **jantung permainan** (*game loop*). Basik akan secara otomatis memanggil fungsi ini berulang-ulang puluhan kali dalam satu detik (biasanya 60 *frame* per detik).

```javascript
function update() {
    // Seluruh logika gerakan, tabrakan, dan gambar dijalankan di dalam sini! 
}
```

Setiap kali `update()` berjalan, gim akan melakukan tiga hal berurutan:
1. Memperbarui koordinat posisi karakter (berdasarkan gravitasi dan input tombol).
2. Mengecek apakah terjadi tabrakan antar-objek.
3. Membersihkan dan menggambar ulang semua elemen visual di posisi yang baru.

---

## 5. Langkah 4: Logika Gravitasi dan Mendarat di Lantai

Di bagian awal fungsi `update()`, kita menerapkan hukum fisika gravitasi dan batas bawah kanvas.

```javascript
velY += accY;
astro.y += batasi(velY, -31, 31);

if (velY > 0) {
    diLantai = false;

    if (astro.y + 32 > 240) {
        diLantai = true;
        velY = 1;
        astro.y = 240 - 32;
    }

    if (!diLantai && gambarTabrakan(astro, halangan)) { 
        astro.y = halangan.y - 32;
        velY = 1;
        diLantai = true;
    }
}
```

### Cara Kerja Logika Fisika:
1. **Penambahan Gravitasi**: `velY += accY;` menambah kecepatan jatuh astronot sebesar `0.1` setiap *frame*.
2. **Pembatasan Kecepatan Maksimal**: Perintah `batasi(velY, -31, 31)` bertindak seperti "rem pengaman" agar kecepatan jatuh atau melompat astronot tidak melampaui batas ekstrim (±31 piksel) yang bisa menembus dinding kanvas.
3. **Mengecek Saat Jatuh (`velY > 0`)**:
   * **Batas Dasar Kanvas**: Karena tinggi kanvas adalah 240 piksel dan tinggi astronot 32 piksel, posisi kaki astronot berada pada `astro.y + 32`. Jika nilainya melebihi 240, astronot telah menyentuh tanah. Kita kunci posisinya di `astro.y = 240 - 32` (yaitu Y = 208) dan tandai `diLantai = true`.
   * **Menjajaki Halangan Balok**: Jika astronot jatuh dari atas dan menabrak balok halangan (`gambarTabrakan(astro, halangan)`), astronot akan hinggap di atas balok tersebut (`astro.y = halangan.y - 32`) dan status mendarat aktif (`diLantai = true`).

---

## 6. Langkah 5: Kontrol Gerak Kanan-Kiri dan Dinding Halangan

Selanjutnya, kita menambahkan kemampuan menggerakkan astronot ke kanan dan kiri menggunakan tombol panah keyboard.

```javascript
if (tombolDitahan("ArrowRight")) {
    astro.x += velX;

    if (astro.x + 32 > 320) astro.x = 320 - 32; 

    if (gambarTabrakan(astro, halangan)) {
        astro.x = halangan.x - 32;
    }
}

if (tombolDitahan("ArrowLeft")) {
    astro.x -= velX;
    if (astro.x < 0) astro.x = 0;

    if (gambarTabrakan(astro, halangan))
        astro.x = halangan.x + 48;
}
```

### Mekanisme Kontrol & Batas Sisi:
* **`tombolDitahan("ArrowRight")`**: Mengecek apakah tombol panah kanan sedang ditekan. Jika ya, koordinat X astronot bertambah sebanyak `velX` (2 piksel).
  * **Batas Kanan Layar**: Jika `astro.x + 32 > 320`, posisinya ditahan di `320 - 32` (288 piksel) agar tidak keluar layar.
  * **Tabrakan Kiri Balok**: Jika astronot menabrak kotak dari sisi kiri, posisinya dikunci tepat di batas kiri balok (`halangan.x - 32`).
* **`tombolDitahan("ArrowLeft")`**: Mengecek panah kiri. Koordinat X berkurang sebesar `velX`.
  * **Batas Kiri Layar**: Jika `astro.x < 0`, posisinya ditahan di `0`.
  * **Tabrakan Kanan Balok**: Jika astronot menabrak kotak dari sisi kanan, posisinya dikunci tepat di batas kanan balok (`halangan.x + 48` karena lebar kotak adalah 48 piksel).

---

## 7. Langkah 6: Mekanik Melompat dan Mengumpulkan Bintang

Gim tidak akan seru tanpa kemampuan melompat dan tujuan aksi (*goal*)!

```javascript
if (tombolDitahan('ArrowUp')) {
    if (diLantai) {
        velY = -4;
        astro.y += velY;
        diLantai = false;
    }
}

if (gambarTabrakan(astro, bintang)) { 
    bintang.x = acak(0, 300);
}
```

### Penjelasan Logika:
1. **Lompatan Bertahap**: Saat panah atas ditekan (`ArrowUp`), kita cek apakah astronot sedang berada di lantai (`diLantai == true`). Jika ya, kita berikan impuls dorongan ke atas berupa nilai negatif `velY = -4`. Karena `velY` bernilai negatif, astronot akan meluncur ke atas sebelum akhirnya gravitasi `accY` memperlambat dan menariknya kembali ke bawah.
2. **Koleksi Bintang Ajaib**: Fungsi `gambarTabrakan(astro, bintang)` memeriksa apakah area astronot bersentuhan dengan bintang. Jika bersentuhan, perintah `bintang.x = acak(0, 300);` akan serta-merta memindahkan lokasi X bintang ke angka acak antara 0 hingga 300 piksel, seolah-olah bintang menghilang dan muncul kembali di tempat baru!

---

## 8. Langkah 7: Membersihkan Layar dan Mencetak Gambar (Rendering)

Di bagian akhir fungsi `update()`, kita harus menampilkan posisi terbaru dari seluruh objek ke atas kanvas.

```javascript
bl();
stempel(astro);
stempel(halangan); 
stempel(bintang);
```

### Analogi *Stempel* dan *Bersihkan Layar*:
* **`bl();`**: Singkatan dari `bersihkanLayar()`. Analoginya seperti menghapus papan tulis dengan kain lap hingga bersih sebelum kita menggambar adegan frame berikutnya. Jika kita lupa memanggil `bl()`, gambar astronot dari frame sebelumnya akan tertinggal dan meninggalkan jejak garis panjang di layar!
* **`stempel(objek)`**: Berfungsi mencetak objek gambar ke layar sesuai koordinat `x` dan `y` yang sudah diperbarui. Bayangkan seperti membubuhkan cap stempel tinta ke kertas tepat di posisi objek berada.

---

## 9. Kode Utuh dan Tantangan Eksperimen Mandiri

Berikut adalah penulisan skrip lengkap dari gim platformer astronot kita:

```javascript
// 1. Inisialisasi Kanvas & Variabel Fisika
mulai(320, 240);

let velY = 0;
let velX = 2;
let diLantai = false;
let accY = 0.1;

// 2. Memuat Objek Gambar
let bintang = muatGambar("bintang.png");
ukuranGambar(bintang, 32, 32);
bintang.y = 100;

let astro = muatGambar("astronot.png");
posisiGambar(astro, 32, 32);
ukuranGambar(astro, 32, 32);

let halangan = muatGambar("kotak.png");
ukuranGambar(halangan, 48, 48);
posisiGambar(halangan, 160, 190);

// 3. Game Loop Utama
function update() {
    // Penerapan Gravitasi
    velY += accY;
    astro.y += batasi(velY, -31, 31);

    // Pengecekan Mendarat
    if (velY > 0) {
        diLantai = false;

        // Landasan Lantai Bawah
        if (astro.y + 32 > 240) {
            diLantai = true;
            velY = 1;
            astro.y = 240 - 32;
        }

        // Landasan Atas Balok Halangan
        if (!diLantai && gambarTabrakan(astro, halangan)) { 
            astro.y = halangan.y - 32;
            velY = 1;
            diLantai = true;
        }
    }

    // Gerak Kanan
    if (tombolDitahan("ArrowRight")) {
        astro.x += velX;
        if (astro.x + 32 > 320) astro.x = 320 - 32;
        if (gambarTabrakan(astro, halangan)) {
            astro.x = halangan.x - 32;
        }
    }
  
    // Gerak Kiri
    if (tombolDitahan("ArrowLeft")) {
        astro.x -= velX;
        if (astro.x < 0) astro.x = 0;
        if (gambarTabrakan(astro, halangan))
            astro.x = halangan.x + 48;
    }

    // Melompat
    if (tombolDitahan('ArrowUp')) {
        if (diLantai) {
            velY = -4;
            astro.y += velY;
            diLantai = false;
        }
    }

    // Mengambil Bintang
    if (gambarTabrakan(astro, bintang)) {
        bintang.x = acak(0, 300);
    }

    // Rendering / Menampilkan ke Layar
    bl();
    stempel(astro);
    stempel(halangan);
    stempel(bintang);
}
```

---

### 🌟 Tantangan Eksperimen Mandiri (*Hands-On Challenge*)

Koding akan terasa lebih menyenangkan jika kamu berani mencoba hal baru! Cobalah lakukan modifikasi kecil pada kode di atas dan amati hasilnya:

1. **Ubah Gravitasi Bulan vs Bumi**: Coba ubah nilai `accY = 0.1` menjadi `accY = 0.05` (gravitasi ringan seperti di Bulan) atau `accY = 0.3` (gravitasi berat). Bagaimana rasanya pergerakan jatuh astronot?
2. **Lompatan Super**: Ubah kekuatan lompatan `velY = -4` pada bagian `ArrowUp` menjadi `velY = -7`. Seberapa tinggi astronot bisa melompat sekarang?
3. **Pindahkan Posisi Bintang ke Atas Balok**: Ubah nilai `bintang.y = 100` menjadi `bintang.y = 150` agar bintang melayang tepat di atas balok halangan!