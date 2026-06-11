# Product Requirements Document (PRD)
## Pados — Direktori Lokal Berbasis Komunitas
### Versi: MVP v1.0 | Status: Draft

---

## 1. Document Control & Stakeholders

### 1.1 Informasi Dokumen

| Atribut | Detail |
|---|---|
| Nama Produk | Pados |
| Tagline | "Cari Apa? Pados." |
| Versi Dokumen | 1.0 — Draft Pertama |
| Tanggal Dibuat | 10 Juni 2025 |
| Fase Pengembangan | MVP (Minimum Viable Product) |
| Cakupan Geografis MVP | 1 Kelurahan / Kecamatan (Pilot Area) |

### 1.2 Tim Inti & Pemilik Dokumen

| Peran | Nama | Kontak | Tanggal Sign-off |
|---|---|---|---|
| Product Manager | _(diisi)_ | _(diisi)_ | _(diisi)_ |
| Engineering Lead | _(diisi)_ | _(diisi)_ | _(diisi)_ |
| QA Lead | _(diisi)_ | _(diisi)_ | _(diisi)_ |
| UX Designer | _(diisi)_ | _(diisi)_ | _(diisi)_ |
| Stakeholder Bisnis | _(diisi)_ | _(diisi)_ | _(diisi)_ |

### 1.3 Riwayat Revisi

| Versi | Tanggal | Penulis | Ringkasan Perubahan |
|---|---|---|---|
| 1.0 | 10 Juni 2025 | PM Pados | Draft pertama — seluruh bab MVP |

---

## 2. Product Objective & Success Metrics

### 2.1 Latar Belakang & Problem Statement

Usaha kecil, pedagang kaki lima, dan layanan informal di tingkat kelurahan sebagian besar tidak terdaftar di platform digital mana pun. Ketika warga ingin menemukan telur gulung, tukang AC keliling, atau warung soto yang buka malam, mereka masih bergantung pada tanya-tanya di grup WhatsApp atau informasi mulut ke mulut. Google Maps—meskipun kuat untuk navigasi—tidak dirancang untuk menjawab pertanyaan yang lebih kritis: *"Apakah tempat itu sekarang benar-benar buka dan tersedia?"*

Ketidakakuratan jam operasional, pedagang yang berpindah lokasi, dan usaha rumahan yang tidak punya kehadiran digital adalah tiga masalah nyata yang belum terpecahkan oleh solusi yang ada.

### 2.2 Product Objective

Pados bertujuan membangun direktori lokal yang *hidup* — diperbarui secara real-time oleh komunitas warga itu sendiri — sehingga siapa pun dapat menemukan usaha atau layanan lokal di sekitarnya dengan informasi yang akurat dan terkini, bukan hanya lokasi di peta, melainkan juga status ketersediaan nyata saat itu.

**Tujuan utama MVP:**
- Memvalidasi apakah komunitas mau berkontribusi menambah dan memperbarui data tempat lokal.
- Memvalidasi apakah pengguna merasa informasi dari Pados lebih relevan dibanding sumber lain untuk kebutuhan lokal sehari-hari.
- Membangun fondasi data tempat lokal yang cukup untuk menarik pengguna aktif pertama.

### 2.3 Key Performance Indicators (KPI) MVP

Tiga KPI utama berikut diukur selama periode MVP (target: 60–90 hari pasca-launch di pilot area).

---

**KPI 1 — Data Coverage: Jumlah Tempat Terdaftar**

- **Definisi:** Total jumlah entri tempat (usaha, jasa, UMKM) yang berhasil terdaftar di area pilot pada akhir periode MVP.
- **Target:** ≥ 200 tempat terdaftar di 1 kelurahan/kecamatan pilot.
- **Mengapa penting:** MVP tidak ada nilainya jika data tempat minim. 200 entri adalah ambang batas minimum agar aplikasi terasa "berisi" dan berguna bagi pengguna pertama.
- **Cara ukur:** Hitung total record aktif (status = aktif / tidak dihapus) di database pada akhir periode.

---

**KPI 2 — Community Engagement: Konfirmasi & Kontribusi Aktif**

