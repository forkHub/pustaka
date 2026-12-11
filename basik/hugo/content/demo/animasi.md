[Beranda]({{< ref "/" >}}) 

#### **Tutorial Pemrograman Basik: Membuat Efek Animasi Asap**

---

##### **1. Gambaran Hasil Akhir (Bottom Line Up Front)**
Tujuan utama dari potongan kode ini adalah untuk membuat **efek animasi asap** yang bergerak secara berulang (*looping*) secara terus-menerus di atas kanvas. Program ini memuat dua aset animasi spritesheet, mengatur ukuran serta posisi horizontalnya secara berdampingan, lalu memperbarui frame animasi secara otomatis pada setiap siklus pembaruan layar (*screen update*).

---

##### **2. Konsep Dasar (Mental Model)**
Sebelum membedah kode baris demi baris, mari pahami logika di balik animasi digital. Animasi komputer bekerja mirip dengan buku tumpuk gambar (*flipbook*). Agar gambar terlihat bergerak secara halus tanpa meninggalkan jejak noda dari gambar sebelumnya, sistem harus melakukan tiga langkah utama dalam fungsi perulangan:
1. **Membersihkan kanvas** dari gambar frame sebelumnya.
2. **Menaikkan angka indeks frame** animasi.
3. **Menstempel (menggambar ulang)** aset gambar pada posisi yang ditentukan.

---

##### **3. Bedah Kode Baris demi Baris**

Berikut adalah alur kode lengkap yang kamu miliki, dibagi menjadi tiga bagian utama agar mudah dipahami:

```javascript
// --- BAGIAN 1: INISIALISASI & PERSIAPAN ASET ---
mulai();

let asap = muatAnimasi("asap", 100, 300);
ukuranGambar(asap, 200, 600);
asap.x = 0;

let asap2 = muatAnimasi("asap2", 32, 100);
ukuranGambar(asap2, 200, 600);
asap2.x = 400;

// --- BAGIAN 2: MANAJEMEN STATE ANIMASI ---
let frame = 0;

// --- BAGIAN 3: ESEKUSI LOOP ANIMASI OTOMATIS ---
function update() {
	bl();
  
	frame++;
	if (frame >= 8) {
		frame = 0;
	}
	
	asap.frame = frame;
	asap2.frame = frame;
	
	stempel(asap);
	stempel(asap2);
}
```

Berikut penjelasan mendalam mengenai fungsi tiap baris perintahnya:

###### **Bagian 1: Inisialisasi dan Penyiapan Objek Gambar**
* **`mulai();`**  
  Perintah awal yang wajib dipanggil untuk menginisialisasi dan menjalankan aplikasi kanvas pada Basik.
* **`let asap = muatAnimasi("asap", 100, 300);`**  
  Memuat file gambar animasi bernama `"asap"` dari folder aset dan menyimpannya ke dalam variabel `asap` sebagai objek `Gambar`.  
  100, 300 adalah ukuran satu frame dalam spritesheet yang dimuat.
* **`ukuranGambar(asap, 200, 600);`**  
  Mengubah dimensi visual tampilan objek `asap` menjadi panjang 200 piksel dan lebar 600 piksel.
* **`asap.x = 0;`**  
  Mengeset koordinat posisi horizontal (`x`) objek `asap` pada titik 0 (sisi paling kiri kanvas).
* **`let asap2 = muatAnimasi("asap2", 32, 100);`**  
  Memuat aset gambar animasi kedua bernama `"asap2"` ke dalam variabel `asap2`.
* **`ukuranGambar(asap2, 200, 600);`**  
  Menyesuaikan dimensi tampilan objek `asap2` agar sama persis dengan objek pertama, yaitu panjang 200 piksel dan lebar 600 piksel.
* **`asap2.x = 400;`**  
  Menentukan posisi horizontal objek `asap2` pada koordinat X = 400 piksel, sehingga kedua animasi asap berdiri berdampingan secara terpisah.

###### **Bagian 2: Variabel Pengontrol Frame**
* **`let frame = 0;`**  
  Variabel penanda (*state*) untuk mencatat nomor urutan gambar animasi (*frame index*) yang sedang aktif. Nilai awalnya dimulai dari angka 0.

###### **Bagian 3: Fungsi Perulangan Animasi (`update`)**
* **`function update() { ... }`**  
  Di dalam Basik, `update()` adalah fungsi *event handler* khusus yang dipanggil secara otomatis oleh sistem pada setiap pembaruan layar.
* **`bl();`**  
  Merupakan singkatan dari `bersihkanLayar()`. Perintah ini menghapus seluruh isi kanvas sebelum gambar baru di-stempel, sehingga gambar dari frame sebelumnya tidak menumpuk.
* **`frame++;`**  
  Menambahkan nilai variabel `frame` sebanyak 1 poin di setiap siklus pembaruan layar.
* **`if (frame >= 8) { frame = 0; }`**  
  Logika pengondisian untuk membatasi animasi hingga 8 frame (indeks 0 sampai 7). Jika hitungan mencapai angka 8, nilai `frame` direset kembali ke 0 agar animasi berputar terus-menerus (*looping*).
* **`asap.frame = frame;`** dan **`asap2.frame = frame;`**  
  Mengubah properti `.frame` pada objek `asap` dan `asap2` sesuai dengan nilai hitungan variabel `frame` saat itu.
* **`stempel(asap);`** dan **`stempel(asap2);`**  
  Mencetak atau menggambar objek `asap` dan `asap2` ke layar sesuai dengan koordinat posisi `x` dan nomor `frame` yang sudah ditentukan.

---

##### **4. Ringkasan Perintah & Properti Basik**

Berikut adalah ringkasan daftar fungsi dan properti yang digunakan dalam program ini:

| Perintah / Properti | Jenis | Fungsi Utama dalam Kode |
| :--- | :--- | :--- |
| **`mulai()`** | Perintah Utama | Memulai aplikasi dan membuat kanvas Basik. |
| **`muatAnimasi(url, pjg, lbr)`** | Perintah Gambar | Memuat aset gambar animasi/spritesheet. |
| **`ukuranGambar(gbr, pjg, lbr)`** | Perintah Gambar | Mengatur dimensi panjang dan lebar tampilan objek gambar. |
| **`bl()` / `bersihkanLayar()`** | Perintah Tampilan | Membersihkan area kanvas agar gambar tidak menumpuk. |
| **`stempel(gbr)`** | Perintah Gambar | Menstempel/menggambar objek gambar ke layar. |
| **`update()`** | Event Handler | Fungsi otomatis yang dipanggil tiap kali layar diperbarui. |
| **`.x`** | Properti Objek | Mengatur/membaca koordinat posisi horizontal objek. |
| **`.frame`** | Properti Objek | Mengatur/membaca nomor indeks frame animasi yang aktif. |

---

##### **5. Tantangan Eksperimen Mandiri (Hands-On Challenge)**

Coba lakukan beberapa variasi berikut untuk melatih pemahamanmu:

1. **Perbedaan Kecepatan Animasi:**  
   Buat dua variabel frame terpisah (misalnya `frame1` dan `frame2`), lalu atur pembaruan frame `asap2` agar bergerak lebih lambat dibanding `asap`.
2. **Mengikuti Gerakan Mouse:**  
   Gunakan fungsi `mouseX()` dan `mouseY()` agar salah satu asap posisinya selalu mengikuti gerak kursor mouse.
