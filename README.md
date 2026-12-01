# Latihan Firebase – Authentication & Cloud Messaging (FCM)

Aplikasi mobile berbasis **Flutter** yang mengintegrasikan **Firebase Authentication** (Login/Logout menggunakan Email & Password) serta **Firebase Cloud Messaging (FCM)** dengan dukungan *Local Notifications* untuk menerima notifikasi *foreground* maupun *background*.

---

## Fitur Utama
- **Autentikasi Pengguna (Firebase Auth):** Login menggunakan Email & Password dengan fitur *toggle visibility* pada kolom kata sandi dan deteksi sesi otomatis menggunakan `StreamBuilder`.
- **Dashboard Profil Pengguna:** Menampilkan informasi detail akun (UID, Email, status verifikasi email, dan waktu login terakhir) beserta foto profil lokal (`AssetImage`).
- **Manajemen FCM Token:** Menampilkan token unik perangkat secara *real-time* dilengkapi tombol **Salin Token** untuk memudahkan pengujian pengiriman pesan via Postman / Firebase Console.
- **Push Notification (FCM HTTP v1):** Menerima notifikasi langsung pada perangkat (*head-up notification* saat aplikasi terbuka maupun di *notification tray* saat aplikasi berjalan di latar belakang).

---

## Teknologi yang Digunakan
- **Framework:** Flutter (Dart)
- **Backend & Layanan Cloud:**
  - `firebase_core`
  - `firebase_auth`
  - `firebase_messaging`
- **Notifikasi Lokal:** `flutter_local_notifications`
- **Pengujian API:** Postman (FCM HTTP v1 API)

---

## Photo Demo / Screenshot Aplikasi

| 1. Halaman Login | 2. Dashboard User & FCM Token |
| :---: | :---: |
| <img src="screenshot/login.jpeg" width="260" alt="Halaman Login"/> | <img src="screenshot/dashboard.jpeg" width="260" alt="Dashboard User"/> |
| *Tampilan form login dengan foto profil lokal dan ikon sembunyikan/tampilkan password.* | *Informasi akun Firebase (UID, Email, Last Sign-In) dan tombol salin FCM Token.* |

| 3. Notifikasi Masuk (Foreground) | 4. Notification Tray (Background) |
| :---: | :---: |
| <img src="screenshot/notif.jpeg" width="260" alt="Notifikasi Foreground"/> | <img src="screenshot/notif_detail.jpeg" width="260" alt="Notification Tray"/> |
| *Pop-up notifikasi dari Postman muncul langsung di atas layar saat aplikasi aktif.* | *Notifikasi `latihan_firebase` tersimpan di panel notifikasi perangkat.* |

---

## Cara Menjalankan Proyek

1. **Clone repositori ini:**
   ```bash
   git clone [https://github.com/FeliiCode/Latihan_Firebase.git](https://github.com/FeliiCode/Latihan_Firebase.git)
   cd Latihan_Firebase