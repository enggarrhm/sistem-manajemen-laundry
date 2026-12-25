# Sistem Manajement Laundry

Aplikasi web kasir dan manajemen operasional laundry berbasis **Java Servlet**, **JSP**, dan **MySQL** (Maven Project) yang dibangun dengan arsitektur **MVC + DAO** serta menerapkan konsep **Object-Oriented Programming (OOP)** untuk Tugas Besar (Tubes) OOP.

## Anggota Kelompok & Pembagian Tugas
| No | Nama | Bagian / Fitur |
|----|------|----------------|
| 1 | **Rimbhi Putri Aulia Azzahra** | Login / Logout & Dashboard |
| 2 | **Bilqis Keyra Azahra** | Data Member (Data Pelanggan) |
| 3 | **Cut Geubrina Dwi Maharani** | Transaksi Terima (Input Pesanan & Cetak Nota) |
| 4 | **Enggar Tri Rahmadhani** | Transaksi Ambil / Kasir (Pembayaran & Cetak Struk) |
| 5 | **Rebeca Grace Catlia Wahyudi** | Rekap Pendapatan (Laporan Keuangan & Export Excel) |

## Konsep OOP yang Diterapkan
- **Encapsulation**: Atribut pada package `model` bersifat `private`/`protected` dengan akses melalui getter dan setter.
- **Abstraction**: Abstract class `LayananLaundry` dan interface `MetodePembayaran`.
- **Inheritance**: `LaundryKiloan` dan `LaundrySatuan` mewarisi `LayananLaundry`, serta custom exception mewarisi `RuntimeException`.
- **Polymorphism**: Overriding method `hitungBiaya()` pada layanan kiloan/satuan dan implementasi `MetodePembayaran` pada `PembayaranTunai` dan `PembayaranNonTunai`.
- **Custom Exception Handling**:
  - `InputTidakValidException` — validasi berat, jumlah, jenis barang, atau item kosong.
  - `PesananTidakDitemukanException` — kode invoice tidak ditemukan di database.
  - `PembayaranTidakValidException` — uang bayar kurang, nominal tidak valid, atau pesanan sudah lunas.

## Struktur Project
```text
sistem-manajemen-laundry/
├── database/
│   └── laundry_db.sql
├── src/main/
│   ├── java/
│   │   ├── dao/        # Koneksi & query database (CRUD)
│   │   ├── exception/  # Custom exception handling
│   │   ├── model/      # Entity, abstract class, interface, enum
│   │   └── servlets/   # Controller & AuthFilter
│   └── webapp/
│       ├── css/style.css
│       ├── WEB-INF/fragments/
│       ├── WEB-INF/web.xml
│       └── *.jsp       # Halaman antarmuka (View)
├── .gitignore
├── pom.xml
└── README.md
