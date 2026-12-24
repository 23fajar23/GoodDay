-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: mutasi
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
INSERT INTO `announcements` VALUES (1,'Maintenance Fitur E-Wallet','.(b)PENGUMUMAN MAINTENANCE FITUR E-WALLET(/b)\n\nDengan hormat,\n\nKami informasikan bahwa saat ini fitur (b)E-Wallet sedang dalam proses pemeliharaan (maintenance)(/b) untuk meningkatkan kualitas layanan, stabilitas sistem, serta kenyamanan pengguna.\n\nSelama proses maintenance berlangsung, fitur E-Wallet untuk sementara waktu tidak dapat digunakan hingga proses pemeliharaan selesai.\n\nPerlu diketahui bahwa waktu penyelesaian maintenance belum dapat ditentukan. Kami akan memberikan informasi lebih lanjut apabila fitur sudah kembali tersedia dan dapat digunakan secara normal.\n\nMohon maaf atas ketidaknyamanan yang ditimbulkan. Terima kasih atas pengertian dan kesabaran Anda.','2026-12-22 10:50:28','aktif','2026-12-22 03:50:28','2026-12-22 03:53:26'),(2,'Monitoring Bank BCA, BRI, BNi & Mandiri Kini Telah Tersedia','.(b)PENGUMUMAN KETERSEDIAAN FITUR TRANSFER BANK(/b)\n\nDengan hormat,\n\nKami informasikan bahwa kini layanan transaksi melalui transfer bank telah tersedia dan dapat digunakan kembali.\n\nAdapun bank yang sudah mendukung layanan ini meliputi:\n\n1. (b)Bank BCA(/b)\n2. (b)Bank BRI(/b)\n3. (b)Bank BNI(/b)\n4. (b)Bank Mandiri(/b)\n\nPengguna kini dapat melakukan transaksi menggunakan rekening dari bank-bank tersebut melalui fitur yang telah disediakan pada sistem.\n\nKami mengimbau pengguna untuk memastikan kembali informasi rekening dan detail transaksi sebelum melakukan pembayaran guna menghindari kesalahan transaksi.\n\nTerima kasih atas kepercayaan dan dukungan Anda dalam menggunakan layanan kami.','2026-12-22 10:52:23','aktif','2026-12-22 03:52:23','2026-12-22 03:52:23'),(3,'PENINGKATAN KUALITAS LAYANAN','.(b)INFORMASI PENINGKATAN KUALITAS LAYANAN(/b)\n\nHalo Pengguna!\n\nKami senantiasa berkomitmen untuk memberikan pengalaman penggunaan layanan yang lebih baik, aman, dan nyaman.\n\nSaat ini kami terus melakukan optimalisasi dan peningkatan performa sistem secara berkala guna memastikan seluruh fitur dapat berjalan dengan baik dan memberikan pelayanan yang maksimal.\n\nTerima kasih atas kepercayaan dan dukungan Anda. Kami akan terus berupaya memberikan layanan terbaik bagi seluruh pengguna.','2026-12-22 14:07:58','aktif','2026-12-22 07:07:58','2026-12-22 07:07:58'),(4,'WASPADA PENCURIAN AKUN !!','.(b)PENTING! TETAP WASPADA DAN JAGA KEAMANAN AKUN ANDA(/b)\n\nHalo Pengguna!\n\nDemi menjaga keamanan dan kenyamanan dalam menggunakan layanan kami, kami mengimbau seluruh pengguna untuk selalu memperhatikan hal-hal berikut:\n\n1. Jangan pernah membagikan username dan password akun kepada siapa pun.\n2. Pastikan seluruh informasi transaksi telah sesuai sebelum melakukan konfirmasi.\n3. Jangan memberikan kode OTP atau informasi rahasia kepada pihak lain.\n4. Waspadai segala bentuk penipuan yang mengatasnamakan layanan kami.\n\nKeamanan akun dan transaksi merupakan tanggung jawab bersama. Tetap waspada dan selalu berhati-hati dalam bertransaksi.\n\nTerima kasih atas perhatian dan kerja sama Anda.','2026-12-22 14:22:43','aktif','2026-12-22 07:22:43','2026-12-22 07:22:43');
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autonotifs`
--

DROP TABLE IF EXISTS `autonotifs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autonotifs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kategori` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `otoritas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autonotifs`
--

LOCK TABLES `autonotifs` WRITE;
/*!40000 ALTER TABLE `autonotifs` DISABLE KEYS */;
INSERT INTO `autonotifs` VALUES (1,'admin@gmail.com','-','-','admin','admin','-','tidak_aktif',NULL,NULL),(2,'-','-','-','otp','admin','Pelanggan Yth,\n*(otp)* adalah kode konfirmasi Mutasi Rekening anda.\nOTP ini akan berlaku selama 30 menit ke depan.','aktif',NULL,NULL),(3,'-','-','-','register','admin','Pelanggan Yth,\nPendaftaran akun telah berhasil, dengan rincian\n\n   Nama : (name)\n   Nama Lengkap : (fullname)\n   Alamat : (alamat)\n   No HP : (no_hp)\n   Email : (email)\n\nTerimakasih telah menggunakan layanan kami.\nLakukan verifikasi akun anda dengan kode OTP yang telah kami kirimkan sebelumnya.\n\n*Catatan :* \nSeluruh data penting anda akan di enkripsi pada sistem kami, jadi ingat baik-baik data penting anda supaya tidak terjadi hal yang tidak diinginkan.','aktif',NULL,NULL),(4,'-','-','-','gagal_scrap','admin','Pelanggan Yth,\nSistem kami mendeteksi adanya kesalahan pada paket anda, dengan rincian\n\n   Service : (service)\n   Nama Paket : (nama_paket)\n   Jatuh Tempo : (expired)\n   Nomor rekening : (no_rekening)\n\nHarap segera melakukan pembaruan username dan password internet banking anda pada website kami untuk dapat tetap menikmati layanan ini.\nTerimakasih.','aktif',NULL,NULL),(5,'-','-','-','add_bank','admin','Pelanggan Yth,\nPembelian Paket telah berhasil, dengan rincian\n\n   Paket : (nama_paket)\n   Service : Bank (service)\n   Harga : Rp (harga)\n   Masa Aktif : (durasi) Hari\n   Jatuh Tempo : (expired)\n\nTerimakasih telah menggunakan layanan kami.\nSelamat menggunakan dan hubungi kami jika anda memiliki kendala.','aktif',NULL,NULL),(6,'-','-','-','paket_expired','admin','Pelanggan Yth,\n*Masa aktif paket anda telah habis*, dengan rincian \n\n   Paket : (nama_paket)\n   Service : Bank (service)\n   Harga : Rp (harga)\n   Masa Aktif : (durasi) Hari\n   Jatuh Tempo : (expired)\n\nTerimakasih telah menggunakan layanan kami.\nSilahkan lakukan perpanjangan dan hubungi kami jika anda memiliki kendala.','aktif',NULL,NULL),(7,'-','-','-','top_up','admin','Pelanggan Yth,\nPermintaan isi ulang saldo telah berhasil, dengan rincian\n\n   Nominal : Rp (nominal)\n   Nama Bank : (nama_rekening)\n   Bank Tujuan : (service)\n   Nomor Rekening : (no_rekening)\n   Jatuh Tempo : (expired)\n   Tagihan : Rp (tagihan)\n\nSilahkan lakukan pembayaran dan simpan bukti pembayaran telah berhasil.\nTerimakasih.','aktif',NULL,NULL),(8,'-','-','-','payment_success','admin','Pelanggan Yth,\nPembayaran sebesar Rp (tagihan) telah terkonfirmasi, dengan rincian\n\n   Nominal : Rp (nominal)\n   Nama Bank : (nama_rekening)\n   Bank Tujuan : (service)\n   Nomor Rekening : (no_rekening)\n   Terbayarkan : Rp (tagihan)\n\nTerimakasih telah menggunakan layanan kami. \nSelamat menggunakan dan hubungi kami jika anda memiliki kendala.','aktif',NULL,NULL),(9,'-','-','-','payment_failed','admin','Pelanggan Yth,\nPembayaran *Gagal*, dengan rincian\n\n   Nominal : Rp (nominal)\n   Nama Bank : (nama_rekening)\n   Bank Tujuan : (service)\n   Nomor Rekening : (no_rekening)\n   Jatuh Tempo : (expired)\n   Tagihan : Rp (tagihan) *(Kadaluarsa)* \n\nJika anda telah melakukan pembayaran harap hubungi kami.\nAbaikan pesan ini jika memang anda belum melakukan pembayaran.','aktif',NULL,NULL),(10,'-','-','-','paket_harian_delete','admin','Pelanggan Yth,\n*Paket Layanan Harian (nama_paket) dengan harga Rp (harga)*, saat ini *sudah tidak tersedia*, silahkan lakukan perpanjangan paket layanan anda.\nTerimakasih telah menggunakan layanan kami. \nSelamat menggunakan dan hubungi kami jika anda memiliki kendala.','aktif',NULL,NULL),(11,'-','-','-','paket_harian_saldo','admin','Pelanggan Yth,\nPerpanjangan Paket Layanan Harian *Gagal*, dengan rincian\n\n   Paket : (nama_paket)\n   Service : Bank (service)\n   Harga : Rp (harga)\n   Masa Aktif : (durasi) Hari\n   Jatuh Tempo : (expired)\n\nSilahkan lakukan isi ulang saldo untuk tetap dapat menikmati layanan ini.\nTerimakasih.','aktif',NULL,NULL),(12,'-','-','-','paket_harian_perpanjangan','admin','Pelanggan Yth,\nPerpanjangan Paket Layanan Harian *Berhasil*, dengan rincian\n\n   Paket : (nama_paket)\n   Service : Bank (service)\n   Harga : Rp (harga)\n   Masa Aktif : (durasi) Hari\n   Jatuh Tempo : (expired)\n\nTerimakasih telah menggunakan layanan kami. \nSelamat menggunakan dan hubungi kami jika anda memiliki kendala.','aktif',NULL,NULL),(13,'funzero23@gmail.com',NULL,NULL,'user','user','Telah terjadi transaksi sebesar Rp(nominal) di rekening (no_rekening) dengan jenis tansaksi (jenis_transaksi) pada tanggal (tgl_transaksi)','tidak_aktif','2026-12-22 03:11:00','2026-12-22 03:11:00'),(14,'rinaldiazhari01@gmail.com',NULL,NULL,'user','user','Telah terjadi transaksi sebesar Rp(nominal) di rekening (no_rekening) dengan jenis tansaksi (jenis_transaksi) pada tanggal (tgl_transaksi)','tidak_aktif','2026-12-22 03:24:38','2026-12-22 03:24:38'),(15,'hasannurdin@gmail.com',NULL,NULL,'user','user','Telah terjadi transaksi sebesar Rp(nominal) di rekening (no_rekening) dengan jenis tansaksi (jenis_transaksi) pada tanggal (tgl_transaksi)','tidak_aktif','2026-12-22 03:28:36','2026-12-22 03:28:36'),(16,'rafiaflah@gmail.com',NULL,NULL,'user','user','Telah terjadi transaksi sebesar Rp(nominal) di rekening (no_rekening) dengan jenis tansaksi (jenis_transaksi) pada tanggal (tgl_transaksi)','tidak_aktif','2026-12-22 03:29:51','2026-12-22 03:29:51'),(17,'hendriansyah@gmail.com',NULL,NULL,'user','user','Telah terjadi transaksi sebesar Rp(nominal) di rekening (no_rekening) dengan jenis tansaksi (jenis_transaksi) pada tanggal (tgl_transaksi)','tidak_aktif','2026-12-22 03:30:49','2026-12-22 03:30:49');
/*!40000 ALTER TABLE `autonotifs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bank_deposits`
--

DROP TABLE IF EXISTS `bank_deposits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_deposits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username_ibank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_ibank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mutasi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank_deposits`
--

LOCK TABLES `bank_deposits` WRITE;
/*!40000 ALTER TABLE `bank_deposits` DISABLE KEYS */;
INSERT INTO `bank_deposits` VALUES (1,'BCA','36498562000','Marmut Putih','-','eyJpdiI6IjM3K2FvamNBYjlJc3pRb000QW5GWkE9PSIsInZhbHVlIjoiUVRPWXZKczdLZFkvam4zMG5QT0RwUT09IiwibWFjIjoiNDFkY2JjMDFhNjQ4YmM0Y2YwOWVmM2FhODdhNTBkMTEwZTZlYjZjYTIyOWI1N2M2NjllYzQxNTlkYTgzYjE3OCIsInRhZyI6IiJ9','eyJpdiI6IkNKZDhEaTlTNWJpVDUzWGpueVd6Rnc9PSIsInZhbHVlIjoiNzR0QmFOTGpFa3hpMUs5NWdZWitudz09IiwibWFjIjoiNmQ2NzUxYTY3YjY2ZTNlODIzZjBiMDBhN2FmYzBhOTg2NjY3YWEyNjQyZWJiNTgxZmVlNjE2OWVhNmYyNjYwOCIsInRhZyI6IiJ9','aktif','berhasil',NULL,'2026-12-22 04:22:20'),(2,'BRI','3469029092800','Budi Juara','-','eyJpdiI6IktKbHFYYnEwazIzTUtqeVN3Rk1PbGc9PSIsInZhbHVlIjoiU1VYenpFdUd3ZDF2b2ttSHRWbytrdz09IiwibWFjIjoiMDc3MzE3YWM3MWI5M2UzZTdiYjA3NjBmZmM5NDFkYzg5MDNlYzcxN2M1NGUyMDdkZjU1MDQ3Njk3NGNhM2Y5OCIsInRhZyI6IiJ9','eyJpdiI6IldDTFdJWkwyYS9KcG94T1hvTU9BNnc9PSIsInZhbHVlIjoiQVRJcWUyNnVBajM0WERHbm56UGo5QT09IiwibWFjIjoiMDVmNDYwNDhkOTViMDQyZWVhMDRiOTJiNWMyYzgyMDZmYWViOTdhMzAyNDM2ODdkMDUyZWViNzcyZDM4NTNjYyIsInRhZyI6IiJ9','aktif','berhasil',NULL,'2026-12-22 04:29:28'),(3,'BNI','0','-','-','-','-','tidak_aktif','baru',NULL,NULL),(4,'MANDIRI','1440029099997','Fajar Darussalam','473927','eyJpdiI6IktPaXhuNW9YTDlJZGExa1NsOVJPUUE9PSIsInZhbHVlIjoiQjUvLzdPNFREdnNzVzNzQWdxQldVQT09IiwibWFjIjoiMjNhYjU0Mjg0YWVmMjg4NTc0N2E4YWMzMzI0YzU3ZmY1ZjFmNDg2YzEyZjA1NjlmODk2ZjVlYmVlZWJiYWQxMyIsInRhZyI6IiJ9','eyJpdiI6Ik1YQmJwcE9TbFBVa1lTZDBuSFJIaEE9PSIsInZhbHVlIjoiSHNKK1kwTXd2cExPdmxqbXZFNWI1Zz09IiwibWFjIjoiNGU5NjU1OTQ5YmRjZTc2YWJmMGY1MGFkNzlhZWZlMzVhOWIyZDYzMjI5NDE0N2VkNjUyMjk2NDJlM2Y2ODliNiIsInRhZyI6IiJ9','aktif','berhasil',NULL,'2026-12-22 04:32:38');
/*!40000 ALTER TABLE `bank_deposits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company_mibs`
--

DROP TABLE IF EXISTS `company_mibs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `company_mibs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referal_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company_mibs`
--

