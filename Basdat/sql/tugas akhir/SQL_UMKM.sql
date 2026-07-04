CREATE DATABASE UMKM;
CREATE TABLE Asosiasi (
    ID_Asosiasi CHAR(8) PRIMARY KEY, 
    Nama_Asosiasi VARCHAR(100) NOT NULL,
    Bidang_Usaha VARCHAR(50),
    Tahun_dibentuk INT
);
CREATE TABLE Laporan_Keuangan (
    ID_Laporan VARCHAR2(8) PRIMARY KEY,
    Bulan VARCHAR2(15) NOT NULL,
    Tahun NUMBER NOT NULL,
    Pemasukan NUMBER(15,2) NOT NULL,
    Pengeluaran NUMBER(15,2) NOT NULL
);
CREATE TABLE Produk (
    ID_Produk VARCHAR(8) PRIMARY KEY,
    Nama_Produk VARCHAR(100) NOT NULL,
    Harga DECIMAL(10, 2), 
    Stok INT,
    Kategori VARCHAR(50)
);
CREATE TABLE Detail_Transaksi (
    ID_Transaksi VARCHAR(8) NOT NULL,
    ID_Produk VARCHAR(10) NOT NULL,
    Jumlah INT
);
CREATE TABLE Transaksi (
    ID_Transaksi VARCHAR(8) PRIMARY KEY,
    tanggal DATE NOT NULL,
    Metode_Pembayaran VARCHAR(20)
);
CREATE TABLE Penduduk_Desa (
    NIK CHAR(16) PRIMARY KEY,
    Nama VARCHAR(100) NOT NULL,
    Alamat VARCHAR(255),
    Tanggal_Lahir DATE,
    Jenis_Kelamin VARCHAR(15)
);
CREATE TABLE Pembeli_Luar (
    ID_Pembeli VARCHAR(8) PRIMARY KEY,
    Nama_Pembeli VARCHAR(100) NOT NULL
);
CREATE TABLE NoHP_Pembeli_Luar (
    ID_Pembeli VARCHAR(8) NOT NULL,
    No_HP VARCHAR(15) NOT NULL
);
CREATE TABLE NoHP_Penduduk_Desa (
    NIK CHAR(16) NOT NULL,
    NoHP VARCHAR(15) NOT NULL 
);
CREATE TABLE Kepemilikan_UMKM (
    NIK CHAR(16) NOT NULL,
    ID_UMKM VARCHAR(8) NOT NULL,
    Presentase_Kepemilikan DECIMAL(5, 2),
    Status_Kepemilikan VARCHAR(50),
    Tgl_Mulai DATE
);
CREATE TABLE Program_Pelatihan (
    ID_Program VARCHAR(8) PRIMARY KEY,
    Nama_Program VARCHAR(100) NOT NULL,
    Tanggal_Mulai DATE,
    Tanggal_Selesai DATE,
    Topik VARCHAR(100),
    ID_UMKM VARCHAR(8)
);
CREATE TABLE Program_Mentoring (
    ID_Program VARCHAR(8) PRIMARY KEY,
    Nama_Program VARCHAR(100) NOT NULL,
    Tanggal_Mulai DATE,
    Tanggal_Selesai DATE,
    Materi VARCHAR(100),
    ID_UMKM VARCHAR(8)
);
CREATE TABLE Program_Workshop (
    ID_Program VARCHAR(8) PRIMARY KEY,
    Nama_Program VARCHAR(100) NOT NULL,
    Tanggal_Mulai DATE,
    Tanggal_Selesai DATE,
    Sumber_Dana VARCHAR(50),
    Jumlah_Dana DECIMAL(15, 2),
    ID_UMKM VARCHAR(8)
);
CREATE TABLE UMKM_Kerajinan (
    ID_UMKM VARCHAR(8) PRIMARY KEY,
    Nama_Usaha VARCHAR(100) NOT NULL,
    Izin_Usaha VARCHAR(10),
    tahun_berdiri INT,
    omzet_tahunan DECIMAL(15, 2),
    Jenis_Kerajinan VARCHAR(50),
    Area_Layanan VARCHAR(50)
);
CREATE TABLE UMKM_Pertanian (
    ID_UMKM VARCHAR(8) PRIMARY KEY,
    Nama_Usaha VARCHAR(100) NOT NULL,
    Izin_Usaha VARCHAR(10),
    tahun_berdiri INT,
    omzet_tahunan DECIMAL(15, 2),
    Metode_Pertanian VARCHAR(50),
    Luas_Lahan DECIMAL(5, 2)
);
CREATE TABLE UMKM_Kuliner (
    ID_UMKM VARCHAR(8) PRIMARY KEY,
    Nama_Usaha VARCHAR(100) NOT NULL,
    Izin_Usaha VARCHAR(10),
    tahun_berdiri INT,
    omzet_tahunan DECIMAL(15, 2),
    Sertifikasi_Halal VARCHAR(10)
);
CREATE TABLE UMKM_Jasa (
    ID_UMKM VARCHAR(9) PRIMARY KEY,
    Nama_Usaha VARCHAR(100) NOT NULL,
    Izin_Usaha VARCHAR(10),
    tahun_berdiri INT,
    omzet_tahunan DECIMAL(15, 2),
    Jenis_Layanan VARCHAR(50),
    Sistem_Harga VARCHAR(50)
);
INSERT INTO Asosiasi VALUES ('88122435','Mitra Kawan Usaha','Pertanian',2015);
INSERT INTO Asosiasi VALUES ('88122927','Sinergi Nusantara','Kuliner',2013);
INSERT INTO Asosiasi VALUES ('88122421','UMKM Connect Indonesia','Kerajinan',2000);
INSERT INTO Asosiasi VALUES ('88122222','Agro Lestari Nusantara','Jasa',2004);
INSERT INTO Asosiasi VALUES ('88122654','Jala Rasa','Kuliner',2014);
INSERT INTO Laporan_Keuangan (ID_Laporan, Bulan, Tahun, Pemasukan, Pengeluaran)
VALUES ('1191234', 'Januari', 2000, 3000000.00, 1000000.00);

