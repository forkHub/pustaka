# Panduan pembuatan wireframe UI


### 1. pembagian tugas tiap teknologi agar aplikasi terasa ringan dan responsif seperti aplikasi native:

* **Tailwind CSS:** Mengatur *layouting*. Gaya default (tanpa prefix) ditujukan khusus untuk layar HP (`< 640px`), lalu gunakan prefix `sm:`, `md:`, atau `lg:` untuk menyesuaikan tampilan di tablet dan desktop.
* **Livewire:** Mengatur *state* data dari server, validasi form, paginasi, pencarian, dan perpindahan halaman (`wire:navigate`).
* **Alpine.js:** Mengatur interaksi UI lokal yang butuh respons instan tanpa bolak-balik ke server (buka/tutup *bottom sheet*, *drawer* menu, modal, *toast*, atau *tab* lokal).

---

### 2. Anatomi Wireframe Mobile-First (App-Shell Pattern)

Untuk pengalaman mobile terbaik, gunakan pola **App-Shell** dengan 3 zona utama:

```text
+-----------------------------------+
|  [☰]  Top App Bar (Sticky)   [🔔] |  <-- Tinggi: 56px - 64px (h-14 / h-16)
+-----------------------------------+
|                                   |
|                                   |
|       Main Content Area           |  <-- Scrollable, padding bawah besar (pb-20)
|       (Livewire Component)        |      agar tidak tertutup Bottom Nav
|                                   |
|                                   |
+-----------------------------------+
| [🏠]    [🔍]    [+]    [📋]  [👤] |  <-- Bottom Navigation (Fixed, md:hidden)
+-----------------------------------+

```

#### Adaptasi ke Layar Desktop (`md:` ke atas):

* **Bottom Navigation** disembunyikan (`md:hidden`) dan berubah menjadi **Sidebar Kiri** (`hidden md:flex md:w-64`).
* **Top App Bar** menyesuaikan lebar sisa layar atau hanya menampilkan *breadcrumb* dan profil user.

---

### 3. Struktur Folder & Komponen Blade

Susun view di Laravel agar modular dan mudah dirawat:

```text
resources/views/
├── layouts/
│   └── app.blade.php          # Kerangka utama (App-Shell)
├── components/
│   └── ui/
│       ├── top-bar.blade.php      # Header sticky mobile
│       ├── bottom-nav.blade.php   # Navigasi bawah khusus mobile
│       ├── sidebar.blade.php      # Navigasi samping khusus desktop
│       └── bottom-sheet.blade.php # Modal/drawer dari bawah (Alpine.js)
└── livewire/
    └── dashboard.blade.php    # Konten halaman dinamis

```

---

### 4. Contoh Implementasi Layout Utama (`layouts/app.blade.php`)

Gunakan Alpine.js di level `<body>` untuk mengontrol *state* navigasi global (seperti membuka *drawer* atau *bottom sheet*).