- **Definisi:** Persentase tempat terdaftar yang memiliki minimal 1 aksi komunitas (konfirmasi buka/tutup, edit info, atau penambahan tempat baru) dalam 30 hari terakhir periode MVP.
- **Target:** ≥ 40% dari total tempat terdaftar memiliki aktivitas komunitas dalam 30 hari.
- **Mengapa penting:** KPI ini memvalidasi hipotesis inti Pados — bahwa komunitas mau secara aktif menjaga akurasi data, bukan hanya membaca.
- **Cara ukur:** Hitung jumlah tempat dengan minimal 1 event (konfirmasi/edit/tambah) dalam window 30 hari terakhir, dibagi total tempat aktif.

---

**KPI 3 — User Retention: Pengguna Aktif Mingguan (WAU)**

- **Definisi:** Jumlah pengguna unik yang membuka aplikasi dan melakukan minimal 1 aksi (cari, lihat detail, atau konfirmasi) dalam satu minggu.
- **Target:** ≥ 150 WAU pada minggu ke-8 pasca-launch.
- **Mengapa penting:** Retention mingguan adalah sinyal bahwa Pados menjadi kebiasaan, bukan hanya dicoba sekali. Angka 150 WAU adalah ambang batas untuk membuktikan product-market fit awal di satu kelurahan.
- **Cara ukur:** Hitung distinct user_id dengan minimal 1 session event bermakna per minggu kalender.

---

## 3. User Personas

### 3.1 Persona A — Pencari Layanan: "Ibu Ratna"

**Profil Demografis**

| Atribut | Detail |
|---|---|
| Nama | Ibu Ratna Kusumawati |
| Usia | 38 tahun |
| Pekerjaan | Ibu rumah tangga, sesekali berjualan kue online |
| Domisili | Perumahan di dalam kelurahan pilot |
| Perangkat | Smartphone Android mid-range |
| Literasi Digital | Menengah — aktif WhatsApp, sesekali Tokopedia, jarang pakai Maps |

**Kebutuhan & Perilaku**

Ibu Ratna sering kali membutuhkan sesuatu secara mendadak: isi ulang gas 3 kg yang habis menjelang malam, mencari tukang servis kompor di hari libur, atau ingin tahu apakah warung soto langganannya buka atau tutup saat hujan. Cara berpikirnya praktis: dia ingin jawaban cepat tanpa harus mengetik panjang atau membuka banyak aplikasi.

Ketika butuh sesuatu, alur yang biasa dia tempuh adalah: pertama tanya di grup RT/RW di WhatsApp, lalu kalau tidak ada yang jawab baru coba Google. Sering kali hasilnya mengecewakan karena informasi Google tidak relevan atau sudah usang.

**Pain Points Utama**
- Jam buka di Google Maps sering tidak akurat, terutama untuk usaha kecil.
- Harus menunggu balasan di grup WhatsApp yang kadang lama atau tidak ada yang tahu.
- Tidak tahu pedagang keliling mana yang lewat hari ini dan jam berapa.
- Merasa repot mengetik query panjang di mesin pencari untuk mencari sesuatu yang "harusnya mudah dicari di dekat rumah."

**Tujuan Menggunakan Pados**
- Ingin tahu apakah warung/toko tertentu *sekarang* buka atau tutup.
- Ingin menemukan pilihan jasa lokal (servis, angkut sampah, potong rambut keliling) yang belum pernah dia ketahui sebelumnya.
- Ingin mendapatkan nomor kontak atau lokasi tepat tanpa harus bertanya ke orang lain.

**Kutipan Representatif**
> *"Gasnya habis jam 8 malam, buka Maps tapi warung yang muncul udah tutup semua. Pengennya ada yang bisa kasih tahu mana yang masih buka sekarang."*

---

### 3.2 Persona B — Kontributor Komunitas / Pedagang: "Pak Hendra"

**Profil Demografis**

| Atribut | Detail |
|---|---|
| Nama | Hendra Prasetyo |
| Usia | 29 tahun |
| Pekerjaan | Pedagang es kopi susu keliling, juga bantu usaha keluarga (bengkel motor kecil) |
| Domisili | Kelurahan pilot (rumah sekaligus bengkel) |
| Perangkat | Smartphone Android, akses internet cukup baik |
| Literasi Digital | Menengah-tinggi — aktif Instagram, punya akun Gojek, familiar dengan fitur share lokasi WhatsApp |

