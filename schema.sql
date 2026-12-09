-- MySQL dump 10.13  Distrib 9.7.1, for Win64 (x86_64)
--
-- Host: localhost    Database: hotelmanagemu
-- ------------------------------------------------------
-- Server version	9.7.1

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

--
-- Table structure for table `dat_phong`
--

DROP TABLE IF EXISTS `dat_phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dat_phong` (
  `id` int NOT NULL AUTO_INCREMENT,
  `khach_hang_id` int NOT NULL,
  `phong_id` int NOT NULL,
  `nhan_vien_id` int DEFAULT NULL,
  `ngay_den` datetime NOT NULL,
  `ngay_di` datetime NOT NULL,
  `tien_coc` decimal(12,0) NOT NULL DEFAULT '0',
  `trang_thai` enum('CHO_XAC_NHAN','DA_XAC_NHAN','DA_NHAN_PHONG','DA_TRA_PHONG','HUY') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CHO_XAC_NHAN',
  `nguon` enum('KHACH','LE_TAN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'KHACH',
  PRIMARY KEY (`id`),
  KEY `khach_hang_id` (`khach_hang_id`),
  KEY `phong_id` (`phong_id`),
  KEY `nhan_vien_id` (`nhan_vien_id`),
  CONSTRAINT `dat_phong_ibfk_1` FOREIGN KEY (`khach_hang_id`) REFERENCES `khach_hang` (`id`),
  CONSTRAINT `dat_phong_ibfk_2` FOREIGN KEY (`phong_id`) REFERENCES `phong` (`id`),
  CONSTRAINT `dat_phong_ibfk_3` FOREIGN KEY (`nhan_vien_id`) REFERENCES `nhan_vien` (`id`),
  CONSTRAINT `dat_phong_chk_1` CHECK ((`ngay_di` > `ngay_den`))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dich_vu`
--

DROP TABLE IF EXISTS `dich_vu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dich_vu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ten_dich_vu` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `loai` enum('PHONG','SPA','PHONG_HOP','DUA_DON') COLLATE utf8mb4_unicode_ci NOT NULL,
  `don_gia` decimal(12,0) NOT NULL,
  `dang_ban` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dich_vu_su_dung`
--

DROP TABLE IF EXISTS `dich_vu_su_dung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dich_vu_su_dung` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dat_phong_id` int NOT NULL,
  `dich_vu_id` int NOT NULL,
  `so_luong` int NOT NULL DEFAULT '1',
  `don_gia` decimal(12,0) NOT NULL,
  `ngay_su_dung` date NOT NULL,
  `gio_hen` time DEFAULT NULL,
  `ghi_chu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trang_thai` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MOI',
  PRIMARY KEY (`id`),
  KEY `dat_phong_id` (`dat_phong_id`),
  KEY `dich_vu_id` (`dich_vu_id`),
  CONSTRAINT `dich_vu_su_dung_ibfk_1` FOREIGN KEY (`dat_phong_id`) REFERENCES `dat_phong` (`id`),
  CONSTRAINT `dich_vu_su_dung_ibfk_2` FOREIGN KEY (`dich_vu_id`) REFERENCES `dich_vu` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `gia_han`
--

DROP TABLE IF EXISTS `gia_han`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gia_han` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dat_phong_id` int NOT NULL,
  `ngay_di_cu` datetime NOT NULL,
  `ngay_di_moi` datetime NOT NULL,
  `nhan_vien_id` int DEFAULT NULL,
  `ngay_tao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `trang_thai` enum('CHO_XAC_NHAN','DA_XAC_NHAN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CHO_XAC_NHAN',
  PRIMARY KEY (`id`),
  KEY `dat_phong_id` (`dat_phong_id`),
  KEY `nhan_vien_id` (`nhan_vien_id`),
  CONSTRAINT `gia_han_ibfk_1` FOREIGN KEY (`dat_phong_id`) REFERENCES `dat_phong` (`id`),
  CONSTRAINT `gia_han_ibfk_2` FOREIGN KEY (`nhan_vien_id`) REFERENCES `nhan_vien` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hoa_don`
--

DROP TABLE IF EXISTS `hoa_don`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoa_don` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dat_phong_id` int NOT NULL,
  `giam_gia` decimal(12,0) NOT NULL DEFAULT '0',
  `tong_tien` decimal(12,0) DEFAULT NULL,
  `phuong_thuc` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trang_thai` enum('CHUA_THANH_TOAN','DA_THANH_TOAN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CHUA_THANH_TOAN',
  `ngay_tao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dat_phong_id` (`dat_phong_id`),
  CONSTRAINT `hoa_don_ibfk_1` FOREIGN KEY (`dat_phong_id`) REFERENCES `dat_phong` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `khach_hang`
--

DROP TABLE IF EXISTS `khach_hang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `khach_hang` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ho_ten` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cccd` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sdt` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dia_chi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tai_khoan_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cccd` (`cccd`),
  UNIQUE KEY `tai_khoan_id` (`tai_khoan_id`),
  CONSTRAINT `khach_hang_ibfk_1` FOREIGN KEY (`tai_khoan_id`) REFERENCES `tai_khoan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `lich_su_phong`
--

DROP TABLE IF EXISTS `lich_su_phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lich_su_phong` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dat_phong_id` int NOT NULL,
  `phong_id` int NOT NULL,
  `tu_ngay` datetime NOT NULL,
  `den_ngay` datetime DEFAULT NULL,
  `don_gia` decimal(12,0) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `dat_phong_id` (`dat_phong_id`),
  KEY `phong_id` (`phong_id`),
  CONSTRAINT `lich_su_phong_ibfk_1` FOREIGN KEY (`dat_phong_id`) REFERENCES `dat_phong` (`id`),
  CONSTRAINT `lich_su_phong_ibfk_2` FOREIGN KEY (`phong_id`) REFERENCES `phong` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `loai_phong`
--

DROP TABLE IF EXISTS `loai_phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loai_phong` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ten_loai` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hinh_thuc` enum('QUA_DEM','THEO_GIO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'QUA_DEM',
  `don_gia` decimal(12,0) NOT NULL,
  `suc_chua` int NOT NULL,
  `mo_ta` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `nhan_vien`
--

DROP TABLE IF EXISTS `nhan_vien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nhan_vien` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ho_ten` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sdt` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chuc_vu` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tai_khoan_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tai_khoan_id` (`tai_khoan_id`),
  CONSTRAINT `nhan_vien_ibfk_1` FOREIGN KEY (`tai_khoan_id`) REFERENCES `tai_khoan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `phong`
--

DROP TABLE IF EXISTS `phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phong` (
  `id` int NOT NULL AUTO_INCREMENT,
  `so_phong` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tang` int DEFAULT NULL,
  `trang_thai` enum('TRONG','DANG_O','DANG_DON_DEP','BAO_TRI') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'TRONG',
  `loai_phong_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `so_phong` (`so_phong`),
  KEY `loai_phong_id` (`loai_phong_id`),
  CONSTRAINT `phong_ibfk_1` FOREIGN KEY (`loai_phong_id`) REFERENCES `loai_phong` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `phong_thiet_bi`
--

DROP TABLE IF EXISTS `phong_thiet_bi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phong_thiet_bi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `phong_id` int NOT NULL,
  `thiet_bi_id` int NOT NULL,
  `so_luong` int NOT NULL DEFAULT '1',
  `tinh_trang` enum('TOT','HONG','DANG_SUA') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'TOT',
  `ghi_chu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phong_id` (`phong_id`,`thiet_bi_id`),
  KEY `thiet_bi_id` (`thiet_bi_id`),
  CONSTRAINT `phong_thiet_bi_ibfk_1` FOREIGN KEY (`phong_id`) REFERENCES `phong` (`id`) ON DELETE CASCADE,
  CONSTRAINT `phong_thiet_bi_ibfk_2` FOREIGN KEY (`thiet_bi_id`) REFERENCES `thiet_bi` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tai_khoan`
--

DROP TABLE IF EXISTS `tai_khoan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tai_khoan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ten_dang_nhap` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mat_khau` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vai_tro` enum('QUAN_LY','LE_TAN','KHACH_HANG') COLLATE utf8mb4_unicode_ci NOT NULL,
  `trang_thai` enum('HOAT_DONG','KHOA') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'HOAT_DONG',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ten_dang_nhap` (`ten_dang_nhap`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `thiet_bi`
--

DROP TABLE IF EXISTS `thiet_bi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thiet_bi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ten_thiet_bi` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `loai` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mo_ta` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-09 16:47:32
