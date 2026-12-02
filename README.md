# Tugas Rutin 3: Kalkulator IP

Program Dart untuk mencatat mata kuliah, menghitung Indeks Prestasi (IP), dan
menampilkan mata kuliah yang perlu diperbaiki.

## Menjalankan program

Pastikan Dart SDK sudah terpasang, lalu jalankan dari direktori proyek:

```bash
dart run kalkulator_ip_closure.dart
```

Masukkan data mata kuliah satu per satu. Kosongkan `Nama MK` untuk mengakhiri
input, kemudian pilih pengurutan berdasarkan nama, SKS, atau nilai.

## Contoh sesi

```text
=== KALKULATOR IP (kosongkan Nama MK untuk selesai) ===
Nama MK : Pemrograman Mobile
SKS     : 3
Nilai   : A
Nama MK : Jaringan Komputer
SKS     : tiga
Data diabaikan: SKS harus 1-6
Nama MK : Jaringan Komputer
SKS     : 2
Nilai   : B
Nama MK : Etika Profesi
SKS     : 1
Nilai   : D
Nama MK : Kewarganegaraan
SKS     : 1
Nilai   : C
Nama MK :
Urut: 1) Nama  2) SKS  3) Nilai: 1

--- DAFTAR NILAI ---
 1. Etika Profesi         1 SKS  D
 2. Jaringan Komputer     2 SKS  B
 3. Kewarganegaraan       1 SKS  C
 4. Pemrograman Mobile    3 SKS  A

Total SKS : 7
IP        : 3.00 (Memuaskan)
Perlu diperbaiki: Etika Profesi
```

Input `tiga` ditolak karena SKS harus berupa angka dari 1 sampai 6. Program
menampilkan pesan kesalahan dan tetap meminta mata kuliah berikutnya; data
yang tidak valid tidak dimasukkan ke perhitungan.

## Fungsi dan higher-order function

- Program memakai beberapa fungsi terpisah untuk membaca input, memvalidasi
  SKS dan nilai, memilih pembanding, mengurutkan, menampilkan daftar, serta
  menentukan predikat IP. Fungsi `tampilkan` juga menggunakan parameter
  bernama wajib `judul`.
- `urutkan` adalah higher-order function: fungsi ini menerima
  `Pembanding` sebagai argumen, lalu meneruskannya ke `sort`. Pembanding
  dipilih berdasarkan nama, jumlah SKS, atau bobot nilai.
- `fold` menjumlahkan total SKS dan total bobot nilai per SKS. IP dihitung
  dengan rumus `total bobot nilai per SKS / total SKS`.
- `where` dan `map` memilih nama mata kuliah dengan nilai di bawah C untuk
  ditampilkan sebagai mata kuliah yang perlu diperbaiki.

## Validasi dan penanganan error

`validasiSks` melempar `FormatException` jika SKS bukan angka atau di luar
rentang 1–6. `validasiNilai` melempar `FormatException` jika nilai bukan A–E.
Keduanya ditangani dengan `on FormatException catch` pada alur input utama:
pesan kesalahan ditampilkan, data yang gagal divalidasi dilewati, dan input
berikutnya tetap dapat diproses.