**Kebutuhan & Perilaku**

Pak Hendra tahu bahwa usahanya sulit ditemukan pelanggan baru karena tidak ada di platform mana pun. Dia tidak punya anggaran untuk iklan, dan daftar di Google Business terasa ribet dan tidak tahu caranya. Pelanggannya sekarang hampir semuanya dari pelanggan tetap atau rekomendasi mulut ke mulut.

Sebagai pedagang keliling, rute hariannya berubah-ubah. Kadang dia posting di Instagram Story untuk kasih tahu posisi, tapi jangkauannya terbatas hanya ke pengikutnya saja.

Dia juga tipe orang yang suka membantu tetangga — kalau ada yang tanya di grup "ada yang jual es kopi?" dia selalu yang pertama kasih info. Motivasi sosialnya kuat.

**Pain Points Utama**
- Sulit menjangkau pelanggan baru di luar lingkaran kenalan.
- Tidak punya cara mudah untuk memberi tahu komunitas bahwa dia sedang buka atau ada di lokasi tertentu hari ini.
- Banyak informasi di grup WhatsApp yang sudah usang tapi masih beredar (nomor lama, lokasi salah).
- Merasa tidak punya "kehadiran digital" yang bisa dia tunjukkan ke pelanggan.

**Tujuan Menggunakan Pados**
- Ingin mendaftarkan diri dan usaha keluarga agar bisa ditemukan oleh lebih banyak orang.
- Ingin bisa update status buka/tutup atau lokasi hari ini dengan cara yang mudah dan cepat (tidak lebih dari 2 tap).
- Ingin berkontribusi pada komunitas dengan menambahkan tempat-tempat lokal yang dia ketahui tapi belum terdaftar.

**Kutipan Representatif**
> *"Kalau ada aplikasi yang bisa kasih tahu orang sekitar bahwa saya lagi jualan di sini, itu sudah sangat membantu. Saya tidak butuh website, cukup orang tahu saya ada."*

---

## 4. Functional Requirements

Tabel berikut mendefinisikan seluruh fitur inti MVP dalam format User Story. Setiap fitur disertai Acceptance Criteria (AC) yang bersifat terukur dan dapat diverifikasi oleh tim QA.

---

### 4.1 Fitur: Pencarian Tempat

| Atribut | Detail |
|---|---|
| ID | FR-01 |
| Prioritas | P0 — Must Have |

**User Story**

Sebagai *Pencari Layanan*, saya ingin bisa mencari tempat atau jasa berdasarkan kata kunci, sehingga saya dapat menemukan apa yang saya butuhkan di sekitar saya dengan cepat.

**Acceptance Criteria**

- AC-01.1: Pengguna dapat mengetik kata kunci (minimal 2 karakter) di kolom pencarian dan sistem menampilkan hasil yang relevan dalam waktu ≤ 2 detik.
- AC-01.2: Hasil pencarian diurutkan berdasarkan kombinasi relevansi kata kunci dan kedekatan jarak dari lokasi pengguna (memerlukan izin lokasi).
- AC-01.3: Jika tidak ditemukan hasil, sistem menampilkan pesan kosong yang ramah beserta tombol "Tambahkan tempat ini" sebagai call-to-action.
- AC-01.4: Pencarian mendukung pencocokan nama tempat, kategori, dan deskripsi singkat.
- AC-01.5: Pengguna dapat memfilter hasil berdasarkan Kategori (Kuliner, Jasa, UMKM) dan Status (Buka Sekarang / Semua).

---

### 4.2 Fitur: Halaman Detail Tempat

| Atribut | Detail |
|---|---|
| ID | FR-02 |
| Prioritas | P0 — Must Have |

**User Story**

Sebagai *Pencari Layanan*, saya ingin melihat informasi lengkap tentang sebuah tempat dalam satu halaman, sehingga saya tidak perlu mencari di tempat lain untuk memutuskan apakah saya akan ke sana.

**Acceptance Criteria**

