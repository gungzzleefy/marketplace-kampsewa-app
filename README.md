<div align="center">

<img src="assets/favicons/android-chrome-512x512.png" width="120" alt="KampSewa Logo" />

# 🏕️ KampSewa Mobile

**Aplikasi Marketplace Persewaan Peralatan Camping & Outdoor Lintas Platform Berbasis Flutter**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.2.6-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![GetX](https://img.shields.io/badge/State-GetX_4.6-8A2BE2?style=for-the-badge)](https://pub.dev/packages/get)
[![SQLite](https://img.shields.io/badge/Local_DB-SQLite_(sqflite)-003B57?style=for-the-badge&logo=sqlite&logoColor=white)](https://pub.dev/packages/sqflite)
[![AI KYC](https://img.shields.io/badge/KYC_Verify-Roboflow_AI-6706CE?style=for-the-badge)](https://roboflow.com)
[![License](https://img.shields.io/badge/License-Non--Commercial_%26_Portfolio-2C4E40?style=for-the-badge)](LICENSE)

[Tentang](#-tentang-kampsewa-mobile) •
[Ekosistem](#-ekosistem-kampsewa) •
[Alur & Arsitektur](#-alur-pengguna--arsitektur) •
[Fitur Utama](#-fitur-utama) •
[Database Lokal](#-database-lokal-sqlite) •
[API Endpoint](#-integrasi-rest-api) •
[Instalasi](#-panduan-instalasi) •
[Pengujian](#-pengujian-unit--widget) •
[Lisensi](#-lisensi)

</div>

---

## 📖 Tentang KampSewa Mobile

**KampSewa Mobile** (`project_camp_sewa`, v1.0.0+1) adalah aplikasi mobile marketplace penyewaan perlengkapan camping dan petualangan alam bebas di Indonesia yang dibangun menggunakan **Flutter** dan **GetX**.

Aplikasi ini menghubungkan penyewa dengan mitra toko rental alat outdoor dalam satu alur lengkap: mulai dari eksplorasi katalog berbasis kategori dan pencarian ber-riwayat, keranjang belanja offline berbasis **SQLite**, checkout dengan perhitungan jarak dan ongkos kirim otomatis, **verifikasi identitas KTP berbasis AI (Roboflow)**, live chat langsung dengan toko maupun admin, hingga manajemen toko dan promo diskon bagi pengguna yang terdaftar sebagai mitra.

> [!NOTE]
> Repositori ini berada pada pengembangan generasi kedua (**branch `mk-app-v2`**) dengan pembaruan antarmuka **Cupertino 5-Tab Shell**, tipografi **Geist**, modul **Chat & Feedback Real-Time**, **Profil Toko Publik & Follow**, **Manajemen Diskon Mitra**, **Notifikasi In-App & Info Suspend Produk**, serta **Verifikasi KTP AI**.

---

## 🌐 Ekosistem KampSewa

KampSewa dibangun dalam arsitektur terpisah antar layanan yang saling terhubung:

| Repositori | Peran | Teknologi Utama |
|---|---|---|
| 📱 [`marketplace-kampsewa-app`](https://github.com/dersterngreifer/marketplace-kampsewa-app) | **Aplikasi Mobile Penyewa & Mitra** *(repo ini)* | Flutter, Dart, GetX, Dio, SQLite (`sqflite`) |
| 🌐 [`marketplace-kampsewa-web`](https://github.com/dersterngreifer/marketplace-kampsewa-web) | **Backend REST API, Landing Page, Portal Mitra & Panel Admin** | Laravel 10, Blade, Sanctum, Reverb, Midtrans, Roboflow AI |
| 💬 [`marketplace-kampsewa-wa-gateway`](https://github.com/dersterngreifer/marketplace-kampsewa-wa-gateway) | **Layanan OTP WhatsApp (Lupa Password)** | Node.js HTTP Gateway (`localhost:3000`) |

---

## 🧭 Alur Pengguna & Arsitektur

```mermaid
flowchart LR
    Splash["Splash Screen\n(Cek Token & Onboarding)"] --> Auth{"Sudah Login?"}
    Auth -- Belum --> Onboard["Onboarding (3 Slide)\nLogin / Register / WA OTP"]
    Onboard --> Shell
    Auth -- Ya --> Shell

    subgraph Shell["Main Shell (ScreenDashboard — 5 Tab)"]
        direction TB
        T1["1. Beranda\nIklan, Kategori, Top Produk, Wisata & Berita"]
        T2["2. Produk\nKatalog, Search, Filter & Rekomendasi"]
        T3["3. Chat\nChat Customer - Toko + Unread Badge"]
        T4["4. Riwayat\n6 Tab Status Pesanan + Update Dot"]
        T5["5. Profil\nKYC AI, Alamat, Likes, Toko & Diskon"]
    end

    T2 --> Detail["Detail Produk & Varian\n(Ulasan Foto, Like, Info Suspend)"]
    Detail --> Cart["Keranjang SQLite Lokal\n(keranjang.db per Toko)"]
    Cart --> Checkout["Checkout & Ongkir\n(Geocoding + Biaya Antar)"]
    Checkout --> Pay["Metode & Bukti Bayar\n(Transfer / COD + AI KTP Jaminan)"]
    Pay --> T4
```

### 📱 5 Tab Navigasi Utama (`ScreenDashboard`)

| Tab | Halaman | Fungsi Utama |
|---|---|---|
| 🏠 **Beranda** | `LayoutDashboard` | Banner iklan carousel, chip kategori dinamis (`Tenda`, `Pakaian`, `Tas & Sepatu`, `Peralatan`, dll.), produk unggulan, preview **Rekomendasi Wisata** & **Berita Terkini**, serta bell notifikasi (`ApiNotifikasi`) & ikon keranjang. |
| 🛍️ **Produk** | `LayoutProduct` | Daftar katalog penuh dengan filter kategori, pencarian real-time (`LayoutSearchScreen`), dan kartu produk multi-foto dengan badge diskon serta indikator produk ditangguhkan. |
| 💬 **Chat** | `LayoutChatList` | Daftar percakapan antara penyewa dan pemilik toko (`LayoutChatRoom`) lengkap dengan **badge jumlah pesan belum dibaca**. |
| 📋 **Riwayat** | `RiwayatScreen` | Pantauan transaksi sewa pada **6 tab status**: `Pembayaran`, `Pengambilan`, `Berlangsung`, `Selesai`, `Denda Belum Lunas`, dan `Dibatalkan`, disertai **titik merah pembaruan status** (`RiwayatBadgeController`). |
| 👤 **Profil** | `LayoutProfile` | Pusat akun, banner status **KYC**, **Masukan & Chat Admin**, **Notifikasi**, **Produk Saya**, **Alamat Saya**, **Likes & Ulasan**, serta menu **Kelola Toko** bagi mitra. |

---

## ✨ Fitur Utama

### 🔐 Autentikasi, Keamanan & Verifikasi KYC AI
- **Login & Registrasi** berbasis token **Laravel Sanctum** dengan penyimpanan sesi persisten di `SharedPreferences`.
- **Lupa Password via WhatsApp OTP**: Alur 3 langkah (`LayoutLupaPassword` → `LayoutLupaPasswordOtp` → `LayoutLupaPasswordNewPass`) dengan kode OTP 6 digit yang dikirim melalui layanan WhatsApp Gateway, lengkap dengan fitur kirim ulang OTP.
- **Verifikasi Identitas (KYC) Berbasis AI**: Validasi NIK 16 digit, pengambilan foto KTP via kamera/galeri + pemotongan gambar (`image_cropper`), dan verifikasi otomatis menggunakan endpoint AI **Roboflow** (`POST /api/user/verify-ktp`) sebelum pengajuan KYC disimpan (`POST /api/user/input-kyc/{id_user}`).

### 🏕️ Eksplorasi Katalog, Wisata & Berita
- **Banner Iklan & Promo**: Carousel iklan aktif yang terhubung ke detail produk/promo.
- **Pencarian Cerdas**: Pencarian dengan riwayat pencarian tersimpan di server, rekomendasi produk, dan penghapusan riwayat (`LayoutSearchScreen`).
- **Detail Produk Lengkap**: Galeri multi-foto, pemilihan varian **warna & ukuran** dengan stok dan harga real-time (`BottomSheetProduk`), tombol Like/Wishlist, kartu peringatan jika produk sedang di-suspend admin (`SuspendInfoModel`), serta link langsung ke profil toko atau chat penjual.
- **Ulasan & Galeri Foto**: Membaca ulasan terfilter (`Terbaru`, `Terlama`, `Tertinggi`, `Terendah`) dan mengirim rating serta ulasan **multi-foto** (`LayoutUlasanProduk`, `ReviewPhotosCarousel`).
- **Rekomendasi Wisata & Berita Terkini**: Daftar artikel destinasi wisata alam & berita outdoor lengkap dengan filter, pencarian, pagination, dan tampilan detail (`LayoutListWisata`, `LayoutDetailWisata`, `LayoutListBerita`, `LayoutDetailBerita`).

### 🛒 Keranjang Lokal (SQLite) & Alur Checkout
- **Keranjang Offline (`keranjang.db`)**: Disimpan secara lokal menggunakan `sqflite` (versi skema `4`), dikelompokkan otomatis berdasarkan toko (`id_toko` / `nama_toko`), mendukung checkbox seleksi item sebagian, pembaruan kuantitas, dan kalkulasi subtotal real-time.
- **Checkout & Geocoding**: Pemilihan rentang tanggal sewa, konversi koordinat GPS toko & pengguna menjadi alamat terbaca melalui `geocoding`, opsi **Ambil di Tempat** atau **Antar** dengan kalkulasi biaya antar otomatis per toko (`GET /api/transaksi/biaya-antar`).
- **Pembayaran Transfer & COD**: Pilihan Transfer Bank (dengan daftar rekening bank milik toko) maupun COD (`LayoutMetodePembayaran`), unggah bukti transfer & **foto KTP jaminan sewa** yang juga divalidasi oleh AI KTP verification (`LayoutPembayaran`).
- **Detail Pesanan & Aksi Cepat**: Tampilan rincian transaksi, pembayaran tertunda (`bayar-sekarang`), dan pembatalan pesanan (`LayoutDetailPesanan`).

### 🏪 Toko Publik, Sosial & Manajemen Mitra
- **Profil Toko Publik (`LayoutPublicStoreProfile`)**: Menampilkan banner, logo, rating toko, jumlah transaksi, lokasi, promo diskon toko aktif, serta katalog produk toko dengan pencarian, filter kategori, sorting, dan filter khusus produk promo.
- **Sistem Sosial (Follow & Share)**: Fitur **Ikuti / Berhenti Ikuti**, daftar **Followers & Following** (`LayoutFollowList`), serta bottom sheet **Bagikan Profil Toko** (`BottomSheetShareToko`).
- **Kelola Toko & Diskon Mitra (dalam Aplikasi)**:
  - Pendaftaran toko baru (`LayoutTambahDataToko`) & pengelolaan rekening bank (`LayoutTambahMetodeTransfer`).
  - Pengeditan nama, deskripsi, logo, dan banner toko dengan cropper (`LayoutInformasiToko`).
  - Daftar produk milik mitra (`LayoutUserProducts`) beserta status moderasi/suspend.
  - **Manajemen Diskon & Promo Toko (`LayoutKelolaDiskon`, `LayoutFormDiskon`)**: Buat, edit, aktifkan/nonaktifkan, dan hapus promo (cakupan seluruh toko atau produk terpilih) dengan deteksi konflik produk terkunci.
  - Tautan cepat membuka **Dashboard Web Mitra** langsung ke browser (`url_launcher`).

### 💬 Komunikasi & Notifikasi In-App
- **Chat User ↔ Toko**: Percakapan antar penyewa dan pemilik rental (`ApiChat`, `LayoutChatList`, `LayoutChatRoom`).
- **Masukan & Chat Admin (`FeedbackChatService`)**: Kirim tiket feedback dan chat langsung dengan admin per sesi admin (`LayoutFeedbackList`, `LayoutFeedbackKirim`, `LayoutFeedbackChat`) lengkap dengan unread counter.
- **Pusat Notifikasi (`LayoutNotifikasi`)**: Menampilkan pemberitahuan status pesanan, suspend/pemulihan produk, dan info toko dengan tombol tandai dibaca satuan maupun semua sekaligus.

---

## 🏗️ Struktur Direktori Proyek

Arsitektur kode di bawah `lib/` disusun secara modular berdasarkan tanggung jawab lapisan:

```text
marketplace-kampsewa-app/
├── assets/                          # Gambar, ikon UI, background, wisata, favicon & logo
├── lib/
│   ├── main.dart                    # Entry point aplikasi (GetMaterialApp, orientasi, tema)
│   ├── theme_colors.dart            # Palet warna (#2C4E40 Forest Green) & GoogleFonts.geist
│   ├── constants/
│   │   ├── api_endpoint.dart        # Base URL, domain share & seluruh path endpoint + resolver URL
│   │   ├── constant_api.dart        # Re-export helper URL gambar
│   │   └── database_helper.dart     # Pengelola SQLite lokal (keranjang.db v4)
│   ├── screens/                     # Container layar utama & navigasi tab
│   │   ├── splash_screen.dart       # Splash animasi (@ABBMA TEAM) & auto-login check
│   │   ├── get_started.dart         # Halaman pengantar awal
│   │   ├── screen_dashboard.dart    # Bottom navigation shell 5 tab + badge reaktif
│   │   ├── screen_login.dart        # Container login
│   │   ├── screen_register.dart     # Container registrasi
│   │   └── screen_riwayat.dart      # Shell riwayat pesanan dengan 6 tab status
│   ├── layouts/                     # 43 halaman UI lengkap (Dashboard, Katalog, Chat, Checkout, Toko, KYC, Diskon, dll.)
│   ├── models/                      # 22 model data & deserialisasi JSON (Produk, Varian, Store, Diskon, Chat, Suspend, dll.)
│   ├── services/                    # 23 layanan API (Dio) & GetX state controllers
│   ├── components/                  # Widget UI reusable (bottomsheet, button, buttionanimation, card, dialog, dropdown, input)
│   └── testing/                     # Helper script debug pengambilan data user
└── test/                            # 5 suite unit & widget test Flutter
```

<details>
<summary>📂 Lihat daftar lengkap file di <code>lib/layouts/</code>, <code>lib/models/</code>, dan <code>lib/services/</code></summary>

- **Layouts (`lib/layouts/`)**:
  - *Auth & Onboarding*: `layout_onboarding.dart`, `layout_login.dart`, `layout_register.dart`, `layout_lupa_password.dart`, `layout_lupa_password_otp.dart`, `layout_lupa_password_new_pass.dart`
  - *Beranda, Katalog & Konten*: `layout_dashboard.dart`, `layout_product.dart`, `layout_detail_product.dart`, `layout_ulasan_produk.dart`, `layout_search_screen.dart`, `layout_list_wisata.dart`, `layout_detail_wisata.dart`, `layout_list_berita.dart`, `layout_detail_berita.dart`
  - *Keranjang, Checkout & Riwayat*: `layout_keranjang.dart`, `layout_checkout.dart`, `layout_opsi_pengiriman.dart`, `layout_metode_pembayaran.dart`, `layout_pembayaran.dart`, `layout_riwayat.dart`, `layout_detail_pesanan.dart`
  - *Profil, Alamat, KYC & Sosial*: `layout_profile.dart`, `layout_edit_profile.dart`, `layout_alamat.dart`, `layout_edit_alamat.dart`, `layout_instruksi_kyc.dart`, `layout_input_kyc.dart`, `layout_likes_history.dart`, `layout_notifikasi.dart`, `layout_public_store_profile.dart`, `layout_follow_list.dart`
  - *Mitra Toko & Diskon*: `layout_tambah_data_toko.dart`, `layout_tambah_metode_transfer.dart`, `layout_informasi_toko.dart`, `layout_user_products.dart`, `layout_kelola_diskon.dart`, `layout_form_diskon.dart`
  - *Chat & Feedback*: `layout_chat_list.dart`, `layout_chat_room.dart`, `layout_feedback_list.dart`, `layout_feedback_kirim.dart`, `layout_feedback_chat.dart`
- **Models (`lib/models/`)**:
  `alamat_model.dart`, `alamat_toko_checkout_model.dart`, `api_response.dart`, `article_model.dart`, `bank_model.dart`, `berita_model.dart`, `chat_message_model.dart`, `chat_room_model.dart`, `detail_produk_model.dart`, `feedback_model.dart`, `follow_model.dart`, `iklan_model.dart`, `keranjang_model.dart`, `mitra_diskon_model.dart`, `notifikasi_model.dart`, `produk_model.dart`, `riwayat_model.dart`, `store_model.dart`, `suspend_info_model.dart`, `user.dart`, `variant_model.dart`, `wisata_model.dart`
- **Services & Controllers (`lib/services/`)**:
  `api_client.dart`, `authorization_token.dart`, `api_login.dart`, `api_register.dart`, `api_lupa_password.dart`, `api_data_user.dart`, `api_produk.dart`, `api_iklan.dart`, `api_article.dart`, `api_transaksi.dart`, `api_riwayat.dart`, `api_riwayat_cari.dart`, `api_store.dart`, `api_diskon.dart`, `api_follow.dart`, `api_likes_history.dart`, `api_chat.dart`, `api_notifikasi.dart`, `feedback_chat_service.dart`, `controller_dashboard.dart`, `controller_keranjang.dart`, `controller_riwayat_badge.dart`, `controller_search.dart`

</details>

---

## 🗃️ Database Lokal (SQLite)

Aplikasi menggunakan **SQLite (`sqflite`)** dengan nama file **`keranjang.db`** (versi `4`) untuk menyimpan keranjang belanja secara offline dan mengelompokkan item berdasarkan toko.

**Tabel: `keranjang`**

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | `INTEGER PRIMARY KEY AUTOINCREMENT` | ID baris unik |
| `id_toko` | `INTEGER` | ID pemilik toko |
| `nama_toko` | `TEXT` | Nama toko rental |
| `id_produk` | `INTEGER` | ID produk |
| `foto_produk` | `TEXT` | URL / path foto produk |
| `nama_produk` | `TEXT` | Nama peralatan |
| `variant_warna` | `TEXT` | Pilihan warna varian |
| `variant_ukuran` | `TEXT` | Pilihan ukuran varian |
| `harga` | `INTEGER` | Harga sewa per satuan |
| `qty` | `INTEGER` | Jumlah sewa |
| `selected` | `INTEGER` | Status centang checkout (`0` atau `1`) |

---

## 🔌 Integrasi REST API

Seluruh endpoint dikonfigurasi terpusat pada [`lib/constants/api_endpoint.dart`](lib/constants/api_endpoint.dart) dan berkomunikasi dengan backend **Laravel Sanctum** (`marketplace-kampsewa-web`).

<details>
<summary>📡 Lihat daftar lengkap endpoint API yang digunakan aplikasi</summary>

| Modul | Method & Endpoint | Kegunaan |
|---|---|---|
| **Auth** | `POST /api/login` | Autentikasi pengguna & ambil Bearer token |
| **Auth** | `POST /api/register` | Registrasi akun baru |
| **Auth** | `POST /api/logout` | Keluar & hapus sesi token |
| **Lupa Password** | `POST /api/lupa-password` | Kirim OTP via WhatsApp ke nomor telepon terdaftar |
| **Lupa Password** | `POST /api/lupa-password/verifikasi-otp/{nomor_telephone}` | Verifikasi kode OTP 6 digit |
| **Lupa Password** | `POST /api/lupa-password/kirim-ulang-otp/{nomor_telephone}` | Kirim ulang kode OTP |
| **Lupa Password** | `POST /api/lupa-password/reset-password/{nomor_telephone}` | Simpan password baru |
| **User & KYC** | `GET /api/user/{id_user}` | Ambil profil pengguna & statistik |
| **User & KYC** | `POST /api/user/update-profile/{id_user}` | Update biodata & foto profil (multipart) |
| **User & KYC** | `POST /api/user/verify-ktp` | Validasi foto KTP menggunakan AI Roboflow |
| **User & KYC** | `POST /api/user/input-kyc/{id_user}` | Simpan NIK (16 digit) & foto KTP terverifikasi |
| **User & KYC** | `POST /api/user/input-store/{id_user}` | Pendaftaran / pembaruan profil toko (banner & logo) |
| **User & KYC** | `GET /api/statistik-pesanan/{id_user}` | Statistik ringkasan pesanan pengguna |
| **Alamat & Bank** | `GET /api/user/list-alamat/{id_user}` | Daftar alamat pengguna |
| **Alamat & Bank** | `POST /api/user/tambah-alamat` | Tambah alamat baru |
| **Alamat & Bank** | `PUT /api/user/update-alamat/{id_alamat}` | Perbarui alamat |
| **Alamat & Bank** | `DELETE /api/user/delete-alamat/{id_alamat}` | Hapus alamat |
| **Alamat & Bank** | `POST /api/user/tambah-bank` | Tambah metode rekening transfer toko |
| **Alamat & Bank** | `POST /api/user/update-bank/{id_bank}` | Perbarui rekening bank |
| **Alamat & Bank** | `GET /api/user/delete-bank/{id_bank}` | Hapus rekening bank |
| **Produk** | `GET /api/produk/` | Daftar produk dengan filter kategori & pencarian |
| **Produk** | `GET /api/produk/list-kategori` | Daftar kategori dinamis dari backend |
| **Produk** | `GET /api/produk/rekomendasi-pencarian` | Produk rekomendasi beranda & pencarian |
| **Produk** | `GET /api/produk/detail-produk/{id}` | Detail lengkap produk, info suspend & toko |
| **Produk** | `GET /api/produk/detail-keranjang-produk/{id}` | Varian warna, ukuran, stok & harga untuk bottom sheet |
| **Produk** | `GET /api/produk/user-products` | Daftar produk milik mitra yang sedang login |
| **Produk** | `POST /api/produk/{id_produk}/toggle-like` | Like / unlike produk |
| **Produk** | `GET /api/produk/{id_produk}/reviews` | Daftar ulasan & foto ulasan produk |
| **Produk** | `POST /api/produk/{id_produk}/review` | Kirim rating & ulasan multi-foto |
| **Pencarian** | `POST /api/riwayat-pencarian/insert/{id_user}` | Simpan kata kunci pencarian |
| **Pencarian** | `GET /api/riwayat-pencarian/show/{id_user}` | Tampilkan riwayat pencarian |
| **Pencarian** | `DELETE /api/riwayat-pencarian/delete/{id_user}` | Hapus riwayat pencarian |
| **Toko & Sosial** | `GET /api/store/{id_user}` | Profil toko publik |
| **Toko & Sosial** | `GET /api/store/{id_user}/products` | Produk toko publik (filter, search, sort, promo) |
| **Toko & Sosial** | `GET /api/diskon/toko/{id_toko}` | Daftar promo diskon aktif milik toko |
| **Toko & Sosial** | `POST /api/follow/{user_id}` | Follow akun / toko |
| **Toko & Sosial** | `POST /api/unfollow/{user_id}` | Unfollow akun / toko |
| **Toko & Sosial** | `GET /api/user/{user_id}/followers` | Daftar followers |
| **Toko & Sosial** | `GET /api/user/{user_id}/following` | Daftar following |
| **Toko & Sosial** | `GET /api/user/likes` & `GET /api/user/feedbacks` | Riwayat produk disukai & feedback user |
| **Mitra Diskon** | `GET / POST /api/mitra/diskon` | Daftar & buat program diskon toko |
| **Mitra Diskon** | `PUT / DELETE /api/mitra/diskon/{id}` | Ubah & hapus program diskon toko |
| **Mitra Diskon** | `GET /api/mitra/diskon/available-products` | Cek produk layak & status lock diskon |
| **Transaksi** | `POST /api/transaksi/checkout/{id_user}` | Proses checkout pesanan |
| **Transaksi** | `GET /api/transaksi/lokasi-toko` | Ambil koordinat lokasi toko |
| **Transaksi** | `GET /api/transaksi/bank-toko` | Ambil opsi rekening bank toko |
| **Transaksi** | `GET /api/transaksi/biaya-antar` | Hitung estimasi biaya antar toko |
| **Transaksi** | `POST /api/transaksi/pembayaran` | Upload bukti transfer & foto KTP jaminan |
| **Transaksi** | `GET /api/riwayat` | Riwayat pesanan berdasarkan tab status |
| **Transaksi** | `POST /api/riwayat/bayar-sekarang` & `/batalkan/{id}` | Pelunasan atau pembatalan pesanan |
| **Chat & Admin** | `GET /api/chat/rooms` & `POST /api/chat/send` | Daftar ruang chat & kirim pesan antar pengguna |
| **Chat & Admin** | `GET /api/chat/room/{id}/messages` & `/messages/{user_id}` | Ambil isi pesan percakapan |
| **Chat & Admin** | `GET /api/chat/unread-summary` | Jumlah pesan chat belum dibaca |
| **Chat & Admin** | `POST /api/feedback` | Kirim masukan baru ke admin |
| **Chat & Admin** | `GET /api/chat-room` & `.../messages` | Daftar sesi & pesan feedback dengan admin |
| **Notifikasi** | `GET /api/notifikasi` | Ambil notifikasi in-app + badge unread |
| **Notifikasi** | `POST /api/notifikasi/{id}/read` & `/mark-all-read` | Tandai notifikasi telah dibaca |
| **Konten & Iklan** | `GET /api/iklan` | Banner iklan aktif di beranda |
| **Konten & Iklan** | `GET /api/wisata` & `GET /api/wisata/{id}` | Daftar & detail rekomendasi wisata |
| **Konten & Iklan** | `GET /api/berita` & `GET /api/berita/{id}` | Daftar & detail berita terkini |

</details>

---

## 🛠️ Tech Stack & Dependensi

| Kategori | Paket (`pubspec.yaml`) | Fungsi |
|---|---|---|
| **State & Routing** | `get` (`^4.6.6`) | Reactive state management (`Obx`), dependency injection & navigasi |
| **Networking** | `dio` (`^5.4.3+1`), `http` (`^1.2.1`) | Klien HTTP REST API & upload multipart gambar |
| **Local Storage** | `sqflite` (`^2.3.3+1`), `path` (`^1.9.0`), `shared_preferences` (`^2.2.3`) | SQLite keranjang offline & penyimpanan Bearer token/sesi |
| **Media & Gambar** | `image_picker` (`^1.1.2`), `image_cropper` (`^12.2.1`), `permission_handler` (`^13.0.0`) | Ambil & potong foto profil, banner toko, ulasan, dan foto KTP KYC |
| **Lokasi & Peta** | `geolocator` (`^14.0.3`), `geocoding` (`^5.0.0`), `url_launcher` (`^6.2.6`) | Ambil koordinat GPS, konversi koordinat ke alamat & buka Dashboard Web |
| **UI & Animasi** | `google_fonts` (`^8.2.1`), `shimmer` (`^3.0.0`), `lottie` (`^2.4.0`), `carousel_slider` (`^5.0.0`), `smooth_page_indicator` (`^1.1.0`), `animated_splash_screen`, `page_transition`, `action_slider`, `dropdown_button2`, `flutter_spinkit`, `flutter_material_design_icons` | Tipografi Geist, skeleton loading, animasi onboarding/splash & komponen UI |
| **Utilitas** | `intl` (`^0.18.1`), `logger` (`^2.2.0`) | Pemformatan mata uang Rupiah, tanggal Indonesia & debugging |

---

## 🚀 Panduan Instalasi

### Prasyarat Sistem

- **Flutter SDK** (`flutter doctor` bersih tanpa error)
- **Dart SDK** `>=3.2.6 <4.0.0`
- **Java JDK 17** (konfigurasi Gradle di `android/app/build.gradle.kts`)
- **Android Studio / VS Code** dengan ekstensi Flutter & Dart
- Server backend [`marketplace-kampsewa-web`](https://github.com/dersterngreifer/marketplace-kampsewa-web) yang sedang berjalan

### Langkah Menjalankan

1. **Clone repositori dan pindah ke branch pengembangan terbaru:**
   ```bash
   git clone https://github.com/dersterngreifer/marketplace-kampsewa-app.git
   cd marketplace-kampsewa-app
   git checkout mk-app-v2
   ```

2. **Install dependensi Flutter:**
   ```bash
   flutter pub get
   ```

3. **Konfigurasi URL Server API:**

   > [!IMPORTANT]
   > Pastikan perangkat/emulator berada di jaringan yang sama dengan backend Laravel, lalu sesuaikan `baseUrl` di [`lib/constants/api_endpoint.dart`](lib/constants/api_endpoint.dart).

   ```dart
   class ApiEndpoints {
     // Contoh untuk perangkat fisik di LAN lokal atau gunakan 10.0.2.2:8000 untuk Android Emulator
     static const String baseUrl = "http://192.168.1.5:8000";
     static const String webDomain = "abbmamarketplacekampsewa.com";
   }
   ```

4. **Jalankan aplikasi (Debug Mode):**
   ```bash
   flutter run
   ```

### Build Rilis Produksi

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Google Play)
flutter build appbundle --release

# iOS (memerlukan macOS & Xcode)
flutter build ios --release
```

---

## 🧪 Pengujian (Unit & Widget)

Proyek menyediakan unit test dan widget test di folder `test/` untuk memvalidasi parsing SQLite keranjang, badge notifikasi reaktif, hingga model dan UI status suspend produk:

| File Test | Cakupan Pengujian |
|---|---|
| `test/keranjang_model_test.dart` | Parsing `KeranjangModel` dari SQLite & null-safety field |
| `test/notifikasi_badge_test.dart` | Reaktivitas `ApiNotifikasi.unreadCount` & rendering badge dashboard |
| `test/notifikasi_fitur_lengkap_test.dart` | Model, filtering, dan status baca fitur notifikasi lengkap |
| `test/suspend_product_test.dart` | Deserialisasi `SuspendInfoModel` & flag suspend pada `ProdukModel` |
| `test/suspend_ui_test.dart` | Tampilan kartu peringatan & status produk ditangguhkan di UI |

Jalankan seluruh pengujian dengan:
```bash
flutter test
```

---

## 👥 Tim & Kontributor

Dikembangkan oleh **Agung Kurniawan** bersama **@ABBMA TEAM**.

---

## 💡 Rekomendasi Pengaturan GitHub Repository

Untuk memaksimalkan tampilan dan kemudahan pencarian repositori di GitHub:

- **About / Description:**
  > `🏕️ KampSewa Mobile — Aplikasi marketplace penyewaan perlengkapan camping & outdoor berbasis Flutter dengan AI KTP KYC, SQLite cart, live chat & manajemen promo mitra.`
- **Topics:**
  `flutter` · `dart` · `getx` · `sqlite` · `marketplace` · `camping-rental` · `mobile-app` · `laravel-sanctum` · `roboflow-ai` · `android`

---

## 📄 Lisensi

Proyek ini dirilis di bawah **Non-Commercial & Portfolio Attribution License** — silakan baca file [LICENSE](LICENSE) untuk ketentuan lengkap.

- ✅ **Diperbolehkan:** Mempelajari, meng-clone, memodifikasi, dan menampilkan proyek untuk kebutuhan **pembelajaran pribadi** atau **portfolio showcase non-komersial**.
- ❌ **Dilarang:** Menggunakan sebagian atau seluruh kode untuk kepentingan **komersial** (penjualan ulang, proyek klien/freelance berbayar, SaaS, aplikasi termonetisasi, atau publikasi ke Play Store/App Store) tanpa izin tertulis dari pemilik hak cipta.
- 📌 **Wajib Atribusi (Credit):** Setiap penggunaan portfolio, fork, atau demo publik **wajib** mencantumkan kredit kepada **Agung Kurniawan** dan tautan sumber asli:

```text
Based on KampSewa by Agung Kurniawan — Source: https://github.com/dersterngreifer/marketplace-kampsewa-app
```

<p align="center">
  <sub>Dibuat dengan ❤️ oleh <a href="https://github.com/dersterngreifer">Agung Kurniawan</a> &amp; <strong>@ABBMA TEAM</strong> untuk ekosistem petualangan alam Indonesia 🏕️</sub>
</p>
