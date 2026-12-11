[Beranda]({{< ref "/" >}})

### **Tutorial Interaktif Basik: Membuat Simulasi Rotasi Roket**

#### **1. Gambaran Utama (Outcome & Quick Win)**
Dalam tutorial ini, kita akan mempelajari cara membuat program interaktif menggunakan **framework Basik**. Program ini menampilkan gambar roket di tengah layar dan memungkinkan pengguna untuk **memutar posisi roket hanya dengan melakukan *drag* (menggeser kursor atau sentuhan) di area layar mana saja**.

Berikut adalah kode program lengkap yang akan kita pelajari dan bedah bersama:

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

#### **2. Konsep Dasar & Analogi Mental Model**
Untuk memahami alur kerja kode di atas, bayangkan aplikasi Anda seperti sebuah **pertunjukan teater interaktif**:
* **Kanvas Aplikasi (`mulai()`)**: Ini adalah panggung utama tempat seluruh objek visual ditampilkan.
* **Aktor Utama (`let roket`)**: Gambar roket yang diimpor ke panggung dan diberi properti khusus (posisi, titik pusat, dan cara berinteraksi).
* **Sutradara & Proyektor Layar (`function update()`)**: Fungsi otomatis yang terus berjalan untuk membersihkan papan lama (`bl()`) dan menempelkan kembali posisi aktor yang baru di setiap pembaruan tampilan.

---

#### **3. Bedah Kode Langkah demi Langkah (Step-by-Step Breakdown)**

##### **Tahap 1: Inisialisasi & Memuat Gambar**
1. **`mulai();`**
   * **Fungsi:** Memulai dan menyiapkan aplikasi Basik. Perintah ini secara otomatis mencari atau membuat kanvas di dokumen HTML tempat grafik ditarik.
   * **Alasan (*Why*):** Setiap aplikasi visual memerlukan eksekusi awal untuk menyiapkan lingkungan kerja sebelum objek visual ditambahkan.

2. **`let roket = muatGambar("roket");`**
   * **Fungsi:** Memuat file gambar bernama `"roket"` dari folder *asset* dan menyimpannya ke dalam variabel objek `roket`.
   * **Alasan (*Why*):** Memuat gambar sebagai objek memberikan akses ke berbagai properti manipulasi seperti koordinat posisi (`x`, `y`), titik pusat (`pusatX`, `pusatY`), rotasi, dan mode interaksi *drag*.

---

##### **Tahap 2: Pengaturan Properti & Perilaku Objek**
3. **`roket.tipeDrag = 4;`**
   * **Fungsi:** Mengatur mode penggeseran (*drag*) objek `roket` ke tipe `4`.
   * **Penjelasan Detail:** Pada Basik, properti `tipeDrag = 4` menentukan perilaku **"rotasi tanpa sentuh"**. Pengguna tidak perlu mengklik tepat di atas gambar roket; pengguna cukup melakukan *drag* di mana saja di area layar, dan roket akan berputar mengikuti arah penggeseran tersebut.

4. **`posisiGambar(roket, 320, 240);`**
   * **Fungsi:** Menempatkan posisi awal objek `roket` pada titik koordinat **X = 320** dan **Y = 240** piksel di kanvas.
   * **Alasan (*Why*):** Mengatur koordinat awal memastikan objek muncul tepat di lokasi yang diinginkan (misalnya di tengah layar).

5. **`pusatGambar(roket, 16, 16);`**
   * **Fungsi:** Menentukan lokasi titik pusat (*pivot point*) dari gambar `roket` pada koordinat (16, 16) piksel dari objek gambar.
   * **Penjelasan Detail:** Titik pusat berfungsi sebagai sumbu rotasi. Ketika roket diputar via interaksi *drag*, gambar akan berputar mengelilingi titik pusat (16, 16) tersebut.

---

##### **Tahap 3: Siklus Pembaruan Utama (*Update Loop*)**
6. **`function update() { ... }`**
   * **Fungsi:** Mendeklarasikan fungsi *event handler* otomatis yang dipanggil oleh Basik secara berulang setiap kali layar diperbarui.
   * **Alasan (*Why*):** Aplikasi interaktif membutuhkan *looping* kontinu untuk terus memperbarui posisi atau sudut rotasi objek sesuai dengan input pengguna.