LOCK TABLES `company_mibs` WRITE;
/*!40000 ALTER TABLE `company_mibs` DISABLE KEYS */;
INSERT INTO `company_mibs` VALUES (1,'funzero23@gmail.com','3','8724120','2026-12-22 06:11:44','2026-12-22 06:11:44');
/*!40000 ALTER TABLE `company_mibs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deposits`
--

DROP TABLE IF EXISTS `deposits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deposits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nominal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_unik` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tagihan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deposits`
--

LOCK TABLES `deposits` WRITE;
/*!40000 ALTER TABLE `deposits` DISABLE KEYS */;
INSERT INTO `deposits` VALUES (1,'funzero23@gmail.com','50000','945','50945','36498562000','Marmut Putih','BCA','2026-12-22 11:33:34','2026-12-23 11:33:34','berhasil','2026-12-22 04:33:34','2026-12-22 04:43:04'),(2,'funzero23@gmail.com','150000','928','150928','1440029099997','Fajar Darussalam','MANDIRI','2026-12-22 11:45:23','2026-12-23 11:45:23','berhasil','2026-12-22 04:45:23','2026-12-22 04:45:54'),(3,'funzero23@gmail.com','300000','599','300599','3469029092800','Budi Juara','BRI','2026-12-22 11:45:42','2026-12-23 11:45:42','berhasil','2026-12-22 04:45:42','2026-12-22 04:45:55');
/*!40000 ALTER TABLE `deposits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `integrasis`
--

DROP TABLE IF EXISTS `integrasis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `integrasis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_signature` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `integrasis`
--

LOCK TABLES `integrasis` WRITE;
/*!40000 ALTER TABLE `integrasis` DISABLE KEYS */;
INSERT INTO `integrasis` VALUES (1,'funzero23@gmail.com','aktif','$2y$10$bXIJVzIGpffVOup78b5aWOHPFmtDSKyzVtzWrb9bzh77OqCwkApwy','$2y$10$ZB.d1Gr4bKUDAqnq.MVBse/09tLYRurfc/0/ildkM3eKMllzW2EtG','www.penerimaIP.com/api',NULL,'2026-12-22 05:53:28'),(2,'rinaldiazhari01@gmail.com','tidak_aktif','$2y$10$imN8.5TEibQytogqPkyCk.gAbXBU6GX5ynSBp.ryBLq5D/rhErSnu','$2y$10$ShKKGIZIQ2VlUvi/QipA.OZL4hkuWpRyfvnfVbHI6x3fKCSf0KJhm',NULL,NULL,NULL),(3,'hasannurdin@gmail.com','tidak_aktif','$2y$10$VIwbzczvTyIbmo9ENLTsq.lc4efa5Xoh2iSYcLCCA2HC7xiFaHAgC','$2y$10$3/2J/wTDBCKONZfM8rdfsOiSl5trv1nlbMuzmtRIo88DFxuzI3Xoy',NULL,NULL,NULL),(4,'rafiaflah@gmail.com','tidak_aktif','$2y$10$0pHUCpM2XrpNAantkEnPEeoBnlNk6LUbOl5njoOcLa.FHi5.5I9X.','$2y$10$2vZNHCcZbkgTW7yYZEiIsub/fao9tXl0NzEz2Yyrpfbk6J8vWueUW',NULL,NULL,NULL),(5,'hendriansyah@gmail.com','tidak_aktif','$2y$10$M6UaDIUpsU6MzJmZMXSk5OVfOp7g.I55tY8PRS2DGQ4WI4ktkw5r2','$2y$10$psF1h7InGqkh7Sqsp.GeHON6E9hPwLLEl3ifs2ep0ZqWBaFOgbltG',NULL,NULL,NULL);
/*!40000 ALTER TABLE `integrasis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `laporan_autonotifs`
--

DROP TABLE IF EXISTS `laporan_autonotifs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `laporan_autonotifs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `laporan_autonotifs`
--

LOCK TABLES `laporan_autonotifs` WRITE;
/*!40000 ALTER TABLE `laporan_autonotifs` DISABLE KEYS */;
INSERT INTO `laporan_autonotifs` VALUES (1,'funzero23@gmail.com','Notifikasi transaksi sebesar Rp(nominal) pada rekening (no_rekening) berhasil dikirim.','tidak_aktif','2026-12-22 03:11:00','2026-12-22 03:11:00'),(2,'rinaldiazhari01@gmail.com','Notifikasi transaksi sebesar Rp(nominal) pada rekening (no_rekening) berhasil dikirim.','tidak_aktif','2026-12-22 03:24:38','2026-12-22 03:24:38'),(3,'hasannurdin@gmail.com','Notifikasi transaksi sebesar Rp(nominal) pada rekening (no_rekening) berhasil dikirim.','tidak_aktif','2026-12-22 03:28:36','2026-12-22 03:28:36'),(4,'rafiaflah@gmail.com','Notifikasi transaksi sebesar Rp(nominal) pada rekening (no_rekening) berhasil dikirim.','tidak_aktif','2026-12-22 03:29:51','2026-12-22 03:29:51'),(5,'hendriansyah@gmail.com','Notifikasi transaksi sebesar Rp(nominal) pada rekening (no_rekening) berhasil dikirim.','tidak_aktif','2026-12-22 03:30:49','2026-12-22 03:30:49');
/*!40000 ALTER TABLE `laporan_autonotifs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `list_banks`
--

DROP TABLE IF EXISTS `list_banks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `list_banks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_paket` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referal_paket_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_expired` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username_ibank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_ibank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `list_banks`
--

LOCK TABLES `list_banks` WRITE;
/*!40000 ALTER TABLE `list_banks` DISABLE KEYS */;
INSERT INTO `list_banks` VALUES (1,'funzero23@gmail.com','BCA','3540125290','Every Day','4','1200','harian','2026-12-22 12:59:27','2026-12-23 12:59:27','baru','eyJpdiI6IjBJekJCb05DQm5Fb3p1RTZuU0FITmc9PSIsInZhbHVlIjoiQ2pKeC85U3JKRTBjYXRZTWtDTHhudz09IiwibWFjIjoiZDE2MGZmNzMwMzA5OTE1MmNiYWZiZTJjODgxYzJiMDViNmU1ODVjMWY0N2FiMDYxOGUwYmExZTNjYWQzNzE1NyIsInRhZyI6IiJ9','eyJpdiI6IjNaVHRrWkJEUVBFS0pxU2xMNjMwRnc9PSIsInZhbHVlIjoicW05b3NyZEZWdWZFSWFtbk9lZituMEVxbHgyUzMzWDdCaThFdUNGRHFOYz0iLCJtYWMiOiI2OTBiYmI3NTg4ODk2ZWJhNzUzMDAwYjQ3N2Y1NThlZmY4NWRlOTgwZjU5NDI3ZGY0YTcxN2Q3OTQ1MTBhMWY0IiwidGFnIjoiIn0=','2026-12-22 05:59:27','2026-12-22 05:59:27'),(2,'funzero23@gmail.com','BCA','3745281600','BCA Merdeka','-','60000','normal','2026-12-22 13:10:47','2027-01-21 13:10:47','baru','eyJpdiI6IlNBc3BoS1RVSWpZT2Rmc2JNbVdZa0E9PSIsInZhbHVlIjoiMXJMT1VZYm95SFRhRXVSWlk2ODVpNUVEblZ0a1VGeG9BUENraUtnbmU2dz0iLCJtYWMiOiIzZTI4YmRlNDcxYTEyYzY1ZGRhMTNmYjBhMzY5NWI5MzBhOTUxYmVhZWRkZjM0ZDU5OTczNjc4NTE4NThiYjkzIiwidGFnIjoiIn0=','eyJpdiI6IjkxVWhXdDBLTkxnY2JSTkpHb3h0cEE9PSIsInZhbHVlIjoidmdySnFwZjZCU0N3N2xKZTNqbW5mZz09IiwibWFjIjoiZTgzNTI0MWI5YmFjMzY2NTQxM2IzYTg3NjFhMDZkYzEwZDVhNmY3OGFlYzYwNjNjMDZiY2Y3MjQ2Nzc0YTZiOCIsInRhZyI6IiJ9','2026-12-22 06:10:47','2026-12-22 06:10:47'),(3,'funzero23@gmail.com','MANDIRI','782618397000','Mandiri Hijriah','-','35000','normal','2026-12-22 13:11:44','2027-01-14 13:11:44','baru','eyJpdiI6IklGSW9Gd0JKcGJtQjQxUzMwZHg1N1E9PSIsInZhbHVlIjoibDZSSmpPUklMcXZFbHhmV3lFc3h3Zz09IiwibWFjIjoiMGU0YmFhMmJkZDhkZDg2MzFhODI3ZmFmZmQ2ODEzNTNiYmY5NjhkMTBhNTUxOGIyNzBmNDhjNTMxZDhmYjJhZSIsInRhZyI6IiJ9','eyJpdiI6Im40cWJ0ekRjOFZ3dXVHK2VqR0FJWHc9PSIsInZhbHVlIjoiUy9DRkZvMTFkUDhFWDhzdmZkVjU3dz09IiwibWFjIjoiMThmYTM3NWNjOTM3OTk2NGJhYmM0ZmI1N2NjM2RmZDgwMzY5YmY2NjIzNmIyN2FiMDFkODJiY2NkODBiNDYzYSIsInRhZyI6IiJ9','2026-12-22 06:11:44','2026-12-22 06:11:44');
/*!40000 ALTER TABLE `list_banks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `list_packets`
--

DROP TABLE IF EXISTS `list_packets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `list_packets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_paket` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `durasi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `list_packets`
--

LOCK TABLES `list_packets` WRITE;
/*!40000 ALTER TABLE `list_packets` DISABLE KEYS */;
INSERT INTO `list_packets` VALUES (1,'BCA Merdeka','60000','normal','30','aktif','2026-12-22 03:38:06','2026-12-22 03:38:06'),(2,'Report Weekly','15000','normal','8','aktif','2026-12-22 03:40:19','2026-12-22 03:40:19'),(3,'Mandiri Hijriah','35000','normal','23','aktif','2026-12-22 03:41:04','2026-12-22 03:41:04'),(4,'Every Day','1200','harian','1','aktif','2026-12-22 03:42:07','2026-12-22 03:42:13');
/*!40000 ALTER TABLE `list_packets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log_activities`
--

DROP TABLE IF EXISTS `log_activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_activities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `referal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_activities`
--

LOCK TABLES `log_activities` WRITE;
/*!40000 ALTER TABLE `log_activities` DISABLE KEYS */;
INSERT INTO `log_activities` VALUES (1,'admin@gmail.com','event','event','aktif','2026-12-22 10:50:28','Maintenance Fitur E-Wallet','1','2026-12-22 03:50:28','2026-12-22 03:50:28'),(2,'admin@gmail.com','event','event','aktif','2026-12-22 10:52:23','Monitoring Bank BCA, BRI, BNi & Mandiri Kini Telah Tersedia','2','2026-12-22 03:52:23','2026-12-22 03:52:23'),(3,'funzero23@gmail.com','password','log','invisible','2026-12-22 11:58:52','Kata Sandi Telah Diubah',NULL,'2026-12-22 04:58:52','2026-12-22 04:58:52'),(4,'funzero23@gmail.com','password','log','invisible','2026-12-22 11:58:57','Kata Sandi Telah Diubah',NULL,'2026-12-22 04:58:57','2026-12-22 04:58:57'),(5,'funzero23@gmail.com','password','log','invisible','2026-12-22 11:59:02','Kata Sandi Telah Diubah',NULL,'2026-12-22 04:59:02','2026-12-22 04:59:02'),(6,'funzero23@gmail.com','password','log','invisible','2026-12-22 12:10:01','Kata Sandi Telah Diubah',NULL,'2026-12-22 05:10:01','2026-12-22 05:10:01'),(7,'funzero23@gmail.com','on_api','log','invisible','2026-12-22 12:53:28','API Key Telah diaktifkan',NULL,'2026-12-22 05:53:28','2026-12-22 05:53:28'),(8,'funzero23@gmail.com','profil','log','invisible','2026-12-22 13:16:21','Data Profil Telah Diubah',NULL,'2026-12-22 06:16:21','2026-12-22 06:16:21'),(9,'funzero23@gmail.com','profil','log','invisible','2026-12-22 13:16:29','Data Profil Telah Diubah',NULL,'2026-12-22 06:16:29','2026-12-22 06:16:29'),(10,'admin@gmail.com','event','event','aktif','2026-12-22 14:07:58','PENINGKATAN KUALITAS LAYANAN','3','2026-12-22 07:07:58','2026-12-22 07:07:58'),(11,'admin@gmail.com','event','event','aktif','2026-12-22 14:22:43','WASPADA PENCURIAN AKUN !!','4','2026-12-22 07:22:43','2026-12-22 07:22:43');
/*!40000 ALTER TABLE `log_activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (45,'2014_10_12_000000_create_users_table',1),(46,'2014_10_12_100000_create_password_resets_table',1),(47,'2019_08_19_000000_create_failed_jobs_table',1),(48,'2019_12_14_000001_create_personal_access_tokens_table',1),(49,'2022_07_21_033645_create_list_banks_table',1),(50,'2022_07_26_040035_create_transaksis_table',1),(51,'2022_08_11_022237_create_integrasis_table',1),(52,'2022_08_31_075301_create_announcements_table',1),(53,'2022_09_06_141409_create_log_activities_table',1),(54,'2022_09_08_183927_create_testimonis_table',1),(55,'2022_10_17_103228_create_autonotifs_table',1),(56,'2022_10_24_134433_create_company_mibs_table',1),(57,'2022_11_03_101720_create_phone_autonotifs_table',1),(58,'2022_11_04_091703_create_track_messages_table',1),(59,'2022_11_07_093012_create_laporan_autonotifs_table',1),(60,'2022_11_10_104450_create_otps_table',1),(61,'2022_11_15_083505_create_list_packets_table',1),(62,'2022_11_15_102004_create_referal_bank_packets_table',1),(63,'2022_11_18_135919_create_riwayat_pembelians_table',1),(64,'2022_11_24_140411_create_deposits_table',1),(65,'2022_11_24_141559_create_bank_deposits_table',1),(66,'2022_11_24_141626_create_mutasi_bank_deposits_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mutasi_bank_deposits`
--

DROP TABLE IF EXISTS `mutasi_bank_deposits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mutasi_bank_deposits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `no_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_transaksi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nominal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `saldo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mutasi_bank_deposits`
--

LOCK TABLES `mutasi_bank_deposits` WRITE;
/*!40000 ALTER TABLE `mutasi_bank_deposits` DISABLE KEYS */;
/*!40000 ALTER TABLE `mutasi_bank_deposits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `otps`
--

DROP TABLE IF EXISTS `otps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `otps` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_resend` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_expired` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `otps`
--

LOCK TABLES `otps` WRITE;
/*!40000 ALTER TABLE `otps` DISABLE KEYS */;
INSERT INTO `otps` VALUES (1,'admin@gmail.com','123456','available','2026-12-22 10:03:47',NULL,NULL),(2,'funzero23@gmail.com','905069','available','2026-12-22 10:41:21','2026-12-22 03:11:00','2026-12-22 03:12:12'),(3,'rinaldiazhari01@gmail.com','700729','available','2026-12-22 10:54:38','2026-12-22 03:24:38','2026-12-22 03:24:38'),(4,'hasannurdin@gmail.com','477407','available','2026-12-22 10:58:36','2026-12-22 03:28:36','2026-12-22 03:28:36'),(5,'rafiaflah@gmail.com','571196','available','2026-12-22 10:59:51','2026-12-22 03:29:51','2026-12-22 03:29:51'),(6,'hendriansyah@gmail.com','893606','available','2026-12-22 11:00:49','2026-12-22 03:30:49','2026-12-22 03:30:49');
/*!40000 ALTER TABLE `otps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phone_autonotifs`
--

DROP TABLE IF EXISTS `phone_autonotifs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phone_autonotifs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referal_autonotif` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phone_autonotifs`
--

LOCK TABLES `phone_autonotifs` WRITE;
/*!40000 ALTER TABLE `phone_autonotifs` DISABLE KEYS */;
INSERT INTO `phone_autonotifs` VALUES (1,'funzero23@gmail.com','13','semua','6289697134531','2026-12-22 03:11:00','2026-12-22 03:11:00'),(2,'rinaldiazhari01@gmail.com','14','semua','6281290139757','2026-12-22 03:24:38','2026-12-22 03:24:38'),(3,'hasannurdin@gmail.com','15','semua','6285155159062','2026-12-22 03:28:36','2026-12-22 03:28:36'),(4,'rafiaflah@gmail.com','16','semua','6282334737182','2026-12-22 03:29:51','2026-12-22 03:29:51'),(5,'hendriansyah@gmail.com','17','semua','6282111523431','2026-12-22 03:30:49','2026-12-22 03:30:49');
/*!40000 ALTER TABLE `phone_autonotifs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `referal_bank_packets`
--

DROP TABLE IF EXISTS `referal_bank_packets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `referal_bank_packets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `referal_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referal_bank_packets`
--

LOCK TABLES `referal_bank_packets` WRITE;
/*!40000 ALTER TABLE `referal_bank_packets` DISABLE KEYS */;
INSERT INTO `referal_bank_packets` VALUES (1,'1','BCA','2026-12-22 03:38:06','2026-12-22 03:38:06'),(2,'2','BCA','2026-12-22 03:40:19','2026-12-22 03:40:19'),(3,'2','BRI','2026-12-22 03:40:19','2026-12-22 03:40:19'),(4,'2','MANDIRI','2026-12-22 03:40:19','2026-12-22 03:40:19'),(5,'2','BNI','2026-12-22 03:40:19','2026-12-22 03:40:19'),(6,'3','MANDIRI','2026-12-22 03:41:04','2026-12-22 03:41:04'),(7,'4','BCA','2026-12-22 03:42:07','2026-12-22 03:42:07'),(8,'4','BRI','2026-12-22 03:42:07','2026-12-22 03:42:07'),(9,'4','MANDIRI','2026-12-22 03:42:07','2026-12-22 03:42:07'),(10,'4','BNI','2026-12-22 03:42:07','2026-12-22 03:42:07');
/*!40000 ALTER TABLE `referal_bank_packets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `riwayat_pembelians`
--

DROP TABLE IF EXISTS `riwayat_pembelians`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `riwayat_pembelians` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_paket` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `durasi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_pembelian` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `riwayat_pembelians`
--

LOCK TABLES `riwayat_pembelians` WRITE;
/*!40000 ALTER TABLE `riwayat_pembelians` DISABLE KEYS */;
INSERT INTO `riwayat_pembelians` VALUES (1,'funzero23@gmail.com','Every Day','harian','BCA','3540125290','1200','1','2026-12-22 12:59:27','berhasil','2026-12-22 05:59:27','2026-12-22 05:59:27'),(2,'funzero23@gmail.com','BCA Merdeka','normal','BCA','3745281600','60000','30','2026-12-22 13:10:47','berhasil','2026-12-22 06:10:47','2026-12-22 06:10:47'),(3,'funzero23@gmail.com','Mandiri Hijriah','normal','MANDIRI','782618397000','35000','23','2026-12-22 13:11:44','berhasil','2026-12-22 06:11:44','2026-12-22 06:11:44');
/*!40000 ALTER TABLE `riwayat_pembelians` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonis`
--

DROP TABLE IF EXISTS `testimonis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testimonis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonis`
--

LOCK TABLES `testimonis` WRITE;
/*!40000 ALTER TABLE `testimonis` DISABLE KEYS */;
INSERT INTO `testimonis` VALUES (1,'funzero23@gmail.com','oke no','2026-12-22 11:52:16','2026-12-22 04:52:16','2026-12-22 04:52:16'),(2,'funzero23@gmail.com','oke','2026-12-22 12:17:16','2026-12-22 05:17:16','2026-12-22 05:17:16'),(3,'funzero23@gmail.com','Hallo every one','2026-12-22 12:17:32','2026-12-22 05:17:32','2026-12-22 05:17:32');
/*!40000 ALTER TABLE `testimonis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `track_messages`
--

DROP TABLE IF EXISTS `track_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `track_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `track_messages`
--

LOCK TABLES `track_messages` WRITE;
/*!40000 ALTER TABLE `track_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `track_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaksis`
--

DROP TABLE IF EXISTS `transaksis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaksis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referal_bank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_transaksi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nominal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `saldo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaksis`
--

LOCK TABLES `transaksis` WRITE;
/*!40000 ALTER TABLE `transaksis` DISABLE KEYS */;
/*!40000 ALTER TABLE `transaksis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_kelamin` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_signature` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `otoritas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `perusahaan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notif_wa` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `saldo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin123','laki-laki','-','-','-','-','-','admin','-','-','aktif','aktif','-','admin@gmail.com',NULL,'$2y$10$Hv2NmaUxsG7zy0A4hVpeD.6ggW.YSOjRx9NgMLx45nD/6wtSVzXFm',NULL,NULL,'2026-12-22 05:45:37'),(2,'Fajar Duarrr','Mochammad Fajar Darussalam','laki-laki','Jl Bandulan','Malang','6289697134531','2abfddcdfdd634a9e9f3cb74d8407dbb','7b118f1c8a4f09bf404e1d8fe285c642','user',NULL,NULL,'tidak_aktif','aktif','418800','funzero23@gmail.com',NULL,'$2y$10$jQc52o2vbpe6O0yTIaYM1Ou6lfP5HGusklDIETPg.hF.otlHZv1Ay',NULL,'2026-12-22 03:11:00','2026-12-22 06:16:29'),(3,'Rinaldi Azh','Rinaldi Azhari','laki-laki','JL Bergelombang','Jakarta','6281290139757','02a124501da2d26216ab3755f73cf004','6fb22a0041bc60026dddbea31ec07477','user',NULL,NULL,'aktif','aktif','15000','rinaldiazhari01@gmail.com',NULL,'$2y$10$7wGa9kxMTirxtUuHdaiR6.b/2Zqq1F4Zi/tD4v2js7gNRPR.3d9Wu',NULL,'2026-12-22 03:24:38','2026-12-22 03:24:38'),(4,'Hasan Nur','Mohammad Hasan Nurdin','laki-laki','JL Berenang No 57','Jakarta','6285155159062','df6abc88b30d1ac34098d6d6007741b0','60f108ccd0427db2875886a149977f98','user',NULL,NULL,'aktif','aktif','15000','hasannurdin@gmail.com',NULL,'$2y$10$8wKbEf8.qcQ1xm49s8H/mOXrp3c80MroCnBOUCY9NkXPJVaGA763O',NULL,'2026-12-22 03:28:37','2026-12-22 03:28:37'),(5,'Rafi Aflah','Rafi Aflah Wajdi','laki-laki','JL Melayang No 6','Jakarta','6282334737182','35c2dc5fa5cd42f8320394dd4d021b2c','029d2efeb1c972b4c42efc4e9340c716','user',NULL,NULL,'aktif','aktif','15000','rafiaflah@gmail.com',NULL,'$2y$10$TTUGlyAKcYkum6bngKODGOCkaIqVZL3HEbL7SYCG72PQ036gc8A4m',NULL,'2026-12-22 03:29:51','2026-12-22 03:29:51'),(6,'Hendri','Hendriansyah','laki-laki','JL Tenggelam No 0','Jakarta','6282111523431','0f0eb161697c011516e84d37278ef758','c7507e54608aa900d7148b4eb09662a9','user',NULL,NULL,'aktif','aktif','15000','hendriansyah@gmail.com',NULL,'$2y$10$DyrsEbanisMjrm6wcpB1c.3VQqXHsjq9MQZ2dR0RrNqyNgNafmoP.',NULL,'2026-12-22 03:30:49','2026-12-22 03:30:49');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'mutasi'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-24  8:40:39
