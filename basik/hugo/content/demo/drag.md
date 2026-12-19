[Beranda]({{< ref "/" >}})

### **Tutorial BASIK: Membuat Roket Interaktif yang Bisa Digeser dengan Mouse**

Tutorial ini membahas cara membuat aplikasi interaktif sederhana menggunakan BASIK, di mana sebuah **objek gambar roket dapat digeser secara bebas (*drag*) menggunakan mouse** di atas kanvas.

Berikut adalah kode lengkap yang digunakan:

```javascript
mulai();
let roket = muatGambar("roket");
posisiGambar(roket, 400, 300);
roket.tipeDrag = 1;

function update() {
	bl();
	stempel(roket);
	tulis("Geser roket dengan mouse", 10, 20);  
}
```

---

### **Penjelasan Kode Langkah demi Langkah**

#### **1. Inisialisasi Aplikasi dan Objek Gambar**
* **`mulai();`**  
  Perintah awal untuk **memulai dan menyiapkan aplikasi BASIK** beserta kanvas layarnya.
* **`let roket = muatGambar("roket");`**  
  Fungsi **`muatGambar()`** memuat berkas gambar roket dari folder aset dan menyimpannya ke dalam variabel objek `Gambar`. Dengan memuatnya sebagai objek `Gambar`, kita mendapatkan akses ke berbagai properti dan fitur interaktif seperti rotasi, transparansi, hingga pengaturan *drag*.
* **`posisiGambar(roket, 400, 300);`**  
  Menentukan **titik koordinat awal** untuk objek `roket` pada layar, yaitu koordinat **X = 400** dan **Y = 300**.

---

#### **2. Mengaktifkan Fitur Interaksi Drag**
* **`roket.tipeDrag = 1;`**  
  Properti **`tipeDrag`** milik objek `Gambar` digunakan untuk menentukan mode interaksi mouse/sentuhan. Mengisinya dengan **nilai `1`** mengaktifkan mode **geser (*drag*)**, sehingga pengguna dapat mengklik/menahan gambar dan memindahkannya ke mana saja.

---

#### **3. Loop Utama Pembaruan Tampilan (`update`)**
Fungsi **`update()`** adalah fungsi khusus BASIK yang akan **dijalankan secara otomatis dan terus-menerus pada setiap pembaruan layar (*frame*)**. 

Di dalam fungsi ini terdapat tiga perintah utama:
1. **`bl();`**  
   Singkatan dari **`bersihkanLayar()`**, berfungsi menghapus isi kanvas pada setiap pembaruan *frame*. Langkah ini wajib dilakukan agar pergerakan roket terlihat mulus dan tidak meninggalkan jejak visual dari posisi *frame* sebelumnya.
2. **`stempel(roket);`**  
   Menggambar atau **menstempel objek `roket`** pada posisi koordinat aktifnya di layar. Ketika roket digeser oleh mouse, koordinat internalnya diperbarui otomatis dan perintah ini menggambarkannya di posisi baru.
3. **`tulis("Geser roket dengan mouse", 10, 20);`**  
   Menampilkan **teks instruksi** di atas kanvas pada koordinat **X = 10** dan **Y = 20**.

---

### **🚀 Tantangan Eksperimen Singkat**
Cobalah beberapa variasi ini untuk melatih pemahamanmu:
1. **Ubah Posisi Awal:** Ganti angka pada `posisiGambar(roket, 400, 300)` menjadi `posisiGambar(roket, 100, 100)` untuk melihat perubahan titik kemunculan awal roket.
2. **Ubah Mode Drag:** Coba ganti `roket.tipeDrag = 1;` menjadi `roket.tipeDrag = 2;` untuk mengubah mode interaksinya menjadi rotasi gambar saat di-drag.