7. **`bl();`**
   * **Fungsi:** Singkatan dari `bersihkanLayar()`, yang menghapus seluruh tampilan kanvas.
   * **Alasan (*Why*):** Tanpa menghapus layar sebelum menggambar *frame* baru, objek yang bergerak atau berputar akan meninggalkan jejak visual bertumpuk di layar.

8. **`stempel(roket);`**
   * **Fungsi:** Menggambar atau menempelkan objek `roket` ke atas kanvas berdasarkan posisi dan rotasinya saat ini.
   * **Penjelasan Detail:** Karena dipanggil di dalam `update()`, setiap kali sudut rotasi roket berubah akibat gerakan drag, Basik akan menggambar ulang roket dengan posisi sudut rotasi terbaru.

9. **`tulis("Drag dimana saja untuk memutar roket", 10, 20);`**
   * **Fungsi:** Menampilkan pesan teks instruksi pada lokasi koordinat X = 10 dan Y = 20 piksel.
   * **Alasan (*Why*):** Memberikan petunjuk antarmuka langsung agar pengguna tahu cara berinteraksi dengan aplikasi.

---

#### **4. Ringkasan Perintah & Properti Basik**

Berikut rangkuman perintah yang digunakan dalam kode ini:

| Perintah / Properti | Jenis | Deskripsi Singkat |
| :--- | :--- | :--- |
| **`mulai()`** | Perintah | Memulai aplikasi Basik dan inisialisasi kanvas. |
| **`muatGambar(url)`** | Perintah | Memuat file gambar dari folder *asset* dan mengembalikan objek `Gambar`. |
| **`roket.tipeDrag = 4`** | Properti Objek | Mengeset mode interaksi ke rotasi tanpa harus menyentuh objek langsung. |
| **`posisiGambar(gbr, x, y)`** | Perintah | Mengatur posisi lokasi gambar pada koordinat `x` dan `y` di kanvas. |
| **`pusatGambar(gbr, x, y)`** | Perintah | Mengatur titik pusat/pivot rotasi gambar pada posisi (x, y). |
| **`function update()`** | *Event Handler* | Fungsi yang secara otomatis dipanggil berulang kali saat layar di-update. |
| **`bl()`** | Perintah | Membersihkan seluruh area kanvas (`bersihkanLayar`). |
| **`stempel(gbr)`** | Perintah | Menempelkan/menggambar objek gambar ke layar. |
| **`tulis(teks, x, y)`** | Perintah | Menuliskan teks informasi ke kanvas pada posisi koordinat tertentu. |

---

#### **5. Tantangan Eksplorasi Mandiri (*Hands-On Challenge*)**
Untuk memperdalam pemahaman logika program, cobalah beberapa variasi berikut:
1. **Ubah Tipe Interaksi:** Ganti `roket.tipeDrag = 4;` menjadi `roket.tipeDrag = 1;` (mode geser/translate) atau `roket.tipeDrag = 2;` (rotasi dengan menyentuh objek langsung).
2. **Geser Titik Pusat Rotasi:** Ubah `pusatGambar(roket, 16, 16)` menjadi `pusatGambar(roket, 0, 0)` dan perhatikan bagaimana perubahan titik pivot mengubah gaya putaran roket.
3. **Tambahkan Interaksi Warna/Teks:** Coba tambahkan perintah perataan atau ukuran teks sebelum perintah `tulis()` dipanggil.

---

#### **6. Kesimpulan & Langkah Selanjutnya**
Melalui 9 baris kode di atas, Anda telah berhasil membangun aplikasi interaktif sederhana berbasis **pemrograman berbasis event (*event-driven programming*)** menggunakan Basik. 

🚀 Jika Anda ingin mengembangkan simulasi ini menjadi gim utuh, kita bisa menambahkan kontrol keyboard agar roket meluncur ke depan sesuai arah rotasinya.