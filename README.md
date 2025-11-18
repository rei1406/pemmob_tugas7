# Tugas 7 - Flutter Login & Register App

Aplikasi Flutter sederhana dengan fitur login, register, dan navigasi menggunakan local storage (Hive).

## Identitas
Nama        : Eko Susilo  
NIM         : H1D023077  
Shift Awal  : D  
Shift KRS   : B

## 📱 Fitur

- ✅ Login dan Register
- ✅ Local Storage dengan Hive
- ✅ Protected Routes (Auto-redirect jika belum login)
- ✅ Drawer Menu untuk navigasi
- ✅ Bottom Navigation Bar
- ✅ UI Modern dengan animasi

## 📸 Screenshot

<div align="center">
  <img src="screenshot/screenshot_001.jpeg" width="200" alt="Screenshot 1">
  <img src="screenshot/screenshot_002.jpeg" width="200" alt="Screenshot 2">
  <img src="screenshot/screenshot_003.jpeg" width="200" alt="Screenshot 3">
  <br>
  <img src="screenshot/screenshot_004.jpeg" width="200" alt="Screenshot 4">
  <img src="screenshot/screenshot_005.jpeg" width="200" alt="Screenshot 5">
  <img src="screenshot/screenshot_006.jpeg" width="200" alt="Screenshot 6">
  <br>
  <img src="screenshot/screenshot_007.jpeg" width="200" alt="Screenshot 7">
</div>

## 🎬 Screen Record

<div align="center">
  <img src="record_tugas7.gif" alt="Screen Record Aplikasi" width="400">
</div>

## 🚀 Cara Menjalankan

```bash
# Install dependencies
flutter pub get

# Generate Hive adapter (jika belum)
flutter pub run build_runner build --delete-conflicting-outputs

# Jalankan aplikasi
flutter run
```

## 📂 Struktur Kode

### 1. Navigasi (Routing)

Aplikasi menggunakan **GoRouter** untuk navigasi. File: `lib/routes/app_router.dart`

**Cara Kerja:**
- Aplikasi memiliki 3 route: `/login`, `/register`, dan `/home`
- Ada **redirect logic** yang otomatis:
  - Jika user belum login dan mencoba akses `/home` → redirect ke `/login`
  - Jika user sudah login dan mencoba akses `/login` atau `/register` → redirect ke `/home`
- Ini membuat aplikasi otomatis melindungi halaman yang memerlukan login

**Contoh:**
```dart
redirect: (context, state) {
  final isLoggedIn = HiveService.isLoggedIn();
  if (!isLoggedIn && state.matchedLocation == '/home') {
    return '/login'; // Redirect ke login
  }
  return null; // Lanjutkan ke route yang diminta
}
```

### 2. Local Storage (Hive)

Aplikasi menggunakan **Hive** untuk menyimpan data secara lokal. File: `lib/services/hive_service.dart`

**Cara Kerja:**
- Hive menyimpan data dalam "Box" (seperti database table)
- Aplikasi menggunakan 2 Box:
  1. **`users`** - Menyimpan semua data user yang terdaftar
  2. **`currentUser`** - Menyimpan user yang sedang login

**Inisialisasi:**
```dart
// Di main.dart, sebelum runApp()
await HiveService.init();
```

**Operasi yang Tersedia:**
- `registerUser()` - Menyimpan user baru ke box `users`
- `loginUser()` - Mencari user dan menyimpan ke `currentUser`
- `getCurrentUser()` - Mengambil user yang sedang login
- `logout()` - Menghapus data dari `currentUser`
- `isLoggedIn()` - Cek apakah ada user yang login

### 3. Authentikasi

**Register** (`lib/screens/register_screen.dart`):
1. User mengisi form: username, email, password, konfirmasi password
2. Validasi: email harus valid, password minimal 6 karakter, password harus sama
3. Cek apakah email sudah terdaftar
4. Jika belum, simpan user ke Hive dengan `HiveService.registerUser()`
5. Redirect ke halaman login

**Login** (`lib/screens/login_screen.dart`):
1. User mengisi email dan password
2. Cari user di Hive dengan email dan password yang cocok
3. Jika ditemukan, simpan ke `currentUser` box
4. Redirect ke halaman home

**Logout:**
- Hapus data dari `currentUser` box
- Redirect ke halaman login

### 4. Penyimpanan Data

**Model User** (`lib/models/user_model.dart`):
```dart
- id: String (timestamp)
- username: String
- email: String
- password: String (disimpan plain text - untuk demo saja)
- createdAt: DateTime
```

**Cara Data Disimpan:**

1. **Saat Register:**
   - User dibuat dengan `UserModel`
   - Disimpan ke box `users` menggunakan `usersBox.add(user)`
   - Data tersimpan secara permanen di device

2. **Saat Login:**
   - Cari user di box `users` yang email dan passwordnya cocok
   - Jika ditemukan, simpan data user (dalam format JSON) ke box `currentUser`
   - Ini untuk tracking user yang sedang aktif

3. **Saat Logout:**
   - Hapus data dari box `currentUser`
   - Data di box `users` tetap ada (untuk login berikutnya)

**Penting:**
- Data tersimpan **lokal di device** (tidak ada server/cloud)
- Data tetap ada meskipun aplikasi ditutup
- Untuk menghapus semua data, uninstall aplikasi

## 📁 Struktur Folder

```
lib/
├── main.dart                 # Entry point, inisialisasi Hive
├── models/
│   ├── user_model.dart      # Model data user
│   └── user_model.g.dart   # Generated Hive adapter
├── routes/
│   └── app_router.dart      # Konfigurasi routing
├── screens/
│   ├── login_screen.dart    # Halaman login
│   ├── register_screen.dart # Halaman register
│   └── home_screen.dart     # Halaman utama dengan drawer
├── services/
│   └── hive_service.dart    # Service untuk operasi Hive
├── utils/
│   ├── app_colors.dart      # Warna aplikasi
│   └── app_theme.dart       # Tema aplikasi
└── widgets/
    ├── custom_button.dart   # Button custom
    └── custom_text_field.dart # Text field custom
```

## 🔑 Dependencies

- `hive` & `hive_flutter` - Local storage
- `go_router` - Routing dan navigasi
- `flutter_animate` - Animasi UI
- `hive_generator` & `build_runner` - Generate Hive adapter

## 📝 Catatan

- Password disimpan dalam **plain text** (hanya untuk demo)
- Untuk production, gunakan enkripsi atau hash password
- Data hanya tersimpan di device, tidak ada sinkronisasi cloud
