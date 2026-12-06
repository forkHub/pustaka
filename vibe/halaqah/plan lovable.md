Untuk membuat pola **graf generik (`group` + `relasi` multi-parent & multi-child)** tetap fleksibel untuk **tahun ajaran, semester/caturwulan, kelas, jadwal, guru, wali, dan murid**—tanpa menimbulkan ambiguitas peran atau kesulitan *query*—kita perlu menambahkan beberapa kolom pembeda dan *constraint* kunci.

### Perbaikan ERD (Versi Graf Generik Terstruktur)

#### 1. Entity `group` *(Node / Entitas & Pengelompokan Akademik)*

* **`id`** *(PK)* — Identifier unik node.
* **`tipe`** *(VARCHAR / ENUM)* — Jenis objek, misalnya: `TAHUN_AJARAN`, `PERIODE` *(Semester / Caturwulan)*, `KELAS`, `JADWAL`, `GURU`, `WALI`, `MURID`, `EKSKUL`.
* **`kode`** *(VARCHAR, optional/unique per tipe)* — Kode singkat atau identitas rujukan (misalnya NIS/NIP/kode slot) bila diperlukan.
* **`deskripsi`** *(TEXT / VARCHAR)* — Nama atau keterangan (misalnya `"2026/2027"`, `"Caturwulan 1"`, `"Kelas 1A"`, `"Senin 07:30-09:00"`, `"Budi Santoso"`).
* **`status_aktif`** *(BOOLEAN)* — Menandai apakah node masih aktif dipakai.

#### 2. Entity `relasi` *(Edge / Keterkaitan Multi-Parent & Multi-Child)*

* **`id`** *(PK)* — Identifier unik baris relasi.
* **`parent_id`** *(FK -> `group.id`)* — Node induk/sumber *(sebelumnya hanya ditulis `id` pada rancangan awal, sehingga rawan rancu dengan PK tabel `relasi`)*.
* **`child_id`** *(FK -> `group.id`)* — Node anak/tujuan.
* **`tipe_relasi`** *(VARCHAR / ENUM)* — Makna hubungan antar node, misalnya:
* `MEMILIKI_PERIODE` *(Tahun Ajaran -> Semester/Caturwulan)*
* `MEMILIKI_KELAS` *(Periode -> Kelas)*
* `ANGGOTA_KELAS` *(Kelas -> Murid)*
* `WALI_KELAS` *(Guru -> Kelas)*
* `MENGAJAR_KELAS` *(Guru -> Kelas atau Jadwal)*
* `MENJADI_WALI` *(Wali -> Murid)*
* `TERJADWAL_DI` *(Jadwal -> Kelas / Guru)*


* **`urutan`** *(INT, optional)* — Untuk menjaga urutan tampil (misalnya urutan caturwulan, slot jam pelajaran, atau urutan menu/modul).
* **`aktif`** *(BOOLEAN)* — Untuk menonaktifkan relasi historis tanpa menghapus jejak data.

---

### Relasi & Aturan Integritas yang Diperbaiki

```text
[group] (id PK, tipe, kode, deskripsi, status_aktif)
   |  ^
   |  | (1 : N) sebagai parent_id
   |  | (1 : N) sebagai child_id
   v  |
[relasi] (id PK, parent_id FK, child_id FK, tipe_relasi, urutan, aktif)

```

* **Composite Unique Key:** Pasangan **`(parent_id, child_id, tipe_relasi)`** dibuat unik agar satu hubungan dengan peran yang sama tidak terduplikasi, sementara dua node yang sama tetap bisa memiliki tipe relasi berbeda jika memang masuk akal.
* **Kardinalitas *Multi-Parent & Multi-Child*:**
* Satu `parent_id` dapat muncul di banyak baris `relasi` (satu wali mengampu beberapa murid; satu tahun ajaran memiliki beberapa semester/caturwulan; satu jadwal/kelas mengaitkan beberapa murid).
* Satu `child_id` juga dapat muncul di banyak baris `relasi` (satu murid punya wali ayah & ibu, punya riwayat beberapa kelas/periode, dan ikut ekskul).


* **Index Performa:** Tambahkan indeks pada `(parent_id, tipe_relasi)` dan `(child_id, tipe_relasi)` agar pencarian anak/induk per peran berjalan cepat.

---

### Catatan Praktis untuk MVP Aplikasi Sekolah

Pola graf ini sangat kuat untuk **keluwesan skema** (seperti perpindahan periode caturwulan ke semester atau pengelompokan lintas kategori), namun ada dua hal yang tetap perlu dijaga:

1. **Validasi di Service Layer:** Cegah *cycle* (looping, seperti `A -> B -> A`) dan pastikan kombinasi `(tipe parent, tipe_relasi, tipe child)` sesuai aturan domain (misalnya `MURID` tidak bisa menjadi `parent_id` dari `TAHUN_AJARAN`).
2. **Pertimbangan Hybrid vs. Murni Graf:** Jika di tahap MVP ternyata data *Murid*, *Guru*, atau *Jadwal* membutuhkan banyak atribut spesifik (seperti tanggal lahir, NIP, jam mulai/selesai yang sering di-filter rentang waktu), Anda bisa tetap mempertahankan `group` + `relasi` untuk pengelompokan/hierarki dinamis, atau menautkan node `group` ke tabel atribut detail jika diperlukan.

