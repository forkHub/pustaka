Berikut adalah panduan desain antarmuka (*UI design guide*) untuk **web app modern** yang menerjemahkan filosofi layar ASCII dan resolusi terbatas menjadi sistem antarmuka yang cepat, terstruktur, dan fungsional—tanpa mengorbankan kenyamanan browser modern.

Panduan ini dirancang dengan pendekatan **modular dan bertahap** serta memprioritaskan **spesifikasi fungsional berbasis teks dan struktur** dibanding sekadar hiasan visual.

---

## 1. Struktur Zona & Grid Tegas (*Fixed-Zone Layout*)

Di web modern, layar lebar sering menggoda kita menaruh terlalu banyak elemen mengambang atau *card* yang tidak sejajar. Terapkan pembagian zona yang konsisten seperti terminal klasik:

* **Top Bar (Konteks & Navigasi Aktif):** Menampilkan nama modul/halaman, konteks entitas aktif (misalnya periode aktif, unit kerja, atau akun), serta akses cepat pencarian/perintah. Jaga tingginya ringkas.
* **Primary Workspace (Area Kerja Utama):** Fokus pada satu tugas inti per tampilan. Gunakan *grid* atau tabel berjarak teratur agar kolom label, angka, dan status sejajar secara presisi.
* **Bottom Status & Action Bar (Status & Perintah):** Menampilkan status sistem/penyimpanan, ringkasan data aktif, serta daftar aksi utama atau *hotkey* yang tersedia pada konteks saat ini.

### Aturan Penempatan Elemen

* **Satu layar, satu tujuan utama:** Jika formulir atau tabel terlalu panjang dan mencampur beberapa alur berbeda, pecah menjadi *sub-view*, *tab* fungsional, atau langkah bertahap.
* **Batas tegas dibanding bayangan berlapis:** Gunakan *border* tipis (`1px`) atau pemisah ruang yang konsisten daripada *drop shadow* berlapis atau efek *glassmorphism* yang menambah beban visual.

---

## 2. Tipografi Fungsional & Kontras Terukur

Gunakan tipografi untuk membangun hirarki tanpa bergantung pada ukuran huruf yang terlalu ekstrem atau dekorasi berlebihan.

* **Font Monospace untuk Data Presisi:** Pakai *monospace* (misalnya pada kode, ID, tanggal/waktu, nominal angka, atau tabel ringkas) agar karakter sejajar vertikal (`tabular alignment`).
* **Sans-serif Bersih untuk Narasi & Label:** Gunakan *sans-serif* yang jelas untuk label panjang atau catatan teks, namun tetap jaga keterbacaan pada ukuran kecil.
* **Hirarki Lewat Struktur:** Bangun tingkatan informasi melalui:
1. Posisi dan indentasi yang konsisten.
2. *Case* dan bobot huruf (*regular* vs *medium/semibold*).
3. Kontras warna yang jelas (memenuhi standar aksesibilitas) dengan palet terbatas—misalnya satu warna netral dominan, satu warna aksen untuk fokus/aksi utama, dan warna semantik tegas untuk status (*valid*, *warning*, *error*).


* **Highlight Seleksi yang Jelas:** Terapkan *state* aktif/terpilih yang kontras (mirip konsep *inverse video* atau blok sorot tegas) agar pengguna langsung tahu baris atau *field* mana yang sedang aktif.

---

## 3. Interaksi *Keyboard-First* & Alur Cepat

Web app modern sering terlalu bergantung pada klik *mouse* berulang. Rancang alur kerja agar nyaman dioperasikan lewat *keyboard*:

* **Tab Order yang Logis:** Pastikan urutan `Tab` dan `Shift+Tab` mengikuti alur baca dan pengisian data yang alami dari atas ke bawah / kiri ke kanan.
* **Shortcut Konsisten per Konteks:** Sediakan pintasan yang jelas dan tidak bentrok dengan *shortcut* bawaan browser, misalnya:
* `Enter` untuk konfirmasi/submit pada form atau membuka item terpilih.
* `Esc` untuk menutup modal/drawer atau membatalkan input aktif.
* Tombol panah (`↑`/`↓`) untuk berpindah baris pada daftar atau tabel data.


* **Minim Gangguan Modal:** Hindari *pop-up* berlapis yang memutus fokus. Utamakan *inline editing*, panel samping yang ringkas, atau *feedback* langsung di baris/area terkait.

---

## 4. Transparansi Sistem, Validasi & *Progressive Disclosure*

Filosofi TUI menghargai kejujuran sistem dan efisiensi ruang. Terapkan ini pada perilaku aplikasi web:

* **Status Proses yang Eksplisit:** Saat ada proses simpan, sinkronisasi, atau perhitungan, tampilkan indikator yang jelas dan terukur—bukan sekadar *spinner* tanpa konteks.
* **Validasi Langsung & Spesifik:** Tampilkan pesan kesalahan yang konkret di dekat *field* terkait (apa yang salah dan bagaimana memperbaikinya), bukan pesan umum yang samar.
* **Pengungkapan Bertahap (*Progressive Disclosure*):** Tampilkan informasi dan kontrol inti terlebih dahulu; sembunyikan opsi lanjutan atau detail sekunder di balik aksi eksplisit agar antarmuka tidak penuh sesak.
* **Kesiapan untuk *Batch* & Input Berulang:** Untuk pekerjaan entri data atau pengelolaan daftar, dukung pengisian cepat, navigasi antar-baris/kolom yang mulus, dan umpan balik instan tiap kali satu unit data tersimpan.

---

## 5. Spesifikasi Fungsional Berbasis Teks (Pendekatan Bertahap)

Saat merancang atau mengembangkan fitur web app dengan filosofi ini, tulis spesifikasi fungsional terlebih dahulu dalam bentuk teks terstruktur sebelum menyentuh detail visual:

1. **Tujuan & Cakupan Modul:** Apa satu masalah utama yang diselesaikan modul ini?
2. **Struktur Data & Kolom:** Field apa saja yang wajib ada, tipe datanya, format tampilannya, dan aturannya?
3. **Alur Interaksi & Keyboard:** Bagaimana pengguna berpindah antar-field/baris, menyimpan, mengedit, atau membatalkan?
4. **State & Edge Case:** Apa yang tampil saat data kosong, sedang diproses, berhasil disimpan, atau gagal validasi?
5. **Tahap Implementasi (*Incremental Slices*):** Pecah menjadi potongan kecil yang bisa langsung dijalankan dan diuji satu per satu.

---

## Checklist Singkat Sebelum *Ship*

* [ ] Apakah setiap elemen di layar punya fungsi jelas tanpa hiasan yang mengganggu?
* [ ] Apakah angka, kode, dan tabel mudah dipindai secara vertikal?
* [ ] Bisakah alur utama diselesaikan dengan cepat menggunakan *keyboard*?
* [ ] Apakah status sukses, *loading*, dan *error* tampil jelas tanpa membingungkan?
* [ ] Apakah fitur dibangun bertahap dengan batas modul yang rapi?

---

Untuk konteks web app spesifik yang sedang Anda rancang atau kembangkan—apakah panduan ini paling pas diarahkan ke tipe antarmuka tertentu, seperti *dashboard* entri data, aplikasi manajemen operasional, atau *tool* produktivitas?