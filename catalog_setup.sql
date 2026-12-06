-- IndLab+ catalog and multi-slot booking extension.
-- Safe to import repeatedly: existing catalog rows are preserved.

DROP PROCEDURE IF EXISTS indlab_add_column_if_missing;
DELIMITER //
CREATE PROCEDURE indlab_add_column_if_missing(
    IN p_table VARCHAR(64),
    IN p_column VARCHAR(64),
    IN p_definition VARCHAR(255)
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_NAME = p_table
          AND COLUMN_NAME = p_column
    ) THEN
        SET @indlab_sql = CONCAT(
            'ALTER TABLE `', REPLACE(p_table, '`', '``'),
            '` ADD COLUMN `', REPLACE(p_column, '`', '``'),
            '` ', p_definition
        );
        PREPARE indlab_stmt FROM @indlab_sql;
        EXECUTE indlab_stmt;
        DEALLOCATE PREPARE indlab_stmt;
    END IF;
END//
DELIMITER ;

CALL indlab_add_column_if_missing('alat', 'foto', 'VARCHAR(255) NULL AFTER `nama_alat`');
CALL indlab_add_column_if_missing('ruangan', 'foto', 'VARCHAR(255) NULL AFTER `nama_ruangan`');
CALL indlab_add_column_if_missing('booking', 'kontak_whatsapp', 'VARCHAR(30) NULL AFTER `id_pengguna_penanggung_jawab`');
CALL indlab_add_column_if_missing('booking', 'konfirmasi_kontak', 'TINYINT(1) NOT NULL DEFAULT 0 AFTER `kontak_whatsapp`');
CALL indlab_add_column_if_missing('booking', 'catatan_aslab', 'TEXT NULL AFTER `konfirmasi_kontak`');
DROP PROCEDURE indlab_add_column_if_missing;

CREATE TABLE IF NOT EXISTS booking_jadwal (
    id_jadwal INT NOT NULL AUTO_INCREMENT,
    id_booking INT NOT NULL,
    tanggal_mulai DATETIME NOT NULL,
    tanggal_selesai DATETIME NOT NULL,
    PRIMARY KEY (id_jadwal),
    KEY idx_booking_jadwal_booking (id_booking),
    KEY idx_booking_jadwal_waktu (tanggal_mulai, tanggal_selesai),
    CONSTRAINT fk_booking_jadwal_booking
        FOREIGN KEY (id_booking) REFERENCES booking (id_booking)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO laboratorium (nama_lab, fungsi_lab)
SELECT 'Laboratorium Ergonomi dan Desain Sistem Kerja', ''
WHERE NOT EXISTS (SELECT 1 FROM laboratorium WHERE nama_lab = 'Laboratorium Ergonomi dan Desain Sistem Kerja');

INSERT INTO laboratorium (nama_lab, fungsi_lab)
SELECT 'Laboratorium Sistem Industri Terintegrasi', ''
WHERE NOT EXISTS (SELECT 1 FROM laboratorium WHERE nama_lab = 'Laboratorium Sistem Industri Terintegrasi');

INSERT INTO laboratorium (nama_lab, fungsi_lab)
SELECT 'Laboratorium Simulation Decision Support System', ''
WHERE NOT EXISTS (SELECT 1 FROM laboratorium WHERE nama_lab = 'Laboratorium Simulation Decision Support System');

INSERT INTO laboratorium (nama_lab, fungsi_lab)
SELECT 'Laboratorium Supply Chain Management and Logistic', ''
WHERE NOT EXISTS (SELECT 1 FROM laboratorium WHERE nama_lab = 'Laboratorium Supply Chain Management and Logistic');

INSERT INTO laboratorium (nama_lab, fungsi_lab)
SELECT 'Laboratorium Inovasi Industri Kreatif dan Kewirausahaan', ''
WHERE NOT EXISTS (SELECT 1 FROM laboratorium WHERE nama_lab = 'Laboratorium Inovasi Industri Kreatif dan Kewirausahaan');

INSERT INTO laboratorium (nama_lab, fungsi_lab)
SELECT 'Laboratorium Sistem Informasi dan Enterprise Resource Planning', ''
WHERE NOT EXISTS (SELECT 1 FROM laboratorium WHERE nama_lab = 'Laboratorium Sistem Informasi dan Enterprise Resource Planning');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Teori', l.id_lab, 'assets/catalog/ruang-edsk-lab-teori.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Ergonomi dan Desain Sistem Kerja'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Teori');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Driving', l.id_lab, 'assets/catalog/ruang-edsk-lab-driving.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Ergonomi dan Desain Sistem Kerja'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Driving');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Iklim', l.id_lab, 'assets/catalog/ruang-edsk-lab-iklim.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Ergonomi dan Desain Sistem Kerja'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Iklim');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Komputer', l.id_lab, 'assets/catalog/ruang-sit-lab-komputer.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Komputer');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Praktik', l.id_lab, 'assets/catalog/ruang-sit-lab-praktik.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Praktik');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Teori', l.id_lab, 'assets/catalog/ruang-sdss-lab-teori.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Simulation Decision Support System'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Teori');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Komputer', l.id_lab, 'assets/catalog/ruang-sdss-lab-komputer.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Simulation Decision Support System'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Komputer');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Diskusi', l.id_lab, 'assets/catalog/ruang-scl-lab-diskusi.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Supply Chain Management and Logistic'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Diskusi');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Teori', l.id_lab, 'assets/catalog/ruang-iikk-lab-teori.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Inovasi Industri Kreatif dan Kewirausahaan'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Teori');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Ruang Tekno Ekonomi', l.id_lab, 'assets/catalog/ruang-iikk-tekno-ekonomi.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Inovasi Industri Kreatif dan Kewirausahaan'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Ruang Tekno Ekonomi');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Ruang Perilaku Organisasi', l.id_lab, 'assets/catalog/ruang-iikk-perilaku-organisasi.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Inovasi Industri Kreatif dan Kewirausahaan'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Ruang Perilaku Organisasi');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Teori', l.id_lab, 'assets/catalog/ruang-sierp-lab-teori.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Informasi dan Enterprise Resource Planning'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Teori');