- AC-02.1: Halaman detail menampilkan: nama tempat, kategori, deskripsi singkat, alamat/patokan lokasi, jam operasional yang dicantumkan, status buka/tutup terkini, nomor kontak (jika ada), dan jumlah konfirmasi komunitas.
- AC-02.2: Terdapat tombol "Buka di Maps" yang meluncurkan aplikasi Google Maps (atau browser) dengan koordinat atau alamat tempat tersebut.
- AC-02.3: Terdapat section "Konfirmasi Komunitas" yang menampilkan catatan terakhir (misalnya: "3 orang konfirmasi buka — 2 jam lalu").
- AC-02.4: Tanggal dan waktu terakhir informasi diperbarui ditampilkan secara eksplisit di halaman detail.
- AC-02.5: Halaman dapat dimuat tanpa error bahkan jika beberapa field opsional (foto, kontak) tidak terisi.

---

### 4.3 Fitur: Status Buka / Tutup

| Atribut | Detail |
|---|---|
| ID | FR-03 |
| Prioritas | P0 — Must Have |

**User Story**

Sebagai *Pencari Layanan*, saya ingin melihat status buka atau tutup yang jelas dan terkini untuk sebuah tempat, sehingga saya tidak perlu datang atau menelepon untuk memastikan.

Sebagai *Pedagang*, saya ingin dapat memperbarui status buka/tutup usaha saya dengan cepat, sehingga pelanggan tahu kapan saya bisa ditemui.

**Acceptance Criteria**

- AC-03.1: Setiap tempat memiliki badge status yang terlihat jelas: "Buka", "Tutup", atau "Tidak Diketahui" (jika belum pernah dikonfirmasi atau sudah lebih dari 12 jam).
- AC-03.2: Pemilik/pengelola tempat dapat mengubah status buka/tutup maksimal dalam 2 tap dari halaman detail (tap tombol → tap konfirmasi).
- AC-03.3: Setiap perubahan status dicatat dengan timestamp dan user_id yang melakukan perubahan (untuk keperluan audit dan anti-abuse).
- AC-03.4: Status yang diperbarui lebih dari 24 jam yang lalu secara otomatis berubah menjadi "Tidak Diketahui" hingga dikonfirmasi kembali oleh siapa pun.
- AC-03.5: Status "Buka" yang dikonfirmasi oleh ≥ 3 pengguna berbeda dalam 4 jam terakhir mendapat badge "Dikonfirmasi Komunitas" untuk meningkatkan kepercayaan.

---

### 4.4 Fitur: Konfirmasi Komunitas

| Atribut | Detail |
|---|---|
| ID | FR-04 |
| Prioritas | P1 — Must Have |

**User Story**

Sebagai *Anggota Komunitas*, saya ingin bisa mengkonfirmasi atau mengoreksi informasi sebuah tempat yang saya ketahui kondisi aktualnya, sehingga pengguna lain mendapat data yang lebih dapat dipercaya.

**Acceptance Criteria**

- AC-04.1: Pada halaman detail, terdapat tombol "Konfirmasi Info Ini" dan "Laporkan Ketidakakuratan" yang dapat diakses tanpa harus scroll ke bawah.
- AC-04.2: Konfirmasi minimal mengharuskan pengguna memilih satu dari opsi: "Masih buka & info akurat", "Sudah tutup sementara", "Sudah tutup permanen", atau "Info lainnya tidak akurat".
- AC-04.3: Satu akun pengguna hanya bisa memberikan 1 konfirmasi per tempat per hari (24 jam rolling window) untuk mencegah manipulasi.
- AC-04.4: Riwayat 5 konfirmasi terakhir (dengan timestamp dan nama pengguna yang disamarkan sebagian) ditampilkan di halaman detail sebagai log transparansi.
- AC-04.5: Jika sebuah tempat menerima ≥ 3 laporan "Sudah tutup permanen" dari pengguna berbeda dalam 7 hari, status tempat berubah menjadi "Perlu Verifikasi" dan tidak muncul di hasil pencarian utama hingga ditinjau.

---

### 4.5 Fitur: Tambah Tempat Baru

| Atribut | Detail |
|---|---|
| ID | FR-05 |
| Prioritas | P1 — Must Have |

**User Story**

Sebagai *Kontributor Komunitas*, saya ingin bisa menambahkan tempat atau usaha yang belum ada di Pados, sehingga komunitas saya dapat menemukan tempat tersebut di masa mendatang.