```html
<!DOCTYPE html>
<html lang="id" class="h-full bg-gray-50">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>{{ $title ?? 'Aplikasi Mobile-First' }}</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    @livewireStyles
</head>
<body class="h-full antialiased text-gray-800 select-none md:select-auto" 
      x-data="{ mobileDrawerOpen: false }">

    <div class="min-h-full flex flex-col md:flex-row">
        
        <!-- 1. SIDEBAR DESKTOP (Tampil hanya di layar >= md) -->
        <aside class="hidden md:flex md:w-64 md:flex-col md:fixed md:inset-y-0 bg-white border-r border-gray-200">
            <x-ui.sidebar />
        </aside>

        <!-- 2. MOBILE SLIDE-OVER DRAWER (Kontrol via Alpine.js) -->
        <div x-show="mobileDrawerOpen" class="relative z-50 md:hidden" style="display: none;">
            <!-- Backdrop -->
            <div x-show="mobileDrawerOpen" 
                 x-transition.opacity 
                 @click="mobileDrawerOpen = false"
                 class="fixed inset-0 bg-gray-900/50 backdrop-blur-xs"></div>
            
            <!-- Panel Menu -->
            <div x-show="mobileDrawerOpen"
                 x-transition:enter="transition ease-out duration-200 transform"
                 x-transition:enter-start="-translate-x-full"
                 x-transition:enter-end="translate-x-0"
                 x-transition:leave="transition ease-in duration-150 transform"
                 x-transition:leave-start="translate-x-0"
                 x-transition:leave-end="-translate-x-full"
                 class="fixed inset-y-0 left-0 w-72 bg-white shadow-xl p-4">
                <x-ui.sidebar />
            </div>
        </div>

        <!-- 3. AREA UTAMA (Top Bar + Konten) -->
        <div class="flex-1 flex flex-col md:pl-64">
            
            <!-- Top App Bar (Sticky) -->
            <header class="sticky top-0 z-30 flex items-center justify-between h-14 px-4 bg-white/90 backdrop-blur-md border-b border-gray-200">
                <div class="flex items-center gap-3">
                    <!-- Tombol Hamburger khusus Mobile -->
                    <button @click="mobileDrawerOpen = true" class="p-2 -ml-2 rounded-lg text-gray-600 hover:bg-gray-100 md:hidden">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"/></svg>
                    </button>
                    <h1 class="font-semibold text-base truncate">{{ $header ?? 'Beranda' }}</h1>
                </div>

                <!-- Aksi Kanan (Notifikasi / Profil) -->
                <div class="flex items-center gap-2">
                    <button class="p-2 rounded-full hover:bg-gray-100 relative">
                        <span class="w-2 h-2 bg-red-500 rounded-full absolute top-2 right-2"></span>
                        🔔
                    </button>
                </div>
            </header>

            <!-- Main Content Area -->
            <!-- pb-24 memberi ruang aman di atas Bottom Navigation pada layar mobile -->
            <main class="flex-1 p-4 pb-24 md:p-6 md:pb-8 max-w-5xl w-full mx-auto">
                {{ $slot }}
            </main>

        </div>

        <!-- 4. BOTTOM NAVIGATION (Khusus Mobile < md) -->
        <nav class="fixed bottom-0 inset-x-0 z-30 bg-white border-t border-gray-200 md:hidden pb-safe">
            <x-ui.bottom-nav />
        </nav>

    </div>

    @livewireScripts
</body>
</html>

```

---

### 5. Komponen Kunci Mobile-First

#### A. Bottom Navigation (`components/ui/bottom-nav.blade.php`)

Gunakan `wire:navigate` (fitur Livewire 3+) agar perpindahan antar menu terasa instan tanpa *full page reload*.

```html
<div class="grid grid-cols-4 h-16">
    <a href="{{ route('dashboard') }}" wire:navigate 
       class="flex flex-col items-center justify-center gap-1 text-xs {{ request()->routeIs('dashboard') ? 'text-blue-600 font-medium' : 'text-gray-500' }}">
        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/></svg>
        <span>Beranda</span>
    </a>

    <a href="{{ route('orders') }}" wire:navigate 
       class="flex flex-col items-center justify-center gap-1 text-xs {{ request()->routeIs('orders') ? 'text-blue-600 font-medium' : 'text-gray-500' }}">
        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/></svg>
        <span>Pesanan</span>
    </a>

    <!-- Tambahkan 2 menu lainnya (maksimal 4-5 item agar mudah dijangkau jempol) -->
</div>

```

#### B. Pola Bottom Sheet untuk Aksi/Filter (Alpine + Livewire)

Di layar HP, *modal* di tengah layar sering kali sulit dijangkau jempol. Gunakan **Bottom Sheet** yang muncul dari bawah layar saat di HP, dan berubah menjadi modal tengah standar saat di desktop (`md:`).

```html
<!-- Contoh penggunaan di dalam komponen Livewire -->
<div x-data="{ openFilter: false }">
    <!-- Tombol Trigger -->
    <button @click="openFilter = true" class="px-4 py-2.5 bg-white border rounded-xl text-sm font-medium shadow-xs">
        Filter Data
    </button>

    <!-- Bottom Sheet / Modal -->
    <div x-show="openFilter" class="fixed inset-0 z-50 flex items-end md:items-center justify-center" style="display: none;">
        <!-- Backdrop -->
        <div x-show="openFilter" x-transition.opacity @click="openFilter = false" class="fixed inset-0 bg-black/50"></div>

        <!-- Konten Sheet -->
        <div x-show="openFilter"
             x-transition:enter="transition ease-out duration-200 transform"
             x-transition:enter-start="translate-y-full md:translate-y-0 md:scale-95"
             x-transition:enter-end="translate-y-0 md:scale-100"
             class="relative w-full md:max-w-md bg-white rounded-t-2xl md:rounded-2xl p-5 shadow-xl z-10">
            
            <!-- Handle bar khusus mobile -->
            <div class="w-12 h-1.5 bg-gray-300 rounded-full mx-auto mb-4 md:hidden"></div>
            
            <h3 class="font-semibold text-lg mb-3">Filter Pencarian</h3>
            
            <!-- Input terhubung ke Livewire -->
            <select wire:model="status" class="w-full rounded-xl border-gray-300 py-3">
                <option value="">Semua Status</option>
                <option value="aktif">Aktif</option>
            </select>

            <div class="mt-5 flex gap-2">
                <button @click="openFilter = false" wire:click="applyFilter" 
                        class="w-full py-3 bg-blue-600 text-white font-medium rounded-xl">
                    Terapkan
                </button>
            </div>
        </div>
    </div>
</div>

```

