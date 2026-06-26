# LAPORAN PRAKTIKUM
## STATE MANAGEMENT PROVIDER DAN FIREBASE CLOUD MESSAGING (FCM)

**Mata Kuliah:** Pemrograman Perangkat Bergerak  
**Nama Project:** `todo_provider_fcm`  
**Workspace:** `Pertemuan 9 dan 10`  

---

### 1. Deskripsi Implementasi

Aplikasi ini dirancang sebagai aplikasi To-Do List sederhana yang mengintegrasikan dua konsep utama:
1. **State Management menggunakan Package Provider:** 
   - State data tugas dikelola menggunakan kelas `TodoProvider` yang mewarisi `ChangeNotifier`.
   - Perubahan state (menambah tugas atau menghapus seluruh tugas) disebarkan menggunakan `notifyListeners()`, dan komponen UI yang mendengarkan state tersebut menggunakan `Consumer<TodoProvider>` otomatis diperbarui (rebuild) secara reaktif.
2. **Push Notification menggunakan Firebase Cloud Messaging (FCM):**
   - Aplikasi diintegrasikan dengan SDK Firebase (`firebase_core` dan `firebase_messaging`).
   - Penanganan notifikasi didukung untuk kondisi *foreground* (aplikasi aktif di layar) melalui package `flutter_local_notifications` dan kondisi *background/terminated* (aplikasi di latar belakang/mati).
   - Aplikasi menampilkan **FCM Registration Token** pada dashboard sehingga memudahkan pengujian pengiriman notifikasi dari Postman atau Firebase Console.

---

### 2. Penjelasan Kode Sumber (Source Code)

#### A. State Management - `lib/todo_provider.dart`
Kelas `TodoProvider` berfungsi sebagai *Single Source of Truth* untuk menyimpan dan memanipulasi data tugas.
* `_tasks`: List privat untuk menyimpan daftar tugas (string).
* `tasks`: Getter dengan tipe `UnmodifiableListView<String>` untuk mencegah modifikasi list secara langsung dari luar kelas.
* `addTask(String task)`: Menambahkan tugas baru ke dalam list lalu memanggil `notifyListeners()`.
* `removeAll()`: Mengosongkan seluruh list tugas lalu memanggil `notifyListeners()`.

#### B. Handler Notifikasi - `lib/fcm_handler.dart`
Kelas `FcmHandler` mengelola konfigurasi FCM dan `flutter_local_notifications`:
* `firebaseMessagingBackgroundHandler`: Fungsi top-level untuk memproses notifikasi ketika aplikasi berada di background/terminated.
* `initialize()`: Menginisialisasi izin notifikasi (terutama Android 13+), mendaftarkan *high importance notification channel* pada Android, serta memproses pesan masuk di foreground agar muncul sebagai notifikasi pop-up lokal.
* `getToken()`: Meminta registrasi token unik perangkat ke server Firebase untuk target pengiriman notifikasi.

#### C. Halaman Utama - `lib/main.dart`
Merupakan antarmuka pengguna (UI) utama dengan gaya premium gelap modern:
* Menginisialisasi Firebase secara aman sebelum `runApp`.
* Dibungkus dengan `ChangeNotifierProvider<TodoProvider>` untuk menyebarkan state tugas ke seluruh hierarki widget.
* Menampilkan dashboard interaktif, statistik jumlah tugas reaktif, daftar tugas menggunakan `ListView.builder`, dialog konfirmasi hapus semua, serta sheet input tambah tugas modern (*bottom sheet*).

---

### 3. Hasil Pengujian dan Screenshot

> [!NOTE]
> **Petunjuk bagi Pengguna:** Silakan ambil screenshot dari emulator/perangkat asli Anda dan masukkan ke dalam bagian di bawah ini.

#### A. Tampilan Daftar Tugas
*Deskripsi:* Menampilkan antarmuka daftar tugas kosong pada awal aplikasi dan setelah beberapa tugas ditambahkan secara dinamis menggunakan Provider.
*(Masukkan Screenshot Daftar Tugas di sini)*

#### B. Proses Penambahan Tugas
*Deskripsi:* Menampilkan antarmuka *bottom sheet* input untuk mengetik dan menyimpan tugas baru ke daftar tugas.
*(Masukkan Screenshot Lembar Tambah Tugas di sini)*

#### C. Notifikasi FCM Berhasil Diterima
*Deskripsi:* Menampilkan notifikasi push yang dikirim melalui Firebase Console atau Postman berhasil muncul di baki notifikasi sistem Android.
*(Masukkan Screenshot Notifikasi Diterima di sini)*