**Acceptance Criteria**

- AC-05.1: Form penambahan tempat terdiri dari field: Nama Tempat (wajib), Kategori (wajib, dropdown: Kuliner / Jasa / UMKM), Alamat / Patokan Lokasi (wajib, teks bebas), Deskripsi Singkat (opsional, max 200 karakter), Nomor Kontak (opsional), dan Status Awal (wajib: Buka / Tutup / Tidak Tahu).
- AC-05.2: Pengguna dapat menandai lokasi di peta mini (embed Google Maps) untuk mendapatkan koordinat yang akurat, sebagai alternatif pengisian alamat teks.
- AC-05.3: Setelah submit, tempat baru langsung muncul di aplikasi dengan label "Baru Ditambahkan" tanpa menunggu moderasi manual untuk fase MVP (moderasi reaktif, bukan proaktif).
- AC-05.4: Pengguna yang menambahkan tempat secara otomatis menjadi "Kontributor Pertama" tempat tersebut dan namanya (atau username) tertera di halaman detail.
- AC-05.5: Sistem melakukan pengecekan duplikat sederhana berdasarkan kemiripan nama tempat dan jarak koordinat (< 50 meter) sebelum penyimpanan, dan memperingatkan pengguna jika kemungkinan duplikat terdeteksi.

---

### 4.6 Fitur: Integrasi Navigasi (Google Maps)

| Atribut | Detail |
|---|---|
| ID | FR-06 |
| Prioritas | P1 — Must Have |

**User Story**

Sebagai *Pencari Layanan*, saya ingin bisa langsung membuka navigasi menuju tempat yang saya temukan di Pados, sehingga saya tidak perlu menyalin alamat secara manual ke aplikasi lain.

**Acceptance Criteria**

- AC-06.1: Tombol "Rute ke Sini" tersedia di halaman detail setiap tempat.
- AC-06.2: Tombol tersebut membuka Google Maps (jika terpasang) atau Google Maps versi web dengan destinasi yang sudah terisi otomatis berdasarkan koordinat atau alamat yang tersimpan.
- AC-06.3: Jika koordinat tidak tersedia dan hanya ada alamat teks, sistem tetap mengirimkan alamat teks sebagai query pencarian ke Google Maps.
- AC-06.4: Integrasi ini tidak memerlukan pengguna untuk login ulang atau menginstal aplikasi tambahan.

---

### 4.7 Fitur: Registrasi & Login Pengguna (Minimal Auth)

| Atribut | Detail |
|---|---|
| ID | FR-07 |
| Prioritas | P1 — Must Have |

**User Story**

Sebagai *Pengguna Baru*, saya ingin bisa mendaftar dan masuk ke aplikasi dengan cara yang mudah, sehingga saya bisa berkontribusi dan aktivitas saya tercatat.

**Acceptance Criteria**

- AC-07.1: Pengguna dapat mendaftar menggunakan nomor telepon (verifikasi via OTP SMS) atau akun Google (OAuth).
- AC-07.2: Browsing dan pencarian dapat dilakukan tanpa login (mode tamu), namun aksi kontribusi (konfirmasi, tambah tempat, ubah status) memerlukan akun terverifikasi.
- AC-07.3: Satu nomor telepon hanya dapat digunakan untuk membuat 1 akun aktif.
- AC-07.4: Pengguna tidak diwajibkan mengisi profil lengkap untuk mulai berkontribusi — nama tampilan (username) dan nomor telepon terverifikasi sudah cukup untuk MVP.

---

## 5. Non-Functional Requirements

### 5.1 Performance (Performa)

**NFR-P1 — Waktu Muat Halaman Utama & Pencarian**
Halaman utama (beranda) dan halaman hasil pencarian harus dapat dimuat dan menampilkan konten bermakna (first meaningful paint) dalam waktu ≤ 3 detik pada koneksi jaringan 4G rata-rata (≥ 10 Mbps). Pada koneksi 3G (≥ 1 Mbps), waktu muat yang dapat diterima adalah ≤ 6 detik.

