
--
-- Table structure for table `asosiasi`
--

DROP TABLE IF EXISTS `asosiasi`;
CREATE TABLE `asosiasi` (
  `ID_Asosiasi` char(7) NOT NULL,
  `Nama_Asosiasi` varchar(30) NOT NULL,
  `Bidang_Usaha` varchar(30) NOT NULL,
  `Tahun_Dibentuk` smallint NOT NULL,
  PRIMARY KEY (`ID_Asosiasi`)
);


INSERT INTO `asosiasi` VALUES ('8122222','Agro Lestari Nusantara','Jasa',2004),('8122421','UMKM Connect Indonesia','Kerajinan',2000),('8122435','Mitra Kawan Usaha','Pertanian',2015),('8122654','Jala Rasa','Kuliner',2014),('8122927','Sinergi Nusantara','Kuliner',2013);

DROP TABLE IF EXISTS `detail_transaksi`;
CREATE TABLE `detail_transaksi` (
  `Jumlah` int NOT NULL,
  `Metode_Pembayaran` varchar(15) NOT NULL,
  `Transaksi_ID_Transaksi` char(7) NOT NULL,
  `Produk_ID_Produk` char(7) NOT NULL,
  PRIMARY KEY (`Transaksi_ID_Transaksi`,`Produk_ID_Produk`),
  KEY `Produk_ID_Produk` (`Produk_ID_Produk`)
);


INSERT INTO `detail_transaksi` VALUES (1,'Transfer','7735123','2234975'),(10,'Cash','7735321','2234235'),(3,'Transfer','7735345','2234679'),(2,'Cash','7735786','2234356'),(5,'Cash','7735786','2234765');

--
-- Table structure for table `jasa`
--

DROP TABLE IF EXISTS `jasa`;
CREATE TABLE `jasa` (
  `ID_UMKM` varchar(7) NOT NULL,
  `Jenis_Layanan` varchar(100) NOT NULL,
  `Sistem_Harga` varchar(100) NOT NULL,
  PRIMARY KEY (`ID_UMKM`)
);

INSERT INTO `jasa` VALUES ('7971291','Servis Elektronik','Per unit'),('7971292','Penjahitan','Per potong'),('7971293','Laundry','Per Kg'),('7971294','Bordir','Per Desain'),('7971299','Fotografi','Per Paket');




DROP TABLE IF EXISTS `keanggotaan_umkm`;

CREATE TABLE `keanggotaan_umkm` (
  `ID_UMKM` varchar(7) NOT NULL,
  `ID_Asosiasi` char(7) NOT NULL,
  PRIMARY KEY (`ID_UMKM`,`ID_Asosiasi`),
  KEY `ID_Asosiasi` (`ID_Asosiasi`)
);

INSERT INTO `keanggotaan_umkm` VALUES ('7971102','8122222'),('7971101','8122421'),('7971102','8122435');

--
-- Table structure for table `kepemilikan_umkm`
--

DROP TABLE IF EXISTS `kepemilikan_umkm`;
CREATE TABLE `kepemilikan_umkm` (
  `Penduduk_Desa_NIK` varchar(16) NOT NULL,
  `UMKM_ID_UMKM` char(7) NOT NULL,
  `Persentase_Kepemilikan` decimal(5,2) NOT NULL,
  `Status_Kepemilikan` varchar(50) NOT NULL,
  `Tgl_Mulai` date NOT NULL,
  PRIMARY KEY (`Penduduk_Desa_NIK`,`UMKM_ID_UMKM`),
  KEY `UMKM_ID_UMKM` (`UMKM_ID_UMKM`)
);

INSERT INTO `kepemilikan_umkm` VALUES ('3326160101810021','7971101',40.00,'Kepemilikan bersama','2000-12-07'),('3326160101810021','7971213',90.00,'Kepemilikan bersama','2000-12-07'),('3326161509700004','7971104',80.00,'Kepemilikan bersama','2014-08-04'),('3326161808790021','7971109',100.00,'Pemilik Utama','2025-07-09'),('3326164107570382','7971293',75.00,'Kepemilikan bersama','2012-04-02'),('3326164511690002','7971213',100.00,'Pemilik Utama','2015-05-12');

