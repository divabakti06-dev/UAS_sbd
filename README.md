
<div align="center">

# 🧺 SISTEM TRANSAKSI UMKM
## DATABASE LAUNDRY DF 2

<p>
  <strong>Perancangan dan Implementasi Basis Data Relasional Menggunakan MySQL</strong>
</p>

<img src="https://img.shields.io/badge/Project-UAS%20SBD-blue?style=for-the-badge" />
<img src="https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/SQL-DDL%20%7C%20DML%20%7C%20DQL-orange?style=for-the-badge" />

**STITEK Bontang | Teknik Informatika**

</div>

---

## 📌 Tentang Proyek

**Database Laundry DF 2** merupakan proyek Ujian Akhir Semester (UAS) mata kuliah Sistem Basis Data yang berfokus pada perancangan dan implementasi basis data relasional untuk sistem transaksi usaha laundry.

Proyek ini menggunakan studi kasus Laundry DF 2 dengan alur transaksi yang dimulai dari pencatatan data pelanggan, pembuatan nota, hingga pencatatan detail layanan yang digunakan.

Database dirancang menggunakan MySQL agar data tersimpan secara terstruktur, memiliki hubungan antartabel, serta dapat diolah menjadi informasi melalui berbagai query SQL.

## 🎯 Tujuan Proyek

- Merancang basis data untuk mendukung proses transaksi usaha laundry.
- Mengimplementasikan hubungan antarentitas menggunakan Primary Key dan Foreign Key.
- Menerapkan constraint untuk menjaga integritas dan konsistensi data.
- Mengelola data menggunakan perintah SQL.
- Menghasilkan informasi transaksi dan laporan pembayaran melalui query.

## 🛠️ Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| MySQL | Sistem manajemen basis data |
| SQL | Bahasa untuk membuat, mengelola, dan mengambil data |
| MySQL CMD | Lingkungan implementasi dan pengujian query |

## 🗂️ Struktur Database

Database yang digunakan dalam proyek ini bernama:

`db_uas_laundry_df2`

Database terdiri dari empat tabel utama:

| No. | Nama Tabel | Keterangan |
|---|---|---|
| 1 | `pelanggan` | Menyimpan ID dan nama pelanggan |
| 2 | `layanan` | Menyimpan jenis layanan, harga satuan, dan satuan layanan |
| 3 | `nota` | Menyimpan tanggal selesai, pelanggan, dan total harga transaksi |
| 4 | `detail_nota` | Menyimpan rincian layanan dan jumlah pada setiap nota |

### 🔗 Relasi Antar Tabel

Hubungan antar tabel dirancang menggunakan relasi sebagai berikut:

- Satu pelanggan dapat memiliki banyak nota.
- Satu nota dapat memiliki beberapa detail layanan.
- Satu layanan dapat digunakan pada banyak detail nota.
- Tabel `detail_nota` menghubungkan tabel `nota` dan `layanan`.

### Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    PELANGGAN ||--o{ NOTA : memiliki
    NOTA ||--|{ DETAIL_NOTA : terdiri_dari
    LAYANAN ||--o{ DETAIL_NOTA : digunakan

    PELANGGAN {
        varchar id_pelanggan PK
        varchar nama_pelanggan
    }

    NOTA {
        int no_nota PK
        date tgl_selesai
        varchar id_pelanggan FK
        decimal total_harga
    }

    LAYANAN {
        varchar id_layanan PK
        varchar nama_layanan UK
        decimal harga_satuan
        varchar satuan
    }

    DETAIL_NOTA {
        int no_nota PK, FK
        varchar id_layanan PK, FK
        decimal jumlah
    }
```

## ⚙️ Fitur dan Implementasi SQL

### 1. Data Definition Language (DDL)

Digunakan untuk membuat database dan struktur tabel.

Perintah yang diterapkan:
- `CREATE DATABASE`
- `CREATE TABLE`
- `PRIMARY KEY`
- `FOREIGN KEY`

### 2. Data Manipulation Language (DML)

Digunakan untuk memasukkan data ke dalam tabel menggunakan perintah `INSERT INTO`.

Data yang dimasukkan meliputi:
- 14 data pelanggan.
- 10 jenis layanan laundry.
- 16 data nota transaksi.
- 16 data detail nota.

### 3. Constraint dan Integritas Data

Database menerapkan beberapa constraint untuk menjaga kualitas data:

| Constraint | Fungsi |
|---|---|
| `PRIMARY KEY` | Menentukan identitas unik setiap data |
| `FOREIGN KEY` | Menjaga hubungan antar tabel |
| `NOT NULL` | Memastikan kolom wajib memiliki nilai |
| `UNIQUE` | Mencegah nama layanan yang sama |
| `CHECK` | Membatasi nilai agar sesuai ketentuan |
| `DEFAULT` | Memberikan nilai awal jika tidak diisi |

Selain itu, diterapkan aturan `ON UPDATE CASCADE`, `ON DELETE CASCADE`, dan `ON DELETE RESTRICT` pada relasi tertentu.

### 4. View Laporan

Terdapat VIEW bernama:

`v_total_bayar_pelanggan`

VIEW ini digunakan untuk menampilkan:
- ID pelanggan.
- Nama pelanggan.
- Jumlah nota.
- Total pembayaran pelanggan.

Data laporan diperoleh dengan menggabungkan tabel `pelanggan` dan `nota` menggunakan `LEFT JOIN`.

### 5. Query Laporan

Proyek ini memiliki lima query untuk menghasilkan informasi transaksi.

| No. | Jenis Query | Kegunaan |
|---|---|---|
| 1 | Multi-table JOIN | Menampilkan detail nota lengkap dari empat tabel |
| 2 | Agregasi, GROUP BY, HAVING | Menampilkan laporan pendapatan berdasarkan layanan dengan kondisi tertentu |
| 3 | Subquery | Menampilkan nota dengan total harga di atas rata-rata |
| 4 | VIEW | Menampilkan total pembayaran setiap pelanggan |
| 5 | Filtering dan Sorting | Menampilkan transaksi layanan kiloan pada tanggal tertentu |

### 6. Pengujian Integritas Data

File SQL juga menyediakan contoh pengujian untuk memastikan constraint bekerja sesuai ketentuan.

Pengujian meliputi:
- Pelanggaran Foreign Key.
- Penghapusan data yang masih memiliki relasi.
- Pelanggaran CHECK pada jumlah layanan.
- Pelanggaran UNIQUE pada nama layanan.
- Pelanggaran CHECK pada harga layanan.
- Pelanggaran NOT NULL.

Contoh pengujian tersebut sengaja ditulis sebagai komentar dalam file SQL agar dapat dijalankan secara manual saat proses demonstrasi.

## 💻 Cara Menjalankan Database

Pastikan MySQL telah terpasang dan dapat dijalankan sebelum mengikuti langkah berikut.

**1. Buka MySQL CMD**

Masuk ke MySQL menggunakan perintah:

```bash
mysql -u root -p
```

**2. Jalankan file SQL**

Pastikan file `db_uas_202512014.sql` berada pada direktori aktif MySQL CMD, kemudian jalankan:

```sql
SOURCE db_uas_202512014.sql;
```

**3. Periksa database**

```sql
SHOW DATABASES;
```

**4. Pilih database**

```sql
USE db_uas_laundry_df2;
```

**5. Periksa tabel**

```sql
SHOW TABLES;
```

**6. Tampilkan data**

Contoh untuk melihat data pelanggan:

```sql
SELECT * FROM pelanggan;
```

Database dan tabel siap digunakan untuk menjalankan query laporan yang tersedia di dalam file SQL.

> **Catatan:** File SQL membuat database dan tabel serta memasukkan data awal. Jika ingin mengulang implementasi dari awal, perhatikan komentar `DROP DATABASE IF EXISTS` di bagian awal file. Perintah tersebut menghapus database beserta seluruh isinya jika dijalankan.

## 📁 File Proyek

| Nama File | Keterangan |
|---|---|
| `db_uas_202512014.sql` | File SQL utama yang berisi pembuatan database, tabel, data, VIEW, query laporan, dan pengujian integritas data |

## 👩‍💻 Identitas Pengembang

| Keterangan | Informasi |
|---|---|
| Nama | Nadivatul Latifah |
| NIM | 202512014 |
| Program Studi | Teknik Informatika |
| Perguruan Tinggi | STITEK Bontang |
| Mata Kuliah | Sistem Basis Data |
| Jenis Proyek | Ujian Akhir Semester (UAS) |

---

<div align="center">

### DATABASE LAUNDRY DF 2

*Designed and implemented as part of the Database Systems Final Examination.*

**© 2026 Nadivatul Latifah**

</div>