INSERT INTO Laporan_Keuangan (ID_Laporan, Bulan, Tahun, Pemasukan, Pengeluaran)
VALUES ('1195432', 'Februari', 2012, 2000000.00, 1500000.00);

INSERT INTO Laporan_Keuangan (ID_Laporan, Bulan, Tahun, Pemasukan, Pengeluaran)
VALUES ('1197648', 'Maret', 2014, 100000000.00, 85000000.00);

INSERT INTO Laporan_Keuangan (ID_Laporan, Bulan, Tahun, Pemasukan, Pengeluaran)
VALUES ('1199806', 'April', 2019, 345000000.00, 300000000.00);

INSERT INTO Laporan_Keuangan (ID_Laporan, Bulan, Tahun, Pemasukan, Pengeluaran)
VALUES ('1195755', 'Mei', 2023, 22000000.00, 19000000.00);
INSERT INTO Produk (ID_Produk, Nama_Produk, Harga, Stok, Kategori)
VALUES ('2234765', 'Bibit', 15000.00, 3000, 'Pertanian');

INSERT INTO Produk (ID_Produk, Nama_Produk, Harga, Stok, Kategori)
VALUES ('2234755', 'Pupuk', 7000.00, 120, 'Pertanian');

INSERT INTO Produk (ID_Produk, Nama_Produk, Harga, Stok, Kategori)
VALUES ('2234356', 'Garam', 5000.00, 90, 'Kuliner');

INSERT INTO Produk (ID_Produk, Nama_Produk, Harga, Stok, Kategori)
VALUES ('2234975', 'Cincin', 25000.00, 1223, 'Kerajinan');

INSERT INTO Produk (ID_Produk, Nama_Produk, Harga, Stok, Kategori)
VALUES ('2234977', 'Kalung', 50000.00, 520, 'Kerajinan');