DROP TABLE IF EXISTS `kerajinan`;
CREATE TABLE `kerajinan` (
  `ID_UMKM` varchar(7) NOT NULL,
  `Jenis_Kerajinan` varchar(100) NOT NULL,
  `Area_Layanan` varchar(100) NOT NULL,
  PRIMARY KEY (`ID_UMKM`)
);


--
-- Dumping data for table `kerajinan`
--


INSERT INTO `kerajinan` VALUES ('7971101','Batik Tulis','Lokal'),('7971102','Anyaman Bambu','Nasional'),('7971103','Mengukir','Lokal'),('7971104','Mengukir','Nasional'),('7971109','Anyaman Bambu','Regional');

--
-- Table structure for table `kuliner`
--

DROP TABLE IF EXISTS `kuliner`;

CREATE TABLE `kuliner` (
  `ID_UMKM` varchar(7) NOT NULL,
  `Sertifikasi_Halal` varchar(5) NOT NULL,
  PRIMARY KEY (`ID_UMKM`)
);

--
-- Dumping data for table `kuliner`
--

INSERT INTO Kuliner (ID_UMKM, Sertifikasi_Halal)
VALUES
('7971211', 'Ya'),
('7971212', 'Ya'),
('7971213', 'Tidak'),
('7971214', 'Ya'),
('7971219', 'Tidak');

--
-- Table structure for table `laporan_keuangan`
--

DROP TABLE IF EXISTS `laporan_keuangan`;
CREATE TABLE `laporan_keuangan` (
  `ID_Laporan` char(7) NOT NULL,
  `Bulan` varchar(8) NOT NULL,
  `Tahun` smallint NOT NULL,
  `Pemasukan` decimal(15,2) NOT NULL,
  `Pengeluaran` decimal(15,2) NOT NULL,
  `UMKM_ID_UMKM` char(7) NOT NULL,
  PRIMARY KEY (`ID_Laporan`),
  KEY `UMKM_ID_UMKM` (`UMKM_ID_UMKM`)
);


--
-- Dumping data for table `laporan_keuangan`
--

INSERT INTO `laporan_keuangan` VALUES ('1191234','Januari',2000,3000000.00,1000000.00,'7971101'),('1195432','Februari',2012,2000000.00,1500000.00,'7971111'),('1195755','Mei',2023,22000000.00,19000000.00,'7971292'),('1197648','Maret',2014,100000000.00,85000000.00,'7971211'),('1199806','April',2019,345000000.00,300000000.00,'7971291');

--
-- Table structure for table `mentoring`
--

DROP TABLE IF EXISTS `mentoring`;
CREATE TABLE `mentoring` (
  `ID_Program` char(7) NOT NULL,
  `Materi` varchar(50) NOT NULL,
  `pendamping` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID_Program`)
);

--
-- Dumping data for table `mentoring`
--

LOCK TABLES `mentoring` WRITE;
INSERT INTO `mentoring` VALUES ('5051011','Bahan baku kerajinan','Dehar Santoso'),('5051100','Membuat Laporan keuangan','Devano Pujiyanto'),('5051199','Pemasaran Digital','Hafid Wijaya'),('5051344','Sistem Pertanian','Dinda Saswita'),('5051822','Proses Produksi','Mahes Wijaksono');
UNLOCK TABLES;

--
-- Table structure for table `nohp_pembeli_luar`
--

DROP TABLE IF EXISTS `nohp_pembeli_luar`;
CREATE TABLE `nohp_pembeli_luar` (
  `No_HP` varchar(15) NOT NULL,
  `Pembeli_Luar_ID_Pembeli` char(7) NOT NULL,
  PRIMARY KEY (`No_HP`,`Pembeli_Luar_ID_Pembeli`),
  KEY `Pembeli_Luar_ID_Pembeli` (`Pembeli_Luar_ID_Pembeli`)
);

--
-- Dumping data for table `nohp_pembeli_luar`
--

LOCK TABLES `nohp_pembeli_luar` WRITE;
INSERT INTO `nohp_pembeli_luar` VALUES ('081234567890','7066003'),('081456789012','7066003'),('081367890456','7066005'),('082234567891','7066005'),('081345678901','7066007'),('082178934567','7066007'),('082198765432','7066009'),('081567890123','7066099');
UNLOCK TABLES;

--
-- Table structure for table `nohp_penduduk_desa`
--

DROP TABLE IF EXISTS `nohp_penduduk_desa`;
CREATE TABLE `nohp_penduduk_desa` (
  `No_HP` varchar(15) NOT NULL,
  `Penduduk_Desa_NIK` varchar(16) NOT NULL,
  PRIMARY KEY (`No_HP`,`Penduduk_Desa_NIK`),
  KEY `Penduduk_Desa_NIK` (`Penduduk_Desa_NIK`)
);

--
-- Dumping data for table `nohp_penduduk_desa`
--

INSERT INTO `nohp_penduduk_desa` VALUES ('0838555041','3326160101810021'),('0878555187','3326160101810021'),('0878555341','3326161509700004'),('0896555555','3326161509700004'),('082899555020','3326161808790021'),('0838555666','3326164107570382'),('08627858555','3326164511690002'),('0878555579','3326164511690002');

--
-- Table structure for table `pelatihan`
--

DROP TABLE IF EXISTS `pelatihan`;
CREATE TABLE `pelatihan` (
  `ID_Program` char(7) NOT NULL,
  `Topik` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_Program`)
);

