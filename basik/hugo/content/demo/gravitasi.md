[Beranda]({{< ref "/" >}})

# Tutorial Basik: Membuat Simulasi Bola Memantul dengan Efek Gravitasi

Tutorial ini akan menjelaskan cara kerja simulasi fisika sederhana menggunakan **Basik**. Kode ini menciptakan gerakan **bola bergerak, jatuh karena gravitasi, dan memantul** ketika menabrak batas layar.

---

## 💡 Konsep Utama (Analogi & Logika)

Bayangkan Kamu melempar bola ke samping di dalam sebuah ruangan berukuran 800×600 piksel:
1. **Kecepatan Horizontal (v_x):** Bola terus bergerak ke kanan/kiri secara konstan.
2. **Gravitasi (grav):** Ada gaya tarik ke bawah yang membuat gerakan jatuh bola semakin lama semakin cepat.
3. **Pantulan (v_y):** Ketika bola menyentuh lantai, bola diberi dorongan ke atas untuk memantul kembali.

---

## 📝 Kode Lengkap Berkomentar

```javascript
// 1. Inisialisasi kanvas Basik
mulai();

// 2. Memuat dan mengatur titik pusat gambar bola
let bola = muatGambar("bola");
pusatGambar(bola, 32, 32);

// 3. Deklarasi variabel gerak fisika
let vx = 3;      // Kecepatan horizontal (ke kanan)
let vy = 0;      // Kecepatan vertikal awal
let grav = 0.1;  // Akselerasi gravitasi

// 4. Perulangan utama yang berjalan di setiap frame
function update() {
    // Tambah kecepatan jatuh akibat gravitasi
    vy += grav;
    
    // Pindahkan koordinat bola
    geserGambar(bola, vx, vy);
    
    // Pantulan Dinding Kanan
    if (bola.x > 768) {
        bola.x = 768;
        vx = -3;
    }
    
    // Pantulan Dinding Kiri
    if (bola.x < 32) {
        bola.x = 32;
        vx = 3;
    }
    
    // Pantulan Atap
    if (bola.y < 32) {
        bola.y = 32;
        vy = 4;
    }
    
    // Pantulan Lantai (Lompatan Bola)
    if (bola.y > 568) {
        bola.y = 568;
        vy = -10;
    }
    
    // Bersihkan layar lama dan gambar bola di posisi baru
    bl();
    stempel(bola);
}
```

---

## 🛠️ Bedah Kode Langkah demi Langkah

### Langkah 1: Inisialisasi Aplikasi dan Gambar
```javascript
mulai();

let bola = muatGambar("bola");
pusatGambar(bola, 32, 32);
```
* **`mulai();`**: Perintah wajib untuk menginisialisasi kanvas aplikasi Basik berukuran standar 800 x 600 piksel.
* **`muatGambar("bola");`**: Memuat aset gambar bernama `"bola"` dari folder aset dan menyimpannya ke dalam variabel `bola` sebagai objek gambar.
* **`pusatGambar(bola, 32, 32);`**: Menentukan titik pusat rotasi/posisi (*anchor point*) di tengah gambar bola (32 piksel dari kiri dan atas).

---

### Langkah 2: Mengatur Variabel Vektor dan Fisika
```javascript
let vx = 3;
let vy = 0;
let grav = 0.1;
```
* **`vx = 3`**: Kecepatan horizontal sebesar 3 piksel per *frame* ke arah kanan.
* **`vy = 0`**: Kecepatan awal vertikal bernilai 0 (bola mulai jatuh dari kondisi diam).
* **`grav = 0.1`**: Besarnya akselerasi gravitasi yang secara bertahap menambah nilai `vy` setiap *frame*.

---

### Langkah 3: Fungsi Perulangan Utama (`update`)
```javascript
function update() {
    vy += grav;
    geserGambar(bola, vx, vy);
    ...
```
* **`function update()`**: Fungsi *event handler* bawaan Basik yang dipanggil secara otomatis terus-menerus di setiap pembaruan layar (*frame loop*).
* **`vy += grav;`**: Menerapkan gaya gravitasi. Di setiap *frame*, kecepatan jatuh bertambah 0.1 piksel.
* **`geserGambar(bola, vx, vy);`**: Mengubah posisi objek bola berdasarkan kecepatan horizontal (`vx`) dan kecepatan vertikal (`vy`).

---

### Langkah 4: Deteksi Batas Layar & Logika Pantulan (*Collision Detection*)

Kanvas Basik memiliki ukuran 800 x 600 piksel. Karena titik pusat bola berada di radius 32 piksel, maka batas efektif gerakan bola berada di kisaran X (32 s/d 768) dan Y (32 s/d 568).

#### A. Pantulan Dinding Kanan dan Kiri
```javascript
if (bola.x > 768) {
    bola.x = 768;
    vx = -3;
}

if (bola.x < 32) {
    bola.x = 32;
    vx = 3;
}
```
* **Jika `bola.x > 768` (Menabrak Dinding Kanan):** Posisi dikunci di 768 agar bola tidak keluar layar, lalu `vx` diubah menjadi `-3` (pantulkan ke arah kiri).
* **Jika `bola.x < 32` (Menabrak Dinding Kiri):** Posisi dikunci di 32, lalu `vx` diubah menjadi `3` (pantulkan ke arah kanan).

#### B. Pantulan Atas dan Lantai
```javascript
if (bola.y < 32) {
    bola.y = 32;
    vy = 4;
}

if (bola.y > 568) {
    bola.y = 568;
    vy = -10;
}
```
* **Jika `bola.y < 32` (Menabrak Atap):** Posisi dikunci di 32, lalu `vy` diubah menjadi `4` untuk mendorong bola kembali ke bawah.
* **Jika `bola.y > 568` (Menabrak Lantai):** Posisi dikunci di 568. Nilai `vy` diubah menjadi `-10` untuk memberikan dorongan kuat ke atas (efek pantulan tinggi).

---

### Langkah 5: Membersihkan Layar dan Merender Gambar
```javascript
    bl();
    stempel(bola);
}
```
* **`bl();`**: Singkatan dari `bersihkanLayar()`. Menghapus jejak visual dari *frame* sebelumnya agar tampilan tidak berbayang/menumpuk.
* **`stempel(bola);`**: Menggambar objek bola ke posisi X dan Y terbarunya di atas kanvas.

---

## 🎮 Tantangan Eksperimen Interaktif

Cobalah memodifikasi kode di atas untuk melihat efek perubahan logika fisikanya:
1. **Gravitasi Luar Angkasa:** Ubah `let grav = 0.02;` dan amati bagaimana bola tampak melayang lambat.
2. **Lompatan Super:** Ubah `vy = -10` pada bagian lantai menjadi `vy = -15` agar bola memantul lebih tinggi.
3. **Kontrol Interaktif:** Tambahkan fungsi `mouseDitekan()` untuk memindahkan bola ke posisi kursor mouse secara langsung ketika layar diklik.