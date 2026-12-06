Menangani proses login pada sistem *multi-tenant* berpusat pada satu masalah utama: **bagaimana mengidentifikasi tenant (organisasi/sekolah/perusahaan) saat atau segera setelah user melakukan autentikasi**, serta memastikan isolasi data tetap terjaga.

Secara arsitektural, ada **3 pola umum** yang paling sering digunakan di industri, tergantung pada kebutuhan UX dan isolasi database Anda:

---

### 1. Subdomain Routing (`tenant-a.aplikasi.com`)

Setiap tenant memiliki alamat URL masing-masing. Saat user membuka halaman login, sistem sudah langsung tahu tenant mana yang sedang diakses dari header `Host`.

* **Alur Login:**
1. User membuka `[sekolah-a.app.com/login](https://sekolah-a.app.com/login)`.
2. Middleware mengekstrak subdomain (`sekolah-a`) dan mencari `tenant_id` di database/cache.
3. User memasukkan email & password. Query autentikasi difilter berdasarkan `tenant_id` tersebut.
4. Token/Session diterbitkan dengan menyertakan `tenant_id` di dalamnya.


* **Kelebihan:** Mendukung SSO (SAML/OIDC) khusus per tenant dengan mudah; email yang sama bisa terdaftar di dua tenant berbeda secara terpisah; isolasi konteks sangat jelas.
* **Kekurangan:** Konfigurasi DNS (Wildcard SSL) dan routing sedikit lebih kompleks saat deployment.

---

### 2. Shared Login + Tenant Switcher (Paling Fleksibel untuk B2B/SaaS)

Semua user login melalui satu pintu yang sama (`[app.com/login](https://app.com/login)`), lalu memilih tenant setelah berhasil masuk (seperti Slack, Notion, atau GitHub).

* **Alur Login:**
1. **Identitas Global:** Tabel `users` bersifat global (satu akun untuk semua tenant), sedangkan keanggotaan dan role disimpan di tabel pivot `tenant_members` (`user_id`, `tenant_id`, `role`).
2. User memasukkan email & password di `[app.com/login](https://app.com/login)`.
3. **Resolusi Tenant:**
* Jika user hanya tergabung di **1 tenant**, sistem langsung menerbitkan token untuk tenant tersebut.
* Jika tergabung di **banyak tenant**, sistem menampilkan halaman *Workspace/Tenant Picker* sebelum menerbitkan token sesi aktif.


4. User bisa berpindah tenant kapan saja tanpa perlu login ulang (cukup me-refresh token dengan `tenant_id` baru).


* **Kelebihan:** UX paling mulus bagi pengguna yang mengelola beberapa organisasi sekaligus; setup infrastruktur/domain sangat sederhana.
* **Kekurangan:** Satu email hanya bisa memiliki satu kredensial password secara global; manajemen *Custom SSO* per tenant memerlukan langkah "Identifier-First" (input email dulu untuk cek apakah domain email tersebut wajib diarahkan ke SSO perusahaan).

---

### 3. Identifier-First Login (Pola Google / Microsoft / AWS)

Halaman login dibagi menjadi **dua tahap** untuk menentukan metode autentikasi yang tepat.

* **Alur Login:**
1. **Tahap 1:** Form hanya meminta *Email* atau *Tenant Code* (misal: Kode Sekolah/ID Perusahaan).
2. Sistem mengecek domain email atau kode tersebut untuk menentukan:
* Apakah tenant ini memakai login standar (password) atau harus di-redirect ke IdP eksternal (Google Workspace / Okta / Azure AD)?
* Database/schema mana yang menyimpan kredensial user ini (jika memakai arsitektur *Database-per-Tenant*).


3. **Tahap 2:** Sistem menampilkan input password atau melakukan redirect SSO.


* **Kelebihan:** Wajib digunakan jika Anda menerapkan arsitektur **Database-per-Tenant** (karena sistem harus tahu koneksi database mana yang harus dibuka sebelum memverifikasi password) atau mendukung **Enterprise SSO**.

---

### Perbandingan Cepat

| Aspek | Subdomain (`a.app.com`) | Shared Login + Switcher | Identifier-First |
| --- | --- | --- | --- |
| **User di Multi-Tenant** | Harus login terpisah per subdomain | Satu akun, bebas pindah tenant | Tergantung implementasi |
| **Arsitektur DB Cocok** | Shared DB / Schema / DB-per-Tenant | Shared DB (Row-Level Security) | DB-per-Tenant / Enterprise SSO |
| **Kompleksitas Setup** | Menengah (Wildcard DNS & SSL) | Rendah | Menengah (State 2-langkah di UI) |

---

### Praktik Keamanan Wajib (Session & Token)

Terlepas dari pola login yang dipilih, pastikan mekanisme otorisasi pasca-login aman:

1. **Sematkan `tenant_id` di JWT / Session:** Jangan pernah mempercayai `tenant_id` yang dikirim dari *request body* atau *query parameter* client. Selalu baca `tenant_id` aktif dari klaim JWT yang sudah ditandatangani (`signed`) atau dari *server-side session*.
2. **Validasi Keanggotaan di Middleware:** Pada setiap *request* API, middleware harus memverifikasi bahwa `user_id` tersebut masih berstatus aktif di `tenant_id` yang tertera pada token (untuk mengantisipasi kasus user yang baru saja di-*revoke* aksesnya oleh admin tenant).
3. **Database Isolation (RLS):** Jika menggunakan PostgreSQL dengan arsitektur *Shared Database*, manfaatkan **Row-Level Security (RLS)** dengan menyetel parameter sesi transaksi (`SET LOCAL app.current_tenant_id = '...'`) di awal setiap *request* agar kebocoran data lintas tenant dicegah langsung di level database.