---

### 6. Checklist Praktik Terbaik Mobile-First

1. **Ukuran Target Sentuh (*Touch Target*):** Pastikan tombol, input, dan link memiliki tinggi minimal `44px` (`h-11` atau `py-2.5` / `py-3`) serta jarak antar tombol minimal `8px` (`gap-2`) agar tidak salah pencet.
2. **Hindari *Auto-Zoom* di iOS:** Gunakan ukuran font minimal `16px` (`text-base`) pada elemen `<input>`, `<select>`, dan `<textarea>` di layar mobile (`text-base md:text-sm`). Jika kurang dari 16px, Safari iOS akan otomatis melakukan *zoom-in* saat kolom diketik.
3. **Ubah Tabel Menjadi Card List:** Jangan memaksa tabel dengan banyak kolom di layar HP. Gunakan pola *stacked card* di mobile dan tampilkan tabel standar hanya di desktop:
```html
<!-- Tampilan Card untuk Mobile -->
<div class="space-y-3 md:hidden">
    @foreach($items as $item)
        <div class="bg-white p-4 rounded-xl border border-gray-200 flex justify-between items-center">
            <div>
                <p class="font-medium text-gray-900">{{ $item->name }}</p>
                <p class="text-xs text-gray-500">{{ $item->date }}</p>
            </div>
            <span class="px-2.5 py-1 text-xs rounded-full bg-green-100 text-green-700">{{ $item->status }}</span>
        </div>
    @endforeach
</div>

<!-- Tampilan Tabel untuk Desktop -->
<table class="hidden md:table w-full bg-white rounded-xl overflow-hidden">
    <!-- ... -->
</table>

```


4. **Feedback Instan dengan `wire:loading`:** Karena koneksi seluler bisa tidak stabil, selalu beri indikator visual saat tombol aksi Livewire ditekan:
```html
<button wire:click="save" wire:loading.attr="disabled" class="w-full py-3 bg-blue-600 text-white rounded-xl">
    <span wire:loading.remove wire:target="save">Simpan Data</span>
    <span wire:loading wire:target="save">Menyimpan...</span>
</button>

```


# checklist 



Merancang *wireframe* dan *layout* UI **mobile-first** untuk stack **Laravel + Livewire + Alpine.js** membutuhkan keselarasan antara tata ruang layar kecil dan siklus *request/state* reaktif. Pada *mobile-first*, fondasi tata letak dimulai dari layar sempit (sekitar 360px–430px) dengan aliran vertikal tunggal, lalu diperluas secara bertahap ke tablet dan *desktop* menggunakan *breakpoint* responsif (misalnya di Tailwind CSS).

---

### Checklist Wireframe & Layout Mobile-First

Gunakan *checklist* interaktif di bawah ini saat menyusun *wireframe* sebelum masuk ke *coding* Blade, Livewire, dan Alpine.js:

---

### Pembagian Peran di Wireframe: Mobile vs. Desktop & Alpine vs. Livewire

Saat menggambar *wireframe*, tetapkan batas tanggung jawab sejak awal agar antarmuka terasa cepat di ponsel dan tetap kaya fitur di layar lebar:

| Aspek Wireframe | Tata Letak Mobile (Default) | Adaptasi Desktop (md / lg / xl) |
| --- | --- | --- |
| **Navigasi** | *Top bar* ringkas + *bottom navigation* atau *slide-over menu* | *Left sidebar* tetap atau *top nav* horizontal dengan ruang menu lebih luas |
| **Daftar Data / Tabel** | *Card stack* vertikal dengan 2–4 informasi kunci per item | Tabel multi-kolom atau *split view* (daftar di kiri, detail di kanan) |
| **Filter & Pencarian** | *Search bar* di atas + tombol *Filter* membuka *bottom sheet* atau *drawer* | *Filter panel* di sisi kiri atau *toolbar* horizontal yang langsung terlihat |
| **Aksi / Form** | *Full-width* tombol, *step* ringkas, atau *sticky action bar* di bawah | *Form* 2 kolom bila relevan, modal terpusat, atau tombol sejajar di kanan atas |