INSERT INTO Produk (ID_Produk, Nama_Produk, Harga, Stok, Kategori)
VALUES ('2234235', 'Fotokopi', 2000.00, 820, 'Jasa');

INSERT INTO Produk (ID_Produk, Nama_Produk, Harga, Stok, Kategori)
VALUES ('2234679', 'Kopi', 12000.00, 20, 'Kuliner');
INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah) VALUES
('7735786', '2234765', 3),
('7735786', '2234755', 1),
('7735123', '2234356', 4),
('7735321', '2234975', 1),
('7735321', '2234977', 1),
('7735345', '2234235', 2),
('7735643', '2234679', 3);
INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah)
VALUES ('7735786', '2234765', 3);

INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah)
VALUES ('7735786', '2234755', 1);

INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah)
VALUES ('7735123', '2234356', 4);

INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah)
VALUES ('7735321', '2234975', 1);

INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah)
VALUES ('7735321', '2234977', 1);

INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah)
VALUES ('7735345', '2234235', 2);

INSERT INTO Detail_Transaksi (ID_Transaksi, ID_Produk, Jumlah)
VALUES ('7735643', '2234679', 3);
INSERT INTO Penduduk_Desa (NIK, Nama, Alamat, Tanggal_Lahir, Jenis_Kelamin)
VALUES ('3326160101810021', 'Tasdik Prakasa', 'Jln. Dr. Junjunan No. 763, Malang 67640, Banten', TO_DATE('1999-12-03','YYYY-MM-DD'), 'Laki-laki');

INSERT INTO Penduduk_Desa (NIK, Nama, Alamat, Tanggal_Lahir, Jenis_Kelamin)
VALUES ('3326164107570382', 'Siti Pudjiastuti', 'Jl. Otto No. 692, Ternate 38791, Banten', TO_DATE('2000-01-01','YYYY-MM-DD'), 'Perempuan');

INSERT INTO Penduduk_Desa (NIK, Nama, Alamat, Tanggal_Lahir, Jenis_Kelamin)
VALUES ('3326164511690002', 'Cinta Laksmiwati', 'Jl. Baiduri No. 683, Sibolga 35695, Aceh', TO_DATE('1899-03-02','YYYY-MM-DD'), 'Perempuan');

INSERT INTO Penduduk_Desa (NIK, Nama, Alamat, Tanggal_Lahir, Jenis_Kelamin)
VALUES ('3326161509700004', 'Padma Yuniar', 'Psr. Kebonjati No. 62, Pasuruan 73438, Bengkulu', TO_DATE('2001-04-01','YYYY-MM-DD'), 'Perempuan');

INSERT INTO Penduduk_Desa (NIK, Nama, Alamat, Tanggal_Lahir, Jenis_Kelamin)
VALUES ('3326161808790021', 'Wulan Widiastuti', 'Ds. Baja No. 125, Batu 90751, Aceh', TO_DATE('1999-12-03','YYYY-MM-DD'), 'Perempuan');
INSERT INTO Pembeli_Luar (ID_Pembeli, Nama_Pembeli)
VALUES (7066003, 'William Brasta');

INSERT INTO Pembeli_Luar (ID_Pembeli, Nama_Pembeli)
VALUES (7066009, 'Rina Albert');

INSERT INTO Pembeli_Luar (ID_Pembeli, Nama_Pembeli)
VALUES (7066007, 'Budi Santoso');

INSERT INTO Pembeli_Luar (ID_Pembeli, Nama_Pembeli)
VALUES (7066099, 'Siti Aminah');

INSERT INTO Pembeli_Luar (ID_Pembeli, Nama_Pembeli)
VALUES (7066005, 'Joko Priyono');
INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066003, '081234567890');

INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066003, '081456789013');

INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066009, '082198765432');

INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066007, '081345678901');

INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066007, '082178934567');

INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066099, '81567890123');

INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066005, '82234567891');

INSERT INTO NoHP_Pembeli_Luar (ID_Pembeli, No_HP)
VALUES (7066005, '81367890457');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326160101810021', '0838555041');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326160101810021', '08785555187');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326164107570382', '0838555666');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326164511690002', '08628785555');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326164511690002', '0878555579');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326161509700004', '0878555341');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326161509700004', '0896555555');
INSERT INTO NoHP_Penduduk_Desa (NIK, NoHP) VALUES ('3326161808790021', '082899555020');
INSERT INTO Kepemilikan_UMKM (NIK, ID_UMKM, Presentase_Kepemilikan, Status_Kepemilikan, Tgl_Mulai)
VALUES ('3326160101810021', '7971101', 40.00, 'Kepemilikan bersama', TO_DATE('2000-12-07','YYYY-MM-DD'));

INSERT INTO Kepemilikan_UMKM (NIK, ID_UMKM, Presentase_Kepemilikan, Status_Kepemilikan, Tgl_Mulai)
VALUES ('3326164107570382', '7971293', 75.00, 'Kepemilikan bersama', TO_DATE('2012-04-02','YYYY-MM-DD'));

INSERT INTO Kepemilikan_UMKM (NIK, ID_UMKM, Presentase_Kepemilikan, Status_Kepemilikan, Tgl_Mulai)
VALUES ('3326164511690002', '7971213', 100.00, 'Pemilik Utama', TO_DATE('2015-05-12','YYYY-MM-DD'));

INSERT INTO Kepemilikan_UMKM (NIK, ID_UMKM, Presentase_Kepemilikan, Status_Kepemilikan, Tgl_Mulai)
VALUES ('3326161509700004', '7971104', 80.00, 'Kepemilikan bersama', TO_DATE('2014-08-04','YYYY-MM-DD'));

INSERT INTO Kepemilikan_UMKM (NIK, ID_UMKM, Presentase_Kepemilikan, Status_Kepemilikan, Tgl_Mulai)
VALUES ('3326161808790021', '7971109', 100.00, 'Pemilik Utama', TO_DATE('2025-07-09','YYYY-MM-DD'));
INSERT INTO Program_Pelatihan (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Topik, ID_UMKM)
VALUES ('5051222', 'Pelatihan Service', TO_DATE('2025-01-01','YYYY-MM-DD'), TO_DATE('2025-07-01','YYYY-MM-DD'), 'Perawatan mesin motor', '7971101');

INSERT INTO Program_Pelatihan (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Topik, ID_UMKM)
VALUES ('5051999', 'Pelatihan Membuat Pupuk', TO_DATE('2025-01-02','YYYY-MM-DD'), TO_DATE('2025-01-04','YYYY-MM-DD'), 'Pembuatan pupuk kompos', '7971102');

INSERT INTO Program_Pelatihan (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Topik, ID_UMKM)
VALUES ('5051111', 'Pelatihan Design Kreatif', TO_DATE('2025-01-05','YYYY-MM-DD'), TO_DATE('2025-02-08','YYYY-MM-DD'), 'Pembuatan design agar menarik', '7971103');

INSERT INTO Program_Pelatihan (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Topik, ID_UMKM)
VALUES ('5051109', 'Pelatihan Mengemas Produk', TO_DATE('2025-01-10','YYYY-MM-DD'), TO_DATE('2025-01-11','YYYY-MM-DD'), 'Pengemasan yang inovatif', '7971104');

INSERT INTO Program_Pelatihan (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Topik, ID_UMKM)
VALUES ('5052004', 'Pelatihan Public Speaking', TO_DATE('2025-01-21','YYYY-MM-DD'), TO_DATE('2025-02-22','YYYY-MM-DD'), 'Presentasi yang persuasif', '7971109');
INSERT INTO Program_Mentoring (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Materi, ID_UMKM)
VALUES ('5051344', 'Mentoring Pertanian', TO_DATE('2023-03-01','YYYY-MM-DD'), TO_DATE('2023-04-01','YYYY-MM-DD'), 'Sistem Pertanian', '7971111');