**NFR-P2 — Latensi Pencarian**
Sistem pencarian (query ke server hingga hasil tampil di layar) harus merespons dalam ≤ 2 detik untuk query standar (kata kunci 2–5 kata, area 1 kelurahan, jumlah data ≤ 500 tempat).

**NFR-P3 — Ketersediaan Layanan (Availability)**
Target uptime untuk fase MVP adalah 99% per bulan (ekuivalen dengan downtime tidak lebih dari ~7 jam per bulan). Ini dapat dicapai dengan deployment di cloud provider yang mendukung auto-scaling dasar.

**NFR-P4 — Skalabilitas Awal**
Sistem MVP harus mampu menangani hingga 500 pengguna konkuren tanpa degradasi performa yang terasa. Arsitektur harus dirancang agar dapat diskalakan horizontal untuk mendukung ekspansi ke lebih dari satu kelurahan di fase berikutnya tanpa refactor besar.

---

### 5.2 Security (Keamanan)

**NFR-S1 — Otentikasi & Otorisasi**
Semua endpoint API yang mengubah data (POST, PUT, DELETE) harus memerlukan token otentikasi yang valid. Token harus berbasis standar JWT (JSON Web Token) dengan masa berlaku ≤ 24 jam dan mekanisme refresh token.

**NFR-S2 — Perlindungan Data Pengguna**
Nomor telepon pengguna tidak boleh ditampilkan secara publik di mana pun dalam aplikasi. Nomor telepon disimpan dalam format terenkripsi di database dan hanya digunakan untuk keperluan verifikasi OTP dan komunikasi notifikasi resmi.

**NFR-S3 — Anti-Abuse & Rate Limiting**
Semua endpoint kontribusi (konfirmasi, tambah tempat, ubah status) harus menerapkan rate limiting per akun: maksimal 30 aksi kontribusi per jam. Ini mencegah flooding data palsu dari satu akun, baik manual maupun otomatis.

**NFR-S4 — Input Validation**
Semua input dari pengguna (teks bebas, URL, nomor telepon) harus divalidasi dan di-sanitize di sisi server sebelum disimpan ke database untuk mencegah serangan injeksi (SQL injection, XSS).

**NFR-S5 — Moderasi Konten Reaktif**
Meskipun tidak ada moderasi proaktif di MVP, sistem harus menyediakan mekanisme pelaporan konten (tombol "Laporkan") di setiap halaman detail tempat. Laporan yang masuk dicatat dan ditampilkan di dashboard admin internal untuk ditindaklanjuti secara manual oleh tim.

---

### 5.3 Data Availability & Quality (Ketersediaan & Kualitas Data)

**NFR-D1 — Struktur Data Minimum Tempat**
Setiap entri tempat yang valid harus memiliki minimal: nama, kategori, dan salah satu dari (koordinat lokasi ATAU alamat teks). Entri yang tidak memenuhi syarat minimum ini tidak boleh lolos validasi sisi server.

**NFR-D2 — Transparansi Kesegaran Data**
Setiap tampilan status dan informasi tempat harus disertai timestamp "terakhir diperbarui." Aturan otomatis berikut diterapkan pada setiap status:
- Status dikonfirmasi < 4 jam yang lalu: ditampilkan sebagai segar (normal).
- Status dikonfirmasi 4–12 jam yang lalu: ditampilkan dengan indikator "Informasi mungkin sudah berubah."
- Status dikonfirmasi > 24 jam yang lalu: otomatis berubah menjadi "Tidak Diketahui."

**NFR-D3 — Backup Data**
Database harus di-backup otomatis setidaknya 1 kali sehari dengan retensi minimal 7 hari rolling backup. Prosedur restore harus terdokumentasi dan diuji setidaknya sekali sebelum go-live MVP.

**NFR-D4 — Offline Graceful Degradation**
Jika pengguna kehilangan koneksi internet, aplikasi menampilkan pesan error yang informatif (bukan halaman kosong atau crash). Data yang terakhir dimuat dari sesi aktif boleh tetap terlihat dalam kondisi read-only selama sesi browser masih aktif (caching sederhana).

---

## 6. Out of Scope untuk MVP

Bagian ini mendefinisikan secara tegas apa yang TIDAK akan dibangun pada fase MVP. Semua item di bawah diakui sebagai kebutuhan yang valid namun sengaja ditunda demi fokus dan kecepatan pengiriman MVP.