Untuk membuat pola **graf generik (`group` + `relasi` multi-parent & multi-child)** tetap fleksibel untuk **tahun ajaran, semester/caturwulan, kelas, jadwal, guru, wali, dan murid**—tanpa menimbulkan ambiguitas peran atau kesulitan *query*—kita perlu menambahkan beberapa kolom pembeda dan *constraint* kunci.

### Perbaikan ERD (Versi Graf Generik Terstruktur)

#### 1. Entity `group` *(Node / Entitas & Pengelompokan Akademik)*

* **`id`** *(PK)* — Identifier unik node.
* **`tipe`** *(VARCHAR / ENUM)* — Jenis objek, misalnya: `TAHUN_AJARAN`, `PERIODE` *(Semester / Caturwulan)*, `KELAS`, `JADWAL`, `GURU`, `WALI`, `MURID`, `EKSKUL`.
* **`kode`** *(VARCHAR, optional/unique per tipe)* — Kode singkat atau identitas rujukan (misalnya NIS/NIP/kode slot) bila diperlukan.
* **`deskripsi`** *(TEXT / VARCHAR)* — Nama atau keterangan (misalnya `"2026/2027"`, `"Caturwulan 1"`, `"Kelas 1A"`, `"Senin 07:30-09:00"`, `"Budi Santoso"`).
* **`status_aktif`** *(BOOLEAN)* — Menandai apakah node masih aktif dipakai.

#### 2. Entity `relasi` *(Edge / Keterkaitan Multi-Parent & Multi-Child)*

* **`id`** *(PK)* — Identifier unik baris relasi.
* **`parent_id`** *(FK -> `group.id`)* — Node induk/sumber *(sebelumnya hanya ditulis `id` pada rancangan awal, sehingga rawan rancu dengan PK tabel `relasi`)*.
* **`child_id`** *(FK -> `group.id`)* — Node anak/tujuan.
* **`tipe_relasi`** *(VARCHAR / ENUM)* — Makna hubungan antar node, misalnya:
* `MEMILIKI_PERIODE` *(Tahun Ajaran -> Semester/Caturwulan)*
* `MEMILIKI_KELAS` *(Periode -> Kelas)*
* `ANGGOTA_KELAS` *(Kelas -> Murid)*
* `WALI_KELAS` *(Guru -> Kelas)*
* `MENGAJAR_KELAS` *(Guru -> Kelas atau Jadwal)*
* `MENJADI_WALI` *(Wali -> Murid)*
* `TERJADWAL_DI` *(Jadwal -> Kelas / Guru)*


* **`urutan`** *(INT, optional)* — Untuk menjaga urutan tampil (misalnya urutan caturwulan, slot jam pelajaran, atau urutan menu/modul).
* **`aktif`** *(BOOLEAN)* — Untuk menonaktifkan relasi historis tanpa menghapus jejak data.

---

### Relasi & Aturan Integritas yang Diperbaiki

```text
[group] (id PK, tipe, kode, deskripsi, status_aktif)
   |  ^
   |  | (1 : N) sebagai parent_id
   |  | (1 : N) sebagai child_id
   v  |
[relasi] (id PK, parent_id FK, child_id FK, tipe_relasi, urutan, aktif)

```

* **Composite Unique Key:** Pasangan **`(parent_id, child_id, tipe_relasi)`** dibuat unik agar satu hubungan dengan peran yang sama tidak terduplikasi, sementara dua node yang sama tetap bisa memiliki tipe relasi berbeda jika memang masuk akal.
* **Kardinalitas *Multi-Parent & Multi-Child*:**
* Satu `parent_id` dapat muncul di banyak baris `relasi` (satu wali mengampu beberapa murid; satu tahun ajaran memiliki beberapa semester/caturwulan; satu jadwal/kelas mengaitkan beberapa murid).
* Satu `child_id` juga dapat muncul di banyak baris `relasi` (satu murid punya wali ayah & ibu, punya riwayat beberapa kelas/periode, dan ikut ekskul).


* **Index Performa:** Tambahkan indeks pada `(parent_id, tipe_relasi)` dan `(child_id, tipe_relasi)` agar pencarian anak/induk per peran berjalan cepat.

---

### Catatan Praktis untuk MVP Aplikasi Sekolah

Pola graf ini sangat kuat untuk **keluwesan skema** (seperti perpindahan periode caturwulan ke semester atau pengelompokan lintas kategori), namun ada dua hal yang tetap perlu dijaga:

1. **Validasi di Service Layer:** Cegah *cycle* (looping, seperti `A -> B -> A`) dan pastikan kombinasi `(tipe parent, tipe_relasi, tipe child)` sesuai aturan domain (misalnya `MURID` tidak bisa menjadi `parent_id` dari `TAHUN_AJARAN`).
2. **Pertimbangan Hybrid vs. Murni Graf:** Jika di tahap MVP ternyata data *Murid*, *Guru*, atau *Jadwal* membutuhkan banyak atribut spesifik (seperti tanggal lahir, NIP, jam mulai/selesai yang sering di-filter rentang waktu), Anda bisa tetap mempertahankan `group` + `relasi` untuk pengelompokan/hierarki dinamis, atau menautkan node `group` ke tabel atribut detail jika diperlukan.

Apakah Anda ingin skema ini langsung diarahkan untuk **modul MVP spesifik** (misalnya fokus ke pendataan kelas, murid, wali, dan jadwal terlebih dahulu)?