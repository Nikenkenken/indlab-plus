# IndLab+

## Menjalankan aplikasi

1. Jalankan **Apache** dan **MySQL** melalui XAMPP.
2. Pastikan database `db_peminjaman_lab` tersedia di phpMyAdmin. Jika database dibuat dari dump lama, pilih database tersebut lalu impor [catalog_setup.sql](./catalog_setup.sql). Skrip menambahkan foto katalog dan dukungan beberapa slot jadwal, lalu memasukkan data katalog tanpa menghapus atau menimpa data yang sudah ada.
3. Salin aset foto katalog bersama aplikasi; foto berada di `assets/catalog/`.
4. Buka `http://localhost/indlab-plus/`.
5. Jika belum memiliki akun Student Employment, pilih **Buat akun SE pertama**. Setup ini hanya bisa dibuka dari komputer lokal dan ditutup otomatis setelah akun SE pertama dibuat.
6. Masuk sebagai SE untuk memeriksa inventori, mengisi kapasitas/status ruangan, memperbarui stok alat setelah pemeriksaan, dan membuat akun Aslab.
7. Mahasiswa dapat mendaftar dari halaman login Mahasiswa. Akun Aslab dan SE tidak dapat didaftarkan secara publik.

Katalog awal berisi 6 laboratorium, 13 ruangan, 12 jenis alat, dan foto yang tersedia pada PDF. Kapasitas ruangan tidak dicantumkan dalam PDF sehingga ditandai **Belum diisi**. Stok tersedia dan kondisi alat juga perlu diverifikasi oleh pengelola; entri katalog tidak langsung dapat dipesan sebelum diverifikasi.

## Alur role

- **Mahasiswa:** jelajahi katalog bergambar, pilih lab dengan filter yang langsung diterapkan, lihat detail ruangan saat ruangan dipilih, serta pilih alat yang mengikuti lab ruangan tanpa menggulir halaman; lalu pilih beberapa slot jadwal, koordinasikan dengan Aslab, ajukan booking, dan pantau status.
- **Aslab:** konfirmasi atau tolak pengajuan, teruskan ke SE, catat serah terima, dan periksa jumlah alat baik/rusak/hilang saat pengembalian.
- **Student Employment (SE):** setujui/tolak booking yang telah dikonfirmasi Aslab, kelola stok/kondisi/ruangan, buat akun Aslab, serta tindak lanjuti laporan kondisi.

Stok alat dicadangkan saat booking disetujui. Unit yang kembali baik dikembalikan ke stok, unit rusak tetap tidak tersedia sampai ditindaklanjuti, dan unit hilang dikeluarkan dari total inventori. Booking ruangan memeriksa bentrok untuk setiap slot jadwal.

Halaman jadwal menampilkan booking aktif lintas mahasiswa dalam minggu kerja (Senin–Jumat), menggunakan zona waktu WIB. Formulir booking menerima jam dalam format 24 jam `HH:MM` WIB. Gunakan navigasi minggu sebelumnya/berikutnya untuk melihat jadwal pada tanggal lain.

## Koneksi database

Default XAMPP: host `localhost`, database `db_peminjaman_lab`, user `root`, password kosong. Bila konfigurasi MySQL berbeda, atur environment variable `INDLAB_DB_HOST`, `INDLAB_DB_NAME`, `INDLAB_DB_USER`, dan `INDLAB_DB_PASSWORD` untuk Apache/PHP.

## Lisensi

Proyek ini menggunakan lisensi [MIT](./LICENSE).
