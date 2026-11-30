[Beranda]({{< ref "/" >}})

# Tutorial Basik: Membuat Aplikasi Kanvas Menggambar Interaktif 🎨

Tutorial ini menjelaskan cara membuat aplikasi menggambar sederhana menggunakan **BASIK**. Aplikasi ini memungkinkan pengguna melukis di layar cukup dengan mengklik dan menyeret (*drag*) mouse.

---

### 🚀 Apa yang Akan Kita Buat? (*Quick Win*)
Hanya dengan beberapa baris kode, kita akan membuat aplikasi kanvas digital tempat pengguna bisa menggerakkan kursor sambil menahan tombol mouse untuk menempelkan jejak gambar kuas secara terus-menerus.

Berikut kode lengkapnya:

```javascript
mulai();

let brush = muatGambar("brush");
pusatGambar(brush, 8, 8);

tulis("Drag pelan-pelan untuk menggambar", 10, 20);

function update() {
	if (mouseDitahan()) {
		stempel(brush, mouseX(), mouseY());
	}
}
```

---

### 🔍 Bedah Kode Langkah demi Langkah

Mari kita bedah alur logika kode ini menjadi 3 bagian utama:

#### 1. Persiapan Kanvas dan Kuas (Inisialisasi)
```javascript
mulai();
let brush = muatGambar("brush");
pusatGambar(brush, 8, 8);
```
* **`mulai()`**: Perintah wajib untuk menginisialisasi aplikasi Basik dan secara otomatis menyiapkan kanvas layar. Analogi sederhananya: ini seperti menggelar kertas kanvas bersih sebelum mulai melukis.
* **`let brush = muatGambar("brush")`**: Memuat berkas gambar bernamakan `"brush"` dari folder aset dan menyimpannya ke dalam variabel `brush`. Dengan memuat gambar sebagai objek, kita memperoleh kontrol lebih atas propertinya (seperti ukuran, rotasi, atau titik pusat).
* **`pusatGambar(brush, 8, 8)`**: Mengatur titik pusat (*anchor/pivot point*) objek gambar `brush` ke koordinat (8, 8). Jika gambar kuas berukuran 16x16 piksel, menentukan titik pusat di (8, 8) memastikan bahwa titik tengah gambar berada tepat di posisi kursor mouse.

---

#### 2. Menampilkan Petunjuk Teks
```javascript
tulis("Drag pelan-pelan untuk menggambar", 10, 20);
```
* **`tulis("...", 10, 20)`**: Menampilkan pesan teks instruksi di layar pada posisi koordinat X = 10 dan Y = 20. Ini memberikan panduan langsung kepada pengguna tentang cara berinteraksi dengan aplikasi.

---

#### 3. Logika Menggambar Interaktif (*Loop Utama*)
```javascript
function update() {
	if (mouseDitahan()) {
		stempel(brush, mouseX(), mouseY());
	}
}
```
* **`function update()`**: Fungsi bawaan Basik yang dipanggil secara otomatis secara terus-menerus setiap kali layar aplikasi diperbarui (*game loop*).
* **`if (mouseDitahan())`**: Fungsi input untuk mengecek apakah tombol mouse sedang ditahan oleh pengguna. Kondisi ini bernilai `true` saat mouse ditekan.
* **`stempel(brush, mouseX(), mouseY())`**: Ketika tombol mouse sedang ditahan, perintah ini menempelkan cetakan objek `brush` ke layar tepat di koordinat X (`mouseX()`) dan koordinat Y (`mouseY()`) dari posisi mouse saat itu.
* **Analogi**: Logika ini bekerja mirip seperti stempel tinta fisik yang ditekan berulang kali dengan sangat cepat mengikuti arah gerakan tanganmu.

---

### 💡 Tantangan Eksplorasi (*Hands-on Challenge*)
Cobalah beberapa ide eksperimen berikut untuk melatih pemahamanmu:
1. **Ganti Teks Instruksi**: Ubah isi kalimat di dalam perintah `tulis()` dengan petunjuk buatanmu sendiri.
2. **Fitur Hapus Kanvas**: Tambahkan pemanggilan fungsi `bersihkanLayar()` atau `bl()` ketika event tombol keyboard tertentu ditekan agar kanvas bisa dikosongkan kembali.

---

### 🛠️ Tips *Debugging* & Mengatasi Error
Jika kode tidak berjalan sesuai harapan, ingatlah bahwa pesan kesalahan (*error*) bukanlah tanda kegagalan, melainkan petunjuk untuk mendiagnosis masalah:
* **Gambar Tidak Muncul?** Pastikan berkas gambar dengan nama `"brush"` atau `"brush.png"` sudah tersedia di dalam folder aset aplikasi.
* **Perhatikan Huruf Besar/Kecil (*Case-Sensitivity*)**: Pastikan nama fungsi ditulis dengan benar, seperti `mouseDitahan()`, `mouseX()`, dan `mouseY()`.

---