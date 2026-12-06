Panduan wireframe mobile first app
* **Kunci prioritas konten:** Tentukan inti informasi dan 1–2 aksi utama per layar sebelum menggambar.
* **Siapkan grid bertingkat:** Gunakan 4 kolom di mobile, 8 kolom di tablet, dan 12 kolom dengan batas lebar maksimum (*max-width*) di desktop.
* **Mulai dari layar sempit (`360px`–`390px`):** Susun tata letak satu kolom vertikal agar elemen tidak esensial tersaring sejak awal.
* **Rancang untuk *thumb zone*:** Taruh navigasi utama dan tombol aksi penting di area bawah yang mudah dijangkau ibu jari.
* **Adaptasi komponen padat:** Ubah tabel multi-kolom menjadi *card* vertikal dan sembunyikan filter panjang di *bottom sheet*.
* **Jaga ukuran sentuh:** Pastikan elemen interaktif minimal `44px × 44px` dengan jarak antar-item minimal `8px`.
* **Ubah navigasi saat melebar:** Ganti *bottom bar* atau *drawer* menjadi *persistent sidebar* atau *top navbar* di desktop.
* **Manfaatkan ruang lebar secara fungsional:** Pakai *grid multi-kolom*, tabel penuh, *split view* master-detail, dan form dua kolom untuk field pendek.
* **Terapkan aturan *fluidity*:** Tandai blok sebagai `fixed`, `fluid/grow`, atau `wrap`, dan batasi panjang baris teks agar nyaman dibaca di layar besar.
* **Gunakan teks nyata & anotasi:** Tulis label asli serta catatan responsivitas berdampingan antara versi mobile dan desktop.