INSERT INTO Program_Mentoring (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Materi, ID_UMKM)
VALUES ('5051822', 'Mentoring Kuliner', TO_DATE('2023-05-12','YYYY-MM-DD'), TO_DATE('2023-06-12','YYYY-MM-DD'), 'Proses Produksi', '7971112');

INSERT INTO Program_Mentoring (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Materi, ID_UMKM)
VALUES ('5051199', 'Mentoring Jasa', TO_DATE('2023-05-07','YYYY-MM-DD'), TO_DATE('2023-06-07','YYYY-MM-DD'), 'Pemasaran Digital', '7971113');

INSERT INTO Program_Mentoring (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Materi, ID_UMKM)
VALUES ('5051011', 'Mentoring Kerajinan', TO_DATE('2024-02-29','YYYY-MM-DD'), TO_DATE('2024-02-29','YYYY-MM-DD'), 'Bahan baku kerajinan', '7971114');

INSERT INTO Program_Mentoring (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Materi, ID_UMKM)
VALUES ('5051100', 'Mentoring Laporan', TO_DATE('2025-10-29','YYYY-MM-DD'), TO_DATE('2025-11-29','YYYY-MM-DD'), 'Membuat Laporan Keuangan', '7971119');
INSERT INTO Program_Workshop (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Sumber_Dana, Jumlah_Dana, ID_UMKM)
VALUES ('5051346', 'Workshop Digital UMKM', TO_DATE('2020-01-01','YYYY-MM-DD'), TO_DATE('2020-01-30','YYYY-MM-DD'), 'Dana Desa', 500000.00, '7971291');

INSERT INTO Program_Workshop (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Sumber_Dana, Jumlah_Dana, ID_UMKM)
VALUES ('5051827', 'Workshop Pemasaran Online', TO_DATE('2021-01-03','YYYY-MM-DD'), TO_DATE('2021-02-03','YYYY-MM-DD'), 'Dinas Perdagangan', 540000.00, '7971292');

INSERT INTO Program_Workshop (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Sumber_Dana, Jumlah_Dana, ID_UMKM)
VALUES ('5051192', 'Workshop Keuangan UMKM', TO_DATE('2022-05-23','YYYY-MM-DD'), TO_DATE('2022-06-04','YYYY-MM-DD'), 'Bank BRI', 1000000.00, '7971293');

INSERT INTO Program_Workshop (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Sumber_Dana, Jumlah_Dana, ID_UMKM)
VALUES ('5051018', 'Workshop Kemasan Produk', TO_DATE('2023-12-03','YYYY-MM-DD'), TO_DATE('2024-01-04','YYYY-MM-DD'), 'Yayasan XYZ', 300000.00, '7971294');

INSERT INTO Program_Workshop (ID_Program, Nama_Program, Tanggal_Mulai, Tanggal_Selesai, Sumber_Dana, Jumlah_Dana, ID_UMKM)
VALUES ('5051102', 'Workshop Fotografi Produk', TO_DATE('2024-09-05','YYYY-MM-DD'), TO_DATE('2024-09-29','YYYY-MM-DD'), 'Bank BNI', 1500000.00, '7971299');
INSERT INTO UMKM_Kerajinan (ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Kerajinan, Area_Layanan)
VALUES ('7971101', 'Batik Tulis Sari Bumi', 'Tidak', 1999, 45000000.00, 'Batik Tulis', 'Lokal');

INSERT INTO UMKM_Kerajinan (ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Kerajinan, Area_Layanan)
VALUES ('7971102', 'Rotan abstrak', 'Ya', 2000, 37190000.00, 'Anyaman Bambu', 'Nasional');

INSERT INTO UMKM_Kerajinan (ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Kerajinan, Area_Layanan)
VALUES ('7971103', 'Mebel Ukir Mawar', 'Ya', 2010, 82800000.00, 'Mengukir', 'Lokal');