INSERT INTO ruangan (status_ruangan, kapasitas, nama_ruangan, id_lab, foto)
SELECT 'Belum diperiksa', 0, 'Lab Komputer', l.id_lab, NULL
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Informasi dan Enterprise Resource Planning'
  AND NOT EXISTS (SELECT 1 FROM ruangan r WHERE r.id_lab = l.id_lab AND r.nama_ruangan = 'Lab Komputer');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Environment Meter 5 in 1', 'Perlu pemeriksaan', 3, l.id_lab, 'assets/catalog/alat-environment-meter.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Ergonomi dan Desain Sistem Kerja'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Environment Meter 5 in 1');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Handgrip', 'Perlu pemeriksaan', 6, l.id_lab, 'assets/catalog/alat-handgrip.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Ergonomi dan Desain Sistem Kerja'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Handgrip');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'VR', 'Perlu pemeriksaan', 2, l.id_lab, 'assets/catalog/alat-vr.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Ergonomi dan Desain Sistem Kerja'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'VR');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', '3D Printing Filamen', 'Perlu pemeriksaan', 3, l.id_lab, 'assets/catalog/alat-3d-filamen.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = '3D Printing Filamen');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', '3D Printing Resin', 'Perlu pemeriksaan', 1, l.id_lab, 'assets/catalog/alat-3d-resin.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = '3D Printing Resin');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Laser Ruida', 'Perlu pemeriksaan', 1, l.id_lab, 'assets/catalog/alat-laser-ruida.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Laser Ruida');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Laser Cutting', 'Perlu pemeriksaan', 2, l.id_lab, 'assets/catalog/alat-laser-cutting.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Laser Cutting');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Robot SCARA', 'Perlu pemeriksaan', 1, l.id_lab, 'assets/catalog/alat-robot-scara.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Robot SCARA');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Mini CNC Milling', 'Perlu pemeriksaan', 2, l.id_lab, 'assets/catalog/alat-mini-cnc.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Mini CNC Milling');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Tamiya', 'Perlu pemeriksaan', 24, l.id_lab, 'assets/catalog/alat-tamiya.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Sistem Industri Terintegrasi'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Tamiya');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Proyektor', 'Stok belum diisi', 0, l.id_lab, 'assets/catalog/alat-proyektor.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Supply Chain Management and Logistic'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Proyektor');

INSERT INTO alat (stok_tersedia, kondisi, nama_alat, status_alat, jumlah_total, id_lab, foto)
SELECT 0, 'Belum diperiksa', 'Printer', 'Stok belum diisi', 0, l.id_lab, 'assets/catalog/alat-printer.jpg'
FROM laboratorium l
WHERE l.nama_lab = 'Laboratorium Supply Chain Management and Logistic'
  AND NOT EXISTS (SELECT 1 FROM alat a WHERE a.id_lab = l.id_lab AND a.nama_alat = 'Printer');
