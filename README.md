# FlutBot

**FlutBot** adalah proyek pembelajaran aplikasi chatbot berbasis arsitektur *client-server* yang menggabungkan backend API sederhana menggunakan **PHP** (`abot`) dengan aplikasi client multi-platform menggunakan **Flutter** (`mobile`).

---

## Struktur Proyek

```text
FlutBot/
├── abot/                  # Backend API chatbot (PHP)
│   ├── index.php          # Endpoint HTTP API (CORS, validasi, respons JSON)
│   ├── funcs.php          # Logika inti (load data, normalisasi teks, pencocokan similar_text)
│   ├── data.json          # Basis pengetahuan (dataset pertanyaan & variasi jawaban)
│   ├── test.php           # Klien uji berbasis terminal (CLI)
│   └── README.md          # Dokumentasi teknis detail untuk backend abot
└── mobile/                # Aplikasi client Flutter
    ├── lib/
    │   └── main.dart      # Entry point aplikasi Flutter
    ├── pubspec.yaml       # Konfigurasi proyek & dependensi Flutter
    ├── android/           # Konfigurasi platform Android
    ├── ios/               # Konfigurasi platform iOS
    ├── web/               # Konfigurasi platform Web
    ├── macos/             # Konfigurasi platform macOS
    ├── linux/             # Konfigurasi platform Linux
    └── windows/           # Konfigurasi platform Windows
```

---

## Fitur Utama

### 1. Backend Chatbot (`abot`)
- **REST-like HTTP API (`GET`)**: Menerima pertanyaan melalui parameter query `input` dan autentikasi sederhana menggunakan parameter `key`.
- **Pencocokan Teks Otomatis**: Melakukan normalisasi input (huruf kecil, hapus spasi, hapus tanda baca `. , ? !`) lalu menghitung kemiripan menggunakan `similar_text()` untuk memilih jawaban terdekat dari `data.json`.
- **Variasi Jawaban Acak**: Setiap pola pertanyaan dapat memiliki beberapa jawaban yang dipilih secara acak agar percakapan tidak monoton.
- **Dukungan CORS**: Mengizinkan akses lintas origin (`Access-Control-Allow-Origin: *`) sehingga mudah dihubungkan ke aplikasi Flutter (termasuk Flutter Web).
- **Klien Uji CLI (`test.php`)**: Memungkinkan pengujian dataset `data.json` langsung dari terminal tanpa menjalankan web server.

### 2. Aplikasi Client (`mobile`)
- Dibangun dengan **Flutter** (Dart SDK `^3.13.5`) dengan dukungan multi-platform (Android, iOS, Web, macOS, Linux, Windows).
- *Catatan*: Saat ini proyek Flutter masih berada pada tahap inisialisasi awal (`lib/main.dart`) dan siap dikembangkan untuk terhubung dengan endpoint API `abot`.

---

## Prasyarat

Pastikan perangkat Anda sudah terpasang:
- **PHP** (disarankan PHP 7.4 atau lebih baru)
- **Flutter SDK** dengan **Dart SDK `^3.13.5`**
- **Git**

---

## Cara Menjalankan

### 1. Clone Repository

```bash
git clone https://github.com/Dav-Serv/FlutBot.git
cd FlutBot
```

### 2. Menjalankan Backend (`abot`)

Masuk ke direktori `abot` dan jalankan server lokal PHP:

```bash
cd abot
php -S localhost:8000
```

> Anda juga dapat meletakkan folder `abot` di direktori web server lokal seperti XAMPP, Laragon, atau MAMP.

#### Uji API menggunakan `curl`

```bash
curl "http://localhost:8000/index.php?key=qna-st407&input=halo"
```

#### Uji Dataset via CLI (Tanpa Server HTTP)

```bash
php test.php
```

Ketik pertanyaan langsung di terminal, lalu ketik `/exit` untuk keluar.

### 3. Menjalankan Aplikasi Flutter (`mobile`)

Buka terminal baru, masuk ke direktori `mobile`, lalu jalankan:

```bash
cd mobile
flutter pub get
flutter run
```

---

## Dokumentasi API (`abot`)

**Endpoint:** `GET /index.php`

### Parameter Query

| Parameter | Wajib | Keterangan |
| :--- | :---: | :--- |
| `key` | Ya | API key untuk autentikasi (default saat ini: `qna-st407`) |
| `input` | Ya | Teks pertanyaan dari pengguna |

### Contoh Respons Sukses (`200 OK`)

```json
{
  "timestamp": "2026-12-07 19:00:00",
  "message": "OK",
  "input": "halo",
  "response": "Halo! Ada yang bisa aku bantu?"
}
```

### Respons Error

| HTTP Status | Kondisi | Pesan (`message`) |
| :---: | :--- | :--- |
| `400` | Parameter `key` atau `input` tidak dikirim | `Missing required parameters: 'key' and 'input'.` |
| `401` | Nilai `key` tidak sesuai | `API Key is not valid.` |
| `405` | Request tidak menggunakan method `GET` | `Method not allowed. Use GET.` |
| `500` | File `data.json` gagal dibaca atau format JSON rusak | `Failed to load knowledge base.` |

Untuk penjelasan detail mengenai alur kode di `index.php` dan `funcs.php`, silakan lihat [abot/README.md](abot/README.md).

---

## Menambah Dataset Percakapan

Basis pengetahuan chatbot tersimpan di `abot/data.json`. Untuk menambahkan pertanyaan baru, tambahkan objek JSON baru ke dalam array dengan format berikut:

```json
{
  "input": "pertanyaan pola",
  "response": [
    "Variasi jawaban pertama.",
    "Variasi jawaban kedua."
  ]
}
```

---

## Alur Pengembangan

- `main` — Branch utama untuk kode yang sudah digabungkan (*merged*).
- `development` — Branch pengembangan untuk pembaruan fitur dan dataset sebelum digabungkan ke `main`.
