# Toko Berkah Inoa - MINPRO2

NAMA : Mohamad Ariel Saputra D loi

NIM : 2409116087

KELAS : SISTEM INFORMASI C 2024

## Struktur Project

<img width="179" height="375" alt="image" src="https://github.com/user-attachments/assets/31e793c6-3310-4d16-b6dc-5009f6970bec" />

## Deskripsi Aplikasi
Aplikasi Toko Berkah Inoa merupakan aplikasi mobile yang dibuat menggunakan framework Flutter untuk membantu proses pengelolaan produk pada sebuah toko. Aplikasi ini memungkinkan pengguna untuk melakukan pengelolaan data produk seperti menambahkan, mengubah, melihat, dan menghapus data produk dengan lebih mudah melalui perangkat mobile.

Aplikasi ini menggunakan Supabase sebagai backend database yang berfungsi untuk menyimpan dan mengelola data produk secara online. Selain itu, aplikasi ini juga memanfaatkan GetX sebagai state management untuk mengatur logika aplikasi serta navigasi antar halaman agar lebih efisien.

Dengan adanya aplikasi ini, pemilik toko dapat mengelola informasi produk secara lebih praktis tanpa harus mencatat secara manual.

## Fitur Aplikasi
Beberapa fitur utama yang terdapat pada aplikasi ini antara lain

### ==+ 1. Login dan Register

<img width="1914" height="1135" alt="image" src="https://github.com/user-attachments/assets/e66b1035-6dbc-460d-89f9-c8a3cbd895d1" />

Pengguna dapat melakukan login dan registrasi akun menggunakan sistem autentikasi dari Supabase sebelum dapat mengakses aplikasi.

### ==+ 2. Dashboard

<img width="1915" height="1140" alt="image" src="https://github.com/user-attachments/assets/aaf866c3-c112-4d2f-b0a5-0ea9f2102dc4" />

Halaman utama aplikasi yang menampilkan menu utama untuk mengakses fitur pengelolaan produk.

### ==+ 3. Manajemen Produk

<img width="1913" height="1118" alt="image" src="https://github.com/user-attachments/assets/8677a0c5-369c-42b8-bafc-1160a03e6db7" />

+ Pengguna dapat melakukan pengelolaan data produk yang meliputi:

+ Menambahkan produk baru

+ Melihat daftar produk

+ Mengedit data produk

+ Menghapus produk

### ==+ Pengaturan Aplikasi

<img width="1911" height="768" alt="image" src="https://github.com/user-attachments/assets/a4aa4ab9-019f-428c-ae88-eba7adbcf856" />

Pengaturan ini untuk mengubah password dari akun yang login dan juga melakukan Log out dari akun kembali ke halaman Login

## Widget yang Digunakan

+ MaterialApp
Digunakan sebagai struktur utama aplikasi Flutter.

+ Scaffold
Digunakan untuk membuat layout dasar pada setiap halaman aplikasi.

+ AppBar
Digunakan sebagai header pada setiap halaman aplikasi.

+ TextField
Digunakan untuk input data seperti nama produk, harga, dan deskripsi.

+ ElevatedButton
Digunakan sebagai tombol untuk menjalankan aksi seperti login, simpan, dan update data.

+ ListView
Digunakan untuk menampilkan daftar produk yang tersimpan pada database.

+ Card
Digunakan untuk menampilkan informasi produk dalam bentuk tampilan yang lebih rapi.

+ Image / Image.network
Digunakan untuk menampilkan gambar produk yang telah diupload.

## Nilai Tambah
Login dan Register menggunakan Supabase Auth

Aplikasi ini menggunakan fitur Supabase Authentication untuk sistem login dan registrasi pengguna. Dengan fitur ini, data pengguna dapat dikelola dengan lebih aman dan proses autentikasi menjadi lebih mudah diimplementasikan.

Supabase menyediakan layanan autentikasi yang terintegrasi dengan database sehingga pengguna dapat langsung melakukan login menggunakan email dan password yang telah didaftarkan.