### 6.1 Fitur yang Ditunda ke Fase Berikutnya (Post-MVP)

| Fitur | Alasan Ditunda |
|---|---|
| Sistem Rating & Review bintang | Memerlukan anti-manipulasi yang kompleks; tidak kritis untuk validasi hipotesis utama MVP. |
| Upload foto oleh pengguna | Meningkatkan biaya storage, moderasi konten gambar, dan kompleksitas UX. |
| Notifikasi Push (misalnya: tempat favorit buka) | Memerlukan sistem subscription dan backend notifikasi; belum ada data perilaku untuk personalisasi. |
| Profil Pedagang/Usaha yang dapat diklaim | Alur verifikasi kepemilikan yang aman memerlukan effort signifikan; akan dibangun setelah data tempat cukup. |
| Fitur Chat atau Direct Message antar pengguna | Di luar scope direktori; berisiko menjadi WhatsApp kedua. |
| Peta interaktif dengan pin semua tempat | Kompleksitas rendering peta dengan ratusan pin; Maps Integration via deep-link cukup untuk MVP. |

### 6.2 Kategori yang Ditunda

Untuk MVP, hanya tiga kategori yang didukung: **Kuliner, Jasa, dan UMKM.** Kategori berikut sengaja ditunda:

- Peternakan & hasil ternak (kambing kurban, telur kampung, dll.)
- Properti & kos-kosan
- Layanan kesehatan lokal (dokter praktek, bidan, apotek kecil)
- Transportasi & ojek pangkalan
- Pendidikan informal (les privat, kursus)

Kategori-kategori ini akan dievaluasi untuk dimasukkan pada fase ekspansi berdasarkan data permintaan pengguna MVP.

### 6.3 Ekspansi Geografis

MVP secara ketat dibatasi pada **1 kelurahan atau kecamatan pilot** yang dipilih sebelum launch. Ekspansi ke kelurahan/kecamatan lain, kabupaten/kota lain, atau mode "cari di mana saja" **tidak akan dibangun** hingga validasi MVP selesai dan model operasi (moderasi, onboarding komunitas) terbukti dapat direplikasi.

### 6.4 Long-Term Vision (Visi Jangka Panjang)

Berikut adalah fitur dan inisiatif yang menjadi visi jangka panjang Pados namun sama sekali belum masuk dalam roadmap pengembangan aktif:

- **Monetisasi:** Listing berbayar untuk pedagang, iklan lokal berbasis lokasi, atau biaya langganan premium pedagang.
- **Integrasi Transaksi:** Fitur pesan/beli langsung dari dalam Pados (menjadi marketplace), integrasi dengan QRIS atau payment gateway.
- **Program Loyalitas Kontributor:** Sistem poin, badge, atau reward nyata untuk kontributor paling aktif.
- **API Publik Pados:** Memungkinkan pihak ketiga (aplikasi warga, sistem RT/RW digital) mengakses data direktori Pados.
- **Ekspansi Vertikal:** Modul khusus untuk jenis komunitas tertentu (misalnya: direktori pedagang pasar tradisional, direktori wisata desa).
- **Dasbor Analitik untuk Pedagang:** Tampilan statistik seberapa sering profil mereka dilihat dan dari mana pengguna datang.

---

## Catatan Penutup untuk Tim Engineering

PRD ini adalah dokumen hidup. Setiap asumsi yang tertulis di atas — terutama angka target KPI dan aturan bisnis di Acceptance Criteria — terbuka untuk didiskusikan dan direvisi bersama selama sesi grooming dan sprint planning. Jika ada ketidakjelasan pada suatu AC, tim engineering dan QA didorong untuk langsung mengajukan pertanyaan ke PM sebelum implementasi dimulai, bukan setelah.

Prioritas P0 adalah kandidat sprint pertama. Tidak ada fitur P0 yang boleh diskip atau didefer tanpa persetujuan PM.

---

*Dokumen ini disiapkan untuk keperluan internal tim produk Pados. Versi berikutnya (v1.1) akan mencakup wireframe referensi dan spesifikasi data model setelah ada kesepakatan dari tim.*
