# Latihan Firebase – Authentication, Cloud Messaging (FCM) & Web Admin API

Aplikasi mobile berbasis **Flutter** yang terintegrasi dengan **Firebase Authentication**, **Firebase Cloud Messaging (FCM)**, serta **Backend API & Web Admin (Notifikasi Kampus)** berbasis **Python (Flask)** dan **MySQL** untuk pengiriman *push notification* secara terpusat maupun melalui Postman.

---

## Fitur Utama
- **Autentikasi Pengguna (Firebase Auth):** Login menggunakan Email & Password dengan fitur *toggle visibility* pada kolom kata sandi dan deteksi sesi otomatis menggunakan `StreamBuilder`.
- **Dashboard Profil Pengguna:** Menampilkan informasi detail akun (UID, Email, status verifikasi email, dan waktu login terakhir) beserta foto profil lokal (`AssetImage`).
- **Manajemen & Sinkronisasi FCM Token:** Menampilkan token unik perangkat secara *real-time* dilengkapi tombol **Salin Token** serta sinkronisasi otomatis ke backend API agar perangkat terdaftar di database.
- **Push Notification (FCM HTTP v1 & Web Admin):** Menerima notifikasi langsung pada perangkat (*head-up notification* saat aplikasi terbuka maupun di *notification tray* saat berjalan di latar belakang) yang dikirim dari **Web Admin Notifikasi Kampus** maupun **Postman**.
- **Web Admin & Riwayat Notifikasi (Flask API):** Dashboard web untuk mengirim notifikasi ke semua pengguna (*broadcast*) atau pengguna tertentu, mengelola daftar perangkat (*Device*), serta memantau status pengiriman (`Push FCM`) dan status baca (`Dibaca`).

---

## Teknologi yang Digunakan
- **Mobile Framework:** Flutter (Dart)
- **Backend & Web Admin:** Python 3.11 (Flask), MySQL (`PyMySQL`), Firebase Admin SDK
- **Firebase Services:**
  - `firebase_core`
  - `firebase_auth`
  - `firebase_messaging`
- **Notifikasi Lokal & HTTP Client:** `flutter_local_notifications`, `http`
- **Tunneling & Pengujian API:** ngrok, Postman (FCM HTTP v1 API)

---

## Photo Demo / Screenshot Aplikasi

### 1. Aplikasi Mobile (Flutter)

| 1. Halaman Login | 2. Dashboard User & FCM Token |
| :---: | :---: |
| <img src="screenshot/login.jpeg" width="260" alt="Halaman Login"/> | <img src="screenshot/dashboard.jpeg" width="260" alt="Dashboard User"/> |
| *Tampilan form login dengan foto profil lokal dan ikon sembunyikan/tampilkan password.* | *Informasi akun Firebase (UID, Email, Last Sign-In) dan tombol salin FCM Token.* |

| 3. Notifikasi Masuk (Postman) | 4. Notification Tray (Background) |
| :---: | :---: |
| <img src="screenshot/notif.jpeg" width="260" alt="Notifikasi Foreground"/> | <img src="screenshot/notif_detail.jpeg" width="260" alt="Notification Tray"/> |
| *Pop-up notifikasi dari Postman muncul langsung di atas layar saat aplikasi aktif.* | *Notifikasi `latihan_firebase` tersimpan di panel notifikasi perangkat.* |

### 2. Integrasi Backend & Web Admin (Notifikasi Kampus)

| 5. Dashboard Web Admin (Riwayat Notifikasi) | 6. Notifikasi Masuk dari Web Admin |
| :---: | :---: |
| <img src="screenshot/web_admin.png" width="420" alt="Web Admin Notifikasi Kampus"/> | <img src="screenshot/notif_web_admin.jpeg" width="240" alt="Notifikasi dari Web Admin"/> |
| *Halaman Riwayat Notifikasi pada Web Admin (`Notifikasi Kampus`) menampilkan status pengiriman `Push FCM` dan jumlah pembaca.* | *Head-up notification bertuliskan **"tes notif — Notifikasi dari Web Admin"** berhasil diterima langsung di perangkat.* |

---

## Cara Menjalankan Proyek

1. **Clone repositori ini:**
   ```bash
   git clone [https://github.com/FeliiCode/Latihan_Firebase.git](https://github.com/FeliiCode/Latihan_Firebase.git)
   cd Latihan_Firebase