#### Kapan Memakai Alpine vs. Livewire di Wireframe

* **Gunakan Alpine.js** untuk respons nol-latensi di sisi klien: *toggle* menu *mobile*, *drawer* filter, *accordion*, *tab* lokal, *toast* sementara, atau *state* UI lokal sebelum dikirim ke *server*.
* **Gunakan Livewire** untuk *state* yang bergantung pada data atau otorisasi *server*: pencarian ke *database*, *pagination*, *filtering* data, validasi/penyimpanan *form*, atau pembaruan *list* real-time.
* **Gunakan keduanya bersama** ketika interaksi diawali secara instan di UI (misalnya membuka *modal* atau *drawer* dengan Alpine) lalu memuat atau menyimpan data melalui Livewire.

---

### Pola Layout Praktis di Laravel Blade

Dalam implementasi *layout* utama (`layouts/app.blade.php`), pertahankan kerangka dasar yang bersih:

1. **Satu *root* elemen per komponen Livewire** agar pembaruan DOM berjalan mulus tanpa *glitch*.
2. **Atribut `wire:key**` pada item *loop* (`@foreach`) terutama saat elemen *card* atau baris berubah urutan atau terfilter.
3. **Indikator *loading* terarah** (`wire:loading` pada tombol atau area daftar tertentu) agar pengguna di koneksi seluler tahu permintaan sedang diproses tanpa mengunci seluruh halaman.

# Kesalahan yang harus dihindari
Kesalahan umum pemula saat merancang wireframe UI *mobile-first* untuk aplikasi Laravel dengan Alpine.js dan Livewire meliputi:

* **Merancang layar desktop dulu lalu mengecilkan:** Layout sering menumpuk tidak rapi, *tap target* terlalu sempit, dan konten penting terdorong ke bawah pada layar ponsel.
* **Mengabaikan *round-trip* request Livewire dalam wireframe:** Tombol atau *filter* kecil yang memicu permintaan server berulang tidak direncanakan alirannya, padahal di jaringan seluler latensi terasa lebih lambat dan memicu *layout shift*.
* **Menaruh logika UI murni di Livewire alih-alih Alpine.js:** Buka-tutup *drawer*, *modal*, *dropdown*, atau *tab* di *wireframe* tidak dibedakan antara *state* lokal instan (Alpine) dan *state* persisten/server (Livewire), sehingga interaksi terasa lambat di layar sentuh.
* **Melewatkan *state* loading, kosong, dan error:** *Wireframe* hanya menampilkan *happy path* penuh data, lupa menggambar *skeleton/spinner*, *empty state*, dan pesan validasi form di layar sempit.
* **Membuat *modal* atau *table* lebar tanpa adaptasi *mobile*:** Tabel multi-kolom atau *pop-up* besar dipaksakan masuk ke lebar 360–390px tanpa *card stack*, *bottom sheet*, atau *horizontal scroll* yang jelas.
* **Menempatkan aksi utama di area sulit dijangkau jempol:** Tombol *submit*, *search*, atau navigasi diletakkan di pojok atas yang jauh dari jangkauan satu tangan alih-alih *bottom bar* atau area jempol yang ergonomis.
* **Terlalu banyak elemen interaktif per layar:** Menumpuk banyak *input*, *badge*, dan tombol aksi dalam satu *card* membuat layar ponsel penuh sesak dan memicu *re-render* DOM yang berat pada komponen Livewire.
* **Tidak memetakan batas morphing DOM Livewire:** Elemen yang dikontrol Alpine.js di dalam komponen Livewire (misalnya *toggle* atau *transition*) tidak dipisahkan atau diberi `wire:key` dengan jelas di alur *wireframe*, sehingga berisiko bentrok saat Livewire memperbarui DOM.
* **Menggambar detail visual terlalu awal (*high-fidelity trap*):** Menghabiskan waktu mengatur warna, bayangan, dan ikon mendetail sebelum alur navigasi, hierarki informasi, dan *breakpoint* *mobile-first* teruji.