--
-- Dumping data for table `pelatihan`
--

INSERT INTO `pelatihan` VALUES ('5051109','Pengemasan yang inovatif'),('5051111','Pembuatan design agar menarik'),('5051222','Perawatan mesin motor'),('5051999','Pembuatan pupuk kompos'),('5052004','Presentasi yang persuasif');

--
-- Table structure for table `pembeli_luar`
--

DROP TABLE IF EXISTS `pembeli_luar`;
CREATE TABLE `pembeli_luar` (
  `ID_Pembeli` char(7) NOT NULL,
  `Nama_Pembeli` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_Pembeli`)
);

--
-- Dumping data for table `pembeli_luar`
--

INSERT INTO `pembeli_luar` VALUES ('7066003','William Brasta'),('7066005','Joko Priyono'),('7066007','Budi Santoso'),('7066009','Rina Albert'),('7066099','Siti Aminah');

--
-- Table structure for table `pendampingan_umkm`
--

DROP TABLE IF EXISTS `pendampingan_umkm`;
CREATE TABLE `pendampingan_umkm` (
  `ID_Program` char(7) NOT NULL,
  `ID_UMKM` varchar(7) NOT NULL,
  PRIMARY KEY (`ID_UMKM`,`ID_Program`),
  KEY `ID_Program` (`ID_Program`)
);

--
-- Dumping data for table `pendampingan_umkm`
--

INSERT INTO `pendampingan_umkm` VALUES ('5051011','7971101'),('5051018','7971103'),('5051109','7971109');

--
-- Table structure for table `penduduk_desa`
--

DROP TABLE IF EXISTS `penduduk_desa`;
CREATE TABLE `penduduk_desa` (
  `NIK` varchar(16) NOT NULL,
  `Nama` varchar(50) NOT NULL,
  `Alamat` varchar(50) NOT NULL,
  `Tanggal_Lahir` date NOT NULL,
  `Jenis_Kelamin` varchar(9) NOT NULL,
  PRIMARY KEY (`NIK`)
);
--
-- Dumping data for table `penduduk_desa`
--

INSERT INTO `penduduk_desa` VALUES ('3326160101810021','Tasdik Prakasa','Jln. Dr. Junjunan No. 763, Malang 67640, Banten','1999-12-03','Laki-laki'),('3326161509700004','Padma Yuniar','Psr. Kebonjati No. 62, Pasuruan 73438, Bengkulu','2001-01-04','Perempuan'),('3326161808790021','Wulan Widiastuti','Ds. Baja No. 125, Batu 90751, Aceh','1999-03-12','Perempuan'),('3326164107570382','Siti Pudjiastuti','Kl. Otto No. 692, Ternate 38791, Banten','2000-01-01','Perempuan'),('3326164511690002','Cinta Laksmilawati','Kl. Baiduri No. 683, Sibolga 35695, Aceh','1899-02-03','Perempuan');

--
-- Table structure for table `pertanian`
--

DROP TABLE IF EXISTS `pertanian`;
CREATE TABLE `pertanian` (
  `ID_UMKM` varchar(7) NOT NULL,
  `Metode_Pertanian` varchar(100) NOT NULL,
  `Luas_Lahan` decimal(10,2) NOT NULL,
  PRIMARY KEY (`ID_UMKM`)
);

--
-- Dumping data for table `pertanian`
--

INSERT INTO `pertanian` VALUES ('7971111','Hidroponik',2.00),('7971112','Tradisional',9.00),('7971113','Peternakan Etawa',3.00),('7971114','Padi Organik',0.50),('7971119','Greenhouse',5.00);

--
-- Table structure for table `produk`
--

DROP TABLE IF EXISTS `produk`;
CREATE TABLE `produk` (
  `ID_Produk` char(7) NOT NULL,
  `Nama_Produk` varchar(30) NOT NULL,
  `Harga` decimal(10,2) NOT NULL,
  `Stok` int NOT NULL,
  `Kategori` varchar(10) NOT NULL,
  `UMKM_ID_UMKM` char(7) NOT NULL,
  PRIMARY KEY (`ID_Produk`),
  KEY `UMKM_ID_UMKM` (`UMKM_ID_UMKM`)
);

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` VALUES ('2234235','Fotokopi',2000.00,820,'Jasa','7971299'),('2234356','Garam',5000.00,90,'Kuliner','7971213'),('2234679','Kopi',12000.00,20,'Kuliner','7971212'),('2234765','Bibit',15000.00,3000,'Pertanian','7971111'),('2234975','Cincin',25000.00,1223,'Kerajinan','7971109');

--
-- Table structure for table `program_pendampingan`
--

DROP TABLE IF EXISTS `program_pendampingan`;
CREATE TABLE `program_pendampingan` (
  `ID_Program` char(7) NOT NULL,
  `Nama_Program` varchar(30) NOT NULL,
  `Tanggal_Mulai` date NOT NULL,
  `Tanggal_Selesai` date NOT NULL,
  PRIMARY KEY (`ID_Program`)
);

--
-- Dumping data for table `program_pendampingan`
--

INSERT INTO `program_pendampingan` VALUES ('5051011','Mentoring Kerajinan','2024-02-29','2024-02-29'),('5051018','Workshop Kemasan Produk','2023-12-03','2023-01-04'),('5051100','Mentoring Laporan','2025-10-29','2025-11-29'),('5051102','Workshop Fotografi Produk','2024-09-05','2024-09-29'),('5051109','Pelatihan Mengemas Produk','2025-01-10','2025-01-11'),('5051111','Pelatihan design Kreatif','2025-01-05','2025-01-08'),('5051192','Workshop Keuangan UMKM','2022-05-23','2022-06-04'),('5051199','Mentoring Jasa','2023-07-05','2023-07-06'),('5051222','Pelatihan Service','2025-01-01','2025-07-01'),('5051344','Mentoring Pertanian','2023-01-03','2023-01-04'),('5051346','Workshop Digital UMKM','2020-01-01','2020-01-30'),('5051822','Mentoring Kuliner','2023-12-05','2023-12-06'),('5051827','Workshop Pemasaran Online','2021-01-03','2021-02-03'),('5051999','Pelatihan Membuat Pupuk','2025-01-02','2025-01-04'),('5052004','Pelatihan Public Speaking','2025-01-21','2025-02-22');

--
-- Table structure for table `transaksi`
--

DROP TABLE IF EXISTS `transaksi`;
CREATE TABLE `transaksi` (
  `ID_Transaksi` char(7) NOT NULL,
  `tanggal` date NOT NULL,
  `tot_harga` int NOT NULL,
  `UMKM_ID_UMKM` char(7) NOT NULL,
  `Pembeli_Luar_ID` char(7) DEFAULT NULL,
  `Penduduk_Desa_NIK` varchar(16) DEFAULT NULL,
  PRIMARY KEY (`ID_Transaksi`),
  KEY `Penduduk_Desa_NIK` (`Penduduk_Desa_NIK`),
  KEY `UMKM_ID_UMKM` (`UMKM_ID_UMKM`),
  KEY `Pembeli_Luar_ID` (`Pembeli_Luar_ID`)
);

--
-- Dumping data for table `transaksi`
--
INSERT INTO `transaksi` VALUES ('7735123','2025-02-02',20000,'7971213','7066003',NULL),('7735321','2025-03-02',75000,'7971104',NULL,'3326164107570382'),('7735345','2025-04-19',4000,'7971299','7066007',NULL),('7735643','2025-12-20',36000,'7971212','7066009',NULL),('7735786','2025-02-01',52000,'7971111',NULL,'3326160101810021');

--
-- Table structure for table `umkm`
--

DROP TABLE IF EXISTS `umkm`;
CREATE TABLE `umkm` (
  `ID_UMKM` varchar(7) NOT NULL,
  `Nama_Usaha` varchar(50) NOT NULL,
  `Izin_Usaha` varchar(5) NOT NULL,
  `Tahun_Berdiri` year NOT NULL,
  `Omzet_Tahunan` decimal(15,2) NOT NULL,
  `Kategori` varchar(10) NOT NULL,
  PRIMARY KEY (`ID_UMKM`)
);
--
-- Dumping data for table `umkm`
--

INSERT INTO `umkm` VALUES ('7971101','Batik Tulis Sari Bumi','Tidak',1999,45000000.00,'Kerajinan'),('7971102','Rotan Abstrak','Ya',2000,37190000.00,'Kerajinan'),('7971103','Mebel Ukir Mawar','Ya',2010,82800000.00,'Kerajinan'),('7971104','Souvenir Kayu Indah','Ya',2014,90000000.00,'Kerajinan'),('7971109','Anyaman Bambu Asri','Ya',2025,38000000.00,'Kerajinan'),('7971111','Tani Organik Subur','Ya',1988,23000000.00,'Pertanian'),('7971112','Madu Hutan Asri','Ya',1990,45000000.00,'Pertanian'),('7971113','Etawa Farm Bumikarya','Tidak',2000,53000000.00,'Pertanian'),('7971114','Sawah Hijau Lestari','Ya',2001,58000000.00,'Pertanian'),('7971119','Hortikultura Mandiri','Tidak',2005,21000000.00,'Pertanian'),('7971211','Dodol Khas Garut','Ya',2010,75000000.00,'Kuliner'),('7971212','Kopi Arabica SumSel','Ya',2017,52500000.00,'Kuliner'),('7971213','Sate Padang Mas Jo','Ya',2015,98000000.00,'Kuliner'),('7971214','Dodol Mangga Indah','Ya',2018,44800000.00,'Kuliner'),('7971219','Roti Babi Makmur','Ya',2021,62300000.00,'Kuliner'),('7971291','Servis Elektronik Jaya','Tidak',1999,67200000.00,'Jasa'),('7971292','Jahit Indah','Ya',2003,56900000.00,'Jasa'),('7971293','Laundry Bersih','Ya',2012,93500000.00,'Jasa'),('7971294','Bordir Cantik','Ya',2018,47600000.00,'Jasa'),('7971299','Fotografi Senja','Ya',2024,35700000.00,'Jasa');

--
-- Table structure for table `workshop`
--

DROP TABLE IF EXISTS `workshop`;
CREATE TABLE `workshop` (
  `ID_Program` char(7) NOT NULL,
  `Sumber_dana` varchar(30) NOT NULL,
  `jumlah_dana` varchar(30) NOT NULL,
  PRIMARY KEY (`ID_Program`)
);

--
-- Dumping data for table `workshop`
--

INSERT INTO `workshop` VALUES ('5051018','Yayasan XYZ','300000.00'),('5051102','Bank BNI','1500000.00'),('5051192','Bank BRI','1000000.00'),('5051346','Dana Desa','500000.00'),('5051827','Dinas Perdagangan','540000.00');

