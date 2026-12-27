# Built-in Drag Gambar di BASIK

**BASIK** menyediakan fasilitas penanganan *drag* bawaan (*built-in*) langsung pada objek `Gambar`, sehingga Anda tidak perlu menulis fungsi matematika penjejakan kursor yang rumit secara manual. Cukup dengan mengatur nilai properti `tipeDrag` pada objek `Gambar`, gambar dapat digeser posisinya atau diputar sudutnya secara otomatis saat berinteraksi dengan kursor mouse atau layar sentuh.

---

### Mengapa Fitur Built-in Drag di BASIK Sangat Membantu?

Saat membuat gim atau aplikasi interaktif 2D, interaksi menyeret (*drag and drop*) atau mengarahkan objek ke kursor merupakan fitur yang sangat sering digunakan. Jika dibangun secara manual dari awal, pengembang harus mencatat koordinat kursor saat klik dimulai, menghitung selisih pergerakan mouse setiap *frame*, dan memperbarui koordinat objek secara manual. 

BASIK menyederhanakan seluruh alur kerja tersebut. Dengan memanfaatkan objek `Gambar` yang dimuat via `muatGambar()`, perilaku *drag* dapat langsung diaktifkan cukup dengan menentukan mode interaksi yang diinginkan.

---

### Properti Utama Objek `Gambar` Terkait Fitur Drag

Setiap objek `Gambar` di BASIK memiliki beberapa properti bawaan yang khusus menangani dan memantau status *drag*:

* **tipeDrag**: Properti angka (`number`) untuk memilih mode *drag* bawaan yang ingin digunakan (nilai 1 hingga 4).
* **diDrag**: Properti *boolean* yang bernilai `true` ketika gambar sedang dalam proses diseret/di-drag oleh pengguna.
* **diTekan**: Properti *boolean* yang bernilai `true` ketika gambar sedang diklik atau disentuh.
* **dragAwalX**: Menyimpan posisi koordinat X awal objek pada saat aksi *drag* mulai dilakukan.
* **dragAwalY**: Menyimpan posisi koordinat Y awal objek pada saat aksi *drag* mulai dilakukan.
* **x** dan **y**: Menyimpan koordinat posisi gambar di atas kanvas.
* **rotasi**: Menyimpan derajat sudut putaran gambar (0 hingga 360 derajat).

---

### 4 Pilihan Mode `tipeDrag` yang Tersedia di BASIK

BASIK menyediakan **4 opsi nilai** untuk properti `tipeDrag` pada objek `Gambar`:

#### 1. Mode Geser (`tipeDrag = 1`)
Pada mode ini, gambar akan berpindah lokasi (memperbarui koordinat `x` dan `y`) mengikuti pergerakan mouse hanya ketika pengguna **mengklik dan menekan** gambar tersebut. Mode ini merupakan pilihan standar untuk membuat fitur *drag and drop* elemen antarmuka (UI), *card game*, atau potongan *puzzle*.

#### 2. Mode Rotasi  (`tipeDrag = 2`)
Ketika `tipeDrag` diisi nilai `2`, perilaku interaksi berubah dari pergeseran posisi menjadi rotasi. Saat gambar di drag, posisi koordinat `x` dan `y` gambar tetap diam, namun nilai properti `rotasi` gambar akan berputar mengikuti arah drag mouse. Mode ini cocok untuk membuat kemudi setir, pengatur volume (*knob*), atau roda keberuntungan.

#### 3. Mode Geser Tanpa tanpa menekan gambar (`tipeDrag = 3`)
Mode ini membuat objek gambar selalu berpindah mengikuti perubahan posisi mouse saat mouse di drag. Begitu mouse di tekan dan di geser, gambar akan terikat dan mengekor pergerakan mouse di atas kanvas. Cocok untuk applikasi dimana kita bisa menggeser object tanpa harus memposisikan mouse di atas object.

#### 4. Mode Rotasi tanpa menekan gambar (`tipeDrag = 4`)
Nilai `tipeDrag = 4` membuat gambar selalu berputar mengikuti pergerakan ke mouse saat mouse di drag. Sudut gambar akan terus berputar mengikuti pergerakan mouse. Mode ini sangat cocok untuk meriam pertahanan (*turret*), karakter penembak, atau mata karakter yang mengikuti penunjuk mouse.

---

### Fungsi Event & Helper Pendukung Drag di BASIK

Selain properti pada objek `Gambar`, BASIK menyediakan event handler otomatis dan fungsi penolong untuk memantau aktivitas *drag* di tingkat aplikasi:

* **mouseMulaiDrag()**: Fungsi event otomatis yang dipanggil oleh BASIK ketika pengguna mulai menyeret mouse.
* **mouseSelesaiDrag()**: Fungsi event otomatis yang dipanggil oleh BASIK saat pengguna melepaskan drag mouse.
* **mouseDidrag()**: Mengembalikan nilai `true` jika kursor mouse sedang dalam kondisi di drag.
* **mouseDragX()**: Mengembalikan jarak pergeseran horizontal mouse dihitung dari titik awal drag.
* **mouseDragY()**: Mengembalikan jarak pergeseran vertikal mouse dihitung dari titik awal drag.
* **mouseDragAwalX()**: Mengembalikan koordinat X kursor mouse pada momen drag dimulai.
* **mouseDragAwalY()**: Mengembalikan koordinat Y kursor mouse pada momen drag dimulai.

---

### Contoh Kode Lengkap

Berikut contoh kode JavaScript lengkap menggunakan BASIK yang mendemonstrasikan keempat pilihan `tipeDrag` pada objek gambar:

- [geser] (/demo/drag)
- [geser tanpa menekan gambar] (/demo/geser_remote)
- [rotasi] (/demo/drag_rotasi)
- [rotasi tanpa menekan gambar] (/demo/drag_remote)

### Kesimpulan

Fitur built-in drag pada BASIK menghilangkan kebutuhan menulis kode kalkulasi kursor yang rumit. Melalui properti `tipeDrag` (nilai 1 hingga 4) pada objek `Gambar`, Anda dapat dengan cepat memilih apakah gambar akan menggeser posisi atau memutar rotasi, baik dengan interaksi klik maupun secara otomatis mengekor kursor.

---

### Challenge (Tantangan Praktik)

Dapatkah Anda membuat mekanisme **Papan Puzzle Sederhana** memanfaatkan fitur ini?

Cobalah muat 2 objek `Gambar` (misalnya `kunci` dan `gembok`). Atur `gbrKunci.tipeDrag = 1;`. Lalu di dalam fungsi event `mouseSelesaiDrag()`, gunakan fungsi `gambarTabrakan(gbrKunci, gbrGembok)` untuk memeriksa apakah kunci berhasil ditaruh tepat di atas gembok!

🧩 Jika Anda ingin mencoba tantangan puzzle tersebut, saya bisa bantu buatkan contoh kode lengkap pendeteksi pencocokan posisi puzzle di BASIK.