INSERT INTO UMKM_Kerajinan (ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Kerajinan, Area_Layanan)
VALUES ('7971104', 'Souvenir Kayu Indah', 'Ya', 2014, 90000000.00, 'Mengukir', 'Nasional');

INSERT INTO UMKM_Kerajinan (ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Kerajinan, Area_Layanan)
VALUES ('7971109', 'Anyaman Bambu Asri', 'Ya', 2025, 38000000.00, 'Anyaman Bambu', 'Regional');
INSERT INTO UMKM_Pertanian 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Metode_Pertanian, Luas_Lahan)
VALUES ('7971111', 'Tani Organik Subur', 'Ya', 1988, 23000000.00, 'Hidroponik', 2.00);

INSERT INTO UMKM_Pertanian 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Metode_Pertanian, Luas_Lahan)
VALUES ('7971112', 'Madu Hutan Asri', 'Ya', 1990, 45000000.00, 'Tradisional', 9.00);

INSERT INTO UMKM_Pertanian 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Metode_Pertanian, Luas_Lahan)
VALUES ('7971113', 'Eatawa Farm Bumikarya', 'Tidak', 2000, 53000000.00, 'Peternakan Etawa', 3.00);

INSERT INTO UMKM_Pertanian 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Metode_Pertanian, Luas_Lahan)
VALUES ('7971114', 'Sawah Hijau Lestari', 'Ya', 2001, 58000000.00, 'Padi Organik', 0.50);

INSERT INTO UMKM_Pertanian 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Metode_Pertanian, Luas_Lahan)
VALUES ('7971119', 'Hortikultura Mandiri', 'Tidak', 2005, 21000000.00, 'Greenhouse', 5.00);
INSERT INTO UMKM_Kuliner 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Sertifikasi_Halal)
VALUES ('7971211', 'Dodol Khas Garut', 'Ya', 2010, 75000000.00, 'Ya');

INSERT INTO UMKM_Kuliner 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Sertifikasi_Halal)
VALUES ('7971212', 'Kopi Arabica SumSel', 'Ya', 2017, 52500000.00, 'Ya');

INSERT INTO UMKM_Kuliner 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Sertifikasi_Halal)
VALUES ('7971213', 'Sate Padang Mas Jo', 'Ya', 2015, 98000000.00, 'Tidak');

INSERT INTO UMKM_Kuliner 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Sertifikasi_Halal)
VALUES ('7971214', 'Dodol Mangga Indah', 'Ya', 2018, 44800000.00, 'Ya');

INSERT INTO UMKM_Kuliner 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Sertifikasi_Halal)
VALUES ('7971219', 'Roti Babi Makmur', 'Ya', 2021, 62300000.00, 'Tidak');
INSERT INTO UMKM_Jasa 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Layanan, Sistem_Harga)
VALUES ('7971291', 'Servis Elektronik Jaya', 'Tidak', 1999, 67200000.00, 'Servis Elektronik', 'Per unit');

INSERT INTO UMKM_Jasa 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Layanan, Sistem_Harga)
VALUES ('7971292', 'Jahit Indah', 'Ya', 2003, 56900000.00, 'Penjahitan', 'Per potong');

INSERT INTO UMKM_Jasa 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Layanan, Sistem_Harga)
VALUES ('7971293', 'Laundry Bersih', 'Ya', 2012, 93500000.00, 'Laundry', 'Per Kg');

INSERT INTO UMKM_Jasa 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Layanan, Sistem_Harga)
VALUES ('7971294', 'Bordir Cantik', 'Ya', 2018, 47600000.00, 'Bordir', 'Per Desain');

INSERT INTO UMKM_Jasa 
(ID_UMKM, Nama_Usaha, Izin_Usaha, tahun_berdiri, omzet_tahunan, Jenis_Layanan, Sistem_Harga)
VALUES ('7971299', 'Fotografi Senja', 'Ya', 2024, 35700000.00, 'Fotografi', 'Per Paket');
