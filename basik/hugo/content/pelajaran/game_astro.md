[Beranda]({{< ref "/" >}})

---

Di tutorial sebelumnya kita sudah mempelajari banyak konsep di BASIK.  
Sekarang kita akan mencoba membuat sebuah game sederhana.

### **1. Gambaran Umum Proyek**
Kode ini merancang sebuah **game interaktif sederhana**: pemain mengendalikan karakter **astronot** yang bergerak mengikuti kursor *mouse*. Di saat yang sama, sebuah **bintang** meluncur dari kanan ke kiri. Tugas pemain adalah mengarahkan astronot untuk menyentuh bintang. Setiap kali terjadi benturan (tabrakan) antara astronot dan bintang, posisi bintang akan di-*reset* kembali ke sisi kanan layar dengan ketinggian acak, dan skor pemain (*nilai*) akan bertambah **5 poin**.

---

### **2. Penjelasan Lengkap Langkah demi Langkah**

#### **Langkah 1: Inisialisasi dan Pemuatan Aset Utama**
Di bagian awal program, dilakukan persiapan aplikasi dan pembentukan variabel dasar sebelum *looping* game berjalan:

```javascript
mulai();

let astro = muatGambar("astronot");
let bintang = muatGambar("bintang");
let nilai = 0;
warnaGaris(210);
```

* **`mulai();`**: Perintah wajib awal untuk menjalankan aplikasi berbasis kanvas di platform BASIK.
* **`let astro = muatGambar("astronot");`**: Memuat aset gambar astronot dari folder *asset* dan menyimpannya ke dalam objek `astro` agar properti seperti posisi `x` dan `y` dapat dimodifikasi.
* **`let bintang = muatGambar("bintang");`**: Memuat aset gambar bintang ke dalam objek `bintang`.
* **`let nilai = 0;`**: Membuat variabel penampung skor awal pemain dengan nilai `0`.
* **`warnaGaris(210);`**: Mengeset indeks warna garis yang digunakan untuk elemen visual pada kanvas. Ini akan menentukan warna teks yang akan kita pakai. Kita menggunakan warna kuning yang mencolok agar tulisan bisa dibedakan dengan jelas dari background.

---

#### **Langkah 2: Pergerakan Kontrol Karakter Utama**
Fungsi `update()` di BASIK dijalankan secara terus-menerus (*frame by frame*) untuk memproses logika animasi dan masukan pengguna:

```javascript
function update() {
  astro.x = mouseX();
  astro.y = mouseY();
```

* **`astro.x = mouseX();`** dan **`astro.y = mouseY();`**: Mengaitkan posisi koordinat horizontal (`x`) dan vertikal (`y`) dari objek astronot agar selalu berada di posisi kursor *mouse* pengguna. Karakter astronot akan bergerak secara instan mengikuti pergerakan *mouse*.

---

#### **Langkah 3: Logika Pergerakan dan *Respawn* Bintang**

```javascript
  bintang.x -= 4;
  if (bintang.x < 0) {
    bintang.x = 800;
    bintang.y = acak(0, 500);
  }
```

* **`bintang.x -= 4;`**: Mengurangi koordinat `x` objek bintang sebanyak 4 piksel pada setiap *frame*, sehingga bintang tampak bergerak meluncur ke arah kiri.
* **`if (bintang.x < 0)`**: Kondisi untuk mengecek apakah bintang sudah melewati batas paling kiri layar (koordinat `x < 0`).
* **`bintang.x = 800; bintang.y = acak(0, 500);`**: Jika bintang keluar layar di sebelah kiri, posisinya dikembalikan ke batas kanan layar (`x = 800`) dan koordinat vertikalnya (`y`) diacak antara kisaran `0` hingga `500` piksel.

---

#### **Langkah 4: Deteksi Tabrakan dan Penambahan Poin**

```javascript
  if (gambarTabrakan(astro, bintang)) {
    bintang.x = 800;
    bintang.y = acak(0, 500);    
    nilai += 5;
  }
```

* **`gambarTabrakan(astro, bintang)`**: Fungsi bawaan BASIK yang mengecek apakah area batas (*bounding box*) dari objek `astro` dan `bintang` saling bertabrakan/bersentuhan.
* **Proses saat bertabrakan**: Jika bernilai `true`, posisi bintang langsung di-*reset* kembali ke koordinat `x = 800` dengan `y` acak, serta skor pemain bertambah **5 poin** (`nilai += 5`).

---

#### **Langkah 5: Rendering Visual ke Layar**

```javascript
  bl();
  stempel("bg_bintang");
  stempel(astro);
  stempel(bintang);
  
  tulis("nilai: " + nilai, 350, 40);
}
```

* **`bl();`**: Singkatan dari perintah `bersihkanLayar()`, berfungsi menghapus tampilan sisa dari *frame* sebelumnya agar gambar tidak meninggalkan jejak visual.
* **`stempel("bg_bintang");`**: Menampilkan gambar latar belakang (*background*) ruangan angkasa bernama `"bg_bintang"`.
* **`stempel(astro);`** & **`stempel(bintang);`**: Menampilkan objek gambar astronot dan bintang sesuai koordinat `x` dan `y` terbarunya.
* **`tulis("nilai: " + nilai, 350, 40);`**: Menampilkan teks papan skor di posisi koordinat `x = 350` dan `y = 40`.

---

### **3. Penerapan Berpikir Komputasional (Computational Thinking)**

Pengembangan skrip ini melatih empat pilar berpikir komputasional:
1. **Dekomposisi**: Memecah pembuatan game menjadi sub-masalah kecil: penyiapan aset, pergerakan pemain via *mouse*, pergerakan otomatis musuh/bintang, deteksi tabrakan, dan pembaruan visual skor.
2. **Pengenalan Pola**: Mengidentifikasi bahwa pembaruan posisi bintang saat melebihi batas layar memiliki pola yang sama dengan saat bintang tertangkap oleh astronot.
3. **Abstraksi**: Menggunakan fungsi *bounding box* otomatis `gambarTabrakan()` tanpa perlu menghitung rumus trigonometri atau jarak piksel secara manual.
4. **Perancangan Algoritma**: Menyusun alur eksekusi sekuensial dan terstruktur dalam fungsi `update()` (input → update posisi → deteksi kondisi → *render* visual).

---

### **4. Tantangan Eksperimen Mandiri (Hands-On Challenge)**

Untuk memperdalam pemahaman, cobalah melakukan modifikasi kecil pada kode tersebut:
1. **Ubah Kecepatan Bintang**: Ubah `bintang.x -= 4;` menjadi `bintang.x -= 8;` dan perhatikan bagaimana tingkat kesulitan game bertambah.
2. **Ubah Bobot Skor**: Ubah `nilai += 5;` menjadi `nilai += 10;` saat terjadi tabrakan.
3. **Tambah Kondisi Menang**: Tambahkan perintah kondisi `if (nilai >= 50)` di dalam fungsi `update()` untuk menampilkan teks `"Kamu Menang!"` menggunakan fungsi `tulis()`.

---
