Penyimpanan data tenant dibagi menjadi dua jalur utama yang terpisah: **state navigasi/UI di sisi client (frontend)** dan **konteks eksekusi per request di sisi server (backend/database)**. Keduanya tidak saling menggantikan—frontend menentukan *tenant mana yang sedang dipilih/dilihat*, sementara backend dan database *memvalidasi dan menegakkan isolasi data*.

## 1. Saat navigasi antar halaman (Frontend / Client)

Saat berpindah rute atau halaman, tenant aktif harus tetap konsisten, bisa di-*bookmark* atau di-*refresh*, dan mudah disisipkan ke setiap panggilan API:

* **URL (Path atau Subdomain) — Sumber kebenaran utama navigasi:** Gunakan pola seperti `/t/:tenantSlug/...` atau `tenant-a.domain.com`. Keuntungannya: tenant langsung terbaca saat *reload* halaman, mendukung *deep link*, dan jelas secara visual.
* **App Store / Context (Memory State):** Simpan objek/ID tenant aktif di state aplikasi (misalnya React Context, store, atau module state) untuk kebutuhan rendering UI (nama organisasi, logo, menu, *feature flags*).
* **Storage (`localStorage` / `sessionStorage`) — Hanya sebagai *fallback* atau preferensi terakhir:** Berguna jika pengguna masuk lewat portal terpusat tanpa tenant di URL, lalu memilih tenant terakhir. Hindari menjadikannya satu-satunya sumber kebenaran jika tab/jendela bisa membuka tenant berbeda secara bersamaan.
* **API Client Interceptor:** Setiap kali request API dikirim, interceptor/wrapper secara otomatis mengambil `tenantId` aktif dari route/store dan menyertakannya (misalnya pada header `X-Tenant-ID` atau path API).

## 2. Saat request API (Backend & Database)

Di backend, **jangan pernah mempercayai `tenantId` dari client begitu saja tanpa otorisasi**. Backend harus memverifikasi bahwa pengguna yang terautentikasi memang berhak mengakses tenant tersebut:

* **Request Context / Scoped Service (Per Request):** Middleware mengekstrak identitas tenant (dari header `X-Tenant-ID`, subdomain, path, atau klaim token), memvalidasi keanggotaan/hak akses user ke tenant itu, lalu menyimpannya ke *request-scoped context* (misalnya `AsyncLocalStorage` di Node.js, `context.Context` di Go, request attributes di Java/Spring, atau scoped service). Data ini hidup **hanya selama satu request** dan tidak boleh disimpan di variabel global/singleton lintas request.
* **Lapisan Data / Query Guardrail:** Teruskan konteks tenant ke repository/query builder atau aktifkan filter otomatis / **Row-Level Security (RLS)** di database agar setiap query `SELECT`, `INSERT`, `UPDATE`, dan `DELETE` selalu terikat pada tenant yang aktif.
* **Cache, File Storage, dan Background Job:** Sertakan `tenantId` pada *key* cache (misalnya Redis), *prefix* path/bucket penyimpanan file, dan *payload* job antrean (karena *background worker* tidak memiliki HTTP request aktif).

## Ringkasan alur aman

| Tahap | Di mana tenant disimpan / dilewatkan | Catatan penting |
| --- | --- | --- |
| **Navigasi halaman** | URL (`path` / `subdomain`) + Store/Context UI | Tetap bertahan saat *refresh* dan mendukung *deep link* |
| **Pengiriman API** | Header `X-Tenant-ID` atau URL/token + Auth token | Selalu cek relasi *user ↔ tenant* di server |
| **Eksekusi API** | Request-scoped context / middleware | Terisolasi per request; jangan simpan di state global server |
| **Akses data & async** | Filter query / RLS DB, cache key, job payload | Cegah kebocoran data lintas tenant di query, cache, dan antrean |