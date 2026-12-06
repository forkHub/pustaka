Pendekatan paling praktis untuk mengubah aplikasi **single-tenant** ke **multi-tenant** adalah menggunakan model **Shared Database, Shared Schema** dengan menambahkan kolom `tenant_id` pada tabel milik tenant, lalu menegakkan isolasi data secara konsisten di level aplikasi dan basis data.

Cara ini paling hemat biaya infrastruktur, paling mudah di-deploy untuk satu codebase, dan paling cepat diadopsi tanpa harus mengelola ratusan database atau schema terpisah.

---

### 1. Pilih Strategi Multi-Tenancy yang Paling Masuk Akal

| Strategi | Cara Kerja | Kelebihan | Risiko / Kekurangan |
| --- | --- | --- | --- |
| **Shared DB, Shared Schema** *(Paling Praktis)* | Satu database & satu set tabel; setiap baris data tenant punya `tenant_id`. | Biaya rendah, migrasi skema cukup sekali, mudah untuk solo/tim kecil. | Salah satu query lupa filter `tenant_id` bisa membocorkan data lintas tenant. |
| **Shared DB, Separate Schema** | Satu database, tiap tenant punya namespace/schema tabel sendiri. | Isolasi lebih rapi daripada shared schema dengan biaya moderat. | Migrasi skema harus dijalankan berulang per schema; batas koneksi/schema bisa terasa. |
| **Database per Tenant** | Tiap tenant punya database terpisah. | Isolasi terkuat & mudah restore per tenant. | Biaya operasional & migrasi membengkak saat jumlah tenant bertambah. |

---

### 2. Langkah Praktis Migrasi Bertahap

Gunakan pola **Expand → Migrate → Contract** agar perubahan bisa diuji bertahap tanpa merusak fitur yang sudah jalan.

1. **Buat entitas `tenants` dan relasi user-tenant.**
* Siapkan tabel `tenants` (misalnya `id`, `name`, `slug`, `status`).
* Hubungkan user ke tenant melalui `tenant_id` (jika 1 user = 1 tenant) atau tabel pivot `tenant_users` (jika 1 user bisa berpindah antar tenant/organisasi).


2. **Tambahkan `tenant_id` secara bertahap (`Expand`).**
* Tambahkan kolom `tenant_id` ke tabel-tabel domain/bisnis yang datanya terisolasi per organisasi (sementara izinkan `NULL` saat awal migrasi).
* Biarkan tabel referensi global (jika memang dipakai bersama) tanpa `tenant_id` agar tidak duplikasi data yang tidak perlu.
* Buat index komposit seperti `(tenant_id, id)` atau `(tenant_id, created_at)` pada tabel yang sering di-query per tenant.


3. **Backfill data lama (`Migrate`).**
* Buat satu tenant default (misalnya untuk data eksisting atau pelanggan pertama).
* Isi `tenant_id` pada seluruh data lama secara bertahap (batch), periksa foreign key dan keunikan data (misalnya kode/nomor unik yang sebelumnya `UNIQUE` secara global mungkin perlu menjadi `UNIQUE (tenant_id, code)`).
* Setelah semua baris terisi dan terverifikasi, ubah kolom `tenant_id` menjadi `NOT NULL` (`Contract`).


4. **Selesaikan tenant context di setiap request.**
* Tentukan sumber identitas tenant yang jelas: dari token/sesi user aktif, subdomain/path workspace, atau header/API key yang terikat ke tenant.
* Tolak request lebih awal jika konteks tenant tidak valid atau user bukan anggota tenant tersebut.


5. **Audit seluruh query, cache, file, dan background job.**
* Terapkan filter tenant otomatis di query/ORM atau aktifkan **Row-Level Security (RLS)** jika memakai PostgreSQL/Supabase.
* Beri prefix `tenant_id` pada cache key (misalnya `t:{tenant_id}:...`), path penyimpanan file/upload, dan payload queue/job agar tidak saling tertukar.
* Perhatikan juga keunikan ID: jika sebelumnya memakai auto-increment lokal atau ID yang bisa ditebak antar-tenant, pastikan relasi dan endpoint API mengecek kepemilikan `tenant_id`.



---

### 3. Jebakan Umum yang Sering Terlewat

* **Lupa pada query agregasi, export, dan relasi bersarang:** Query `JOIN`, `COUNT`, `SUM`, export CSV/PDF, atau endpoint *by ID* (`GET /items/42`) sering luput dari filter `tenant_id`.
* **Constraint `UNIQUE` yang masih global:** Email atau kode dokumen yang dulunya unik di seluruh sistem bisa bentrok antar-tenant jika tidak disesuaikan aturannya.
* **Lupa menulis test lintas-tenant:** Tambahkan integration/feature test yang secara eksplisit memastikan Tenant A tidak bisa membaca, mengubah, atau menghapus data milik Tenant B.
* **Mengabaikan "noisy neighbor":** Satu tenant dengan data besar atau query berat bisa memperlambat tenant lain; siapkan index yang tepat, pagination, dan rate limit per tenant.