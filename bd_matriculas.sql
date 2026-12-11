/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.9-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: bd_matriculas
-- ------------------------------------------------------
-- Server version	11.8.9-MariaDB-0+deb13u1 from Debian

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `actas_recibidas`
--

DROP TABLE IF EXISTS `actas_recibidas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `actas_recibidas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(40) NOT NULL,
  `cliente_api_id` bigint(20) unsigned NOT NULL,
  `periodo_id` bigint(20) unsigned NOT NULL,
  `curso_id` bigint(20) unsigned NOT NULL,
  `tipo` varchar(20) NOT NULL,
  `total` smallint(5) unsigned NOT NULL,
  `huella` char(64) NOT NULL,
  `resultado` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`resultado`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `actas_recibidas_codigo_unique` (`codigo`),
  KEY `actas_recibidas_cliente_api_id_foreign` (`cliente_api_id`),
  KEY `actas_recibidas_periodo_id_foreign` (`periodo_id`),
  KEY `actas_recibidas_curso_id_foreign` (`curso_id`),
  CONSTRAINT `actas_recibidas_cliente_api_id_foreign` FOREIGN KEY (`cliente_api_id`) REFERENCES `clientes_api` (`id`),
  CONSTRAINT `actas_recibidas_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`),
  CONSTRAINT `actas_recibidas_periodo_id_foreign` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actas_recibidas`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `actas_recibidas` WRITE;
/*!40000 ALTER TABLE `actas_recibidas` DISABLE KEYS */;
/*!40000 ALTER TABLE `actas_recibidas` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auditoria`
--

DROP TABLE IF EXISTS `auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `accion` varchar(60) NOT NULL,
  `entidad` varchar(40) NOT NULL,
  `entidad_id` bigint(20) unsigned DEFAULT NULL,
  `detalle` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `auditoria_user_id_foreign` (`user_id`),
  KEY `auditoria_created_at_index` (`created_at`),
  CONSTRAINT `auditoria_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auditoria` WRITE;
/*!40000 ALTER TABLE `auditoria` DISABLE KEYS */;
INSERT INTO `auditoria` VALUES
(1,NULL,'retirar_estudiante','Estudiante',3,'5 cursos desaprobados pendientes (RB-11)','2026-11-21 05:29:05');
/*!40000 ALTER TABLE `auditoria` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES
('matriculas-iestp-espinar-cache-94d92f976fd06fd3e8cf53ec4e03d646','i:3;',1796916215),
('matriculas-iestp-espinar-cache-94d92f976fd06fd3e8cf53ec4e03d646:timer','i:1796916215;',1796916215),
('matriculas-iestp-espinar-cache-login:admmin@iestp.test|127.0.0.1','i:2;',1796916216),
('matriculas-iestp-espinar-cache-login:admmin@iestp.test|127.0.0.1:timer','i:1796916216;',1796916216);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `clientes_api`
--

DROP TABLE IF EXISTS `clientes_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes_api` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clientes_api_nombre_unique` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes_api`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `clientes_api` WRITE;
/*!40000 ALTER TABLE `clientes_api` DISABLE KEYS */;
/*!40000 ALTER TABLE `clientes_api` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `configuraciones`
--

DROP TABLE IF EXISTS `configuraciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuraciones` (
  `clave` varchar(60) NOT NULL,
  `valor` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`clave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuraciones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `configuraciones` WRITE;
/*!40000 ALTER TABLE `configuraciones` DISABLE KEYS */;
INSERT INTO `configuraciones` VALUES
('yape_numero','986621422','2026-11-24 04:11:23','2026-11-24 04:11:23');
/*!40000 ALTER TABLE `configuraciones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `programa_id` bigint(20) unsigned NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `ciclo` tinyint(3) unsigned NOT NULL,
  `creditos` tinyint(3) unsigned NOT NULL,
  `horas` tinyint(3) unsigned NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cursos_programa_id_ciclo_index` (`programa_id`,`ciclo`),
  CONSTRAINT `cursos_programa_id_foreign` FOREIGN KEY (`programa_id`) REFERENCES `programas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=181 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES
(1,1,'Unidad didáctica 1.1',1,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(2,1,'Unidad didáctica 1.2',1,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(3,1,'Unidad didáctica 1.3',1,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(4,1,'Unidad didáctica 1.4',1,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(5,1,'Unidad didáctica 1.5',1,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(6,1,'Unidad didáctica 1.6',1,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(7,1,'Unidad didáctica 2.1',2,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(8,1,'Unidad didáctica 2.2',2,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(9,1,'Unidad didáctica 2.3',2,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(10,1,'Unidad didáctica 2.4',2,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(11,1,'Unidad didáctica 2.5',2,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(12,1,'Unidad didáctica 2.6',2,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(13,1,'Unidad didáctica 3.1',3,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(14,1,'Unidad didáctica 3.2',3,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(15,1,'Unidad didáctica 3.3',3,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(16,1,'Unidad didáctica 3.4',3,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(17,1,'Unidad didáctica 3.5',3,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(18,1,'Unidad didáctica 3.6',3,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(19,1,'Unidad didáctica 4.1',4,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(20,1,'Unidad didáctica 4.2',4,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(21,1,'Unidad didáctica 4.3',4,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(22,1,'Unidad didáctica 4.4',4,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(23,1,'Unidad didáctica 4.5',4,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(24,1,'Unidad didáctica 4.6',4,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(25,1,'Unidad didáctica 5.1',5,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(26,1,'Unidad didáctica 5.2',5,4,5,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(27,1,'Unidad didáctica 5.3',5,3,4,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(28,1,'Unidad didáctica 5.4',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(29,1,'Unidad didáctica 5.5',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(30,1,'Unidad didáctica 5.6',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(31,1,'Unidad didáctica 6.1',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(32,1,'Unidad didáctica 6.2',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(33,1,'Unidad didáctica 6.3',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(34,1,'Unidad didáctica 6.4',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(35,1,'Unidad didáctica 6.5',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(36,1,'Unidad didáctica 6.6',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(37,2,'Unidad didáctica 1.1',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(38,2,'Unidad didáctica 1.2',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(39,2,'Unidad didáctica 1.3',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(40,2,'Unidad didáctica 1.4',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(41,2,'Unidad didáctica 1.5',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(42,2,'Unidad didáctica 1.6',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(43,2,'Unidad didáctica 2.1',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(44,2,'Unidad didáctica 2.2',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(45,2,'Unidad didáctica 2.3',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(46,2,'Unidad didáctica 2.4',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(47,2,'Unidad didáctica 2.5',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(48,2,'Unidad didáctica 2.6',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(49,2,'Unidad didáctica 3.1',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(50,2,'Unidad didáctica 3.2',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(51,2,'Unidad didáctica 3.3',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(52,2,'Unidad didáctica 3.4',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(53,2,'Unidad didáctica 3.5',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(54,2,'Unidad didáctica 3.6',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(55,2,'Unidad didáctica 4.1',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(56,2,'Unidad didáctica 4.2',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(57,2,'Unidad didáctica 4.3',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(58,2,'Unidad didáctica 4.4',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(59,2,'Unidad didáctica 4.5',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(60,2,'Unidad didáctica 4.6',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(61,2,'Unidad didáctica 5.1',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(62,2,'Unidad didáctica 5.2',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(63,2,'Unidad didáctica 5.3',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(64,2,'Unidad didáctica 5.4',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(65,2,'Unidad didáctica 5.5',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(66,2,'Unidad didáctica 5.6',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(67,2,'Unidad didáctica 6.1',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(68,2,'Unidad didáctica 6.2',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(69,2,'Unidad didáctica 6.3',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(70,2,'Unidad didáctica 6.4',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(71,2,'Unidad didáctica 6.5',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(72,2,'Unidad didáctica 6.6',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(73,3,'Unidad didáctica 1.1',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(74,3,'Unidad didáctica 1.2',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(75,3,'Unidad didáctica 1.3',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(76,3,'Unidad didáctica 1.4',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(77,3,'Unidad didáctica 1.5',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(78,3,'Unidad didáctica 1.6',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(79,3,'Unidad didáctica 2.1',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(80,3,'Unidad didáctica 2.2',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(81,3,'Unidad didáctica 2.3',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(82,3,'Unidad didáctica 2.4',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(83,3,'Unidad didáctica 2.5',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(84,3,'Unidad didáctica 2.6',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(85,3,'Unidad didáctica 3.1',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(86,3,'Unidad didáctica 3.2',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(87,3,'Unidad didáctica 3.3',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(88,3,'Unidad didáctica 3.4',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(89,3,'Unidad didáctica 3.5',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(90,3,'Unidad didáctica 3.6',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(91,3,'Unidad didáctica 4.1',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(92,3,'Unidad didáctica 4.2',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(93,3,'Unidad didáctica 4.3',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(94,3,'Unidad didáctica 4.4',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(95,3,'Unidad didáctica 4.5',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(96,3,'Unidad didáctica 4.6',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(97,3,'Unidad didáctica 5.1',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(98,3,'Unidad didáctica 5.2',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(99,3,'Unidad didáctica 5.3',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(100,3,'Unidad didáctica 5.4',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(101,3,'Unidad didáctica 5.5',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(102,3,'Unidad didáctica 5.6',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(103,3,'Unidad didáctica 6.1',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(104,3,'Unidad didáctica 6.2',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(105,3,'Unidad didáctica 6.3',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(106,3,'Unidad didáctica 6.4',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(107,3,'Unidad didáctica 6.5',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(108,3,'Unidad didáctica 6.6',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(109,4,'Unidad didáctica 1.1',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(110,4,'Unidad didáctica 1.2',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(111,4,'Unidad didáctica 1.3',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(112,4,'Unidad didáctica 1.4',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(113,4,'Unidad didáctica 1.5',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(114,4,'Unidad didáctica 1.6',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(115,4,'Unidad didáctica 2.1',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(116,4,'Unidad didáctica 2.2',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(117,4,'Unidad didáctica 2.3',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(118,4,'Unidad didáctica 2.4',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(119,4,'Unidad didáctica 2.5',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(120,4,'Unidad didáctica 2.6',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(121,4,'Unidad didáctica 3.1',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(122,4,'Unidad didáctica 3.2',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(123,4,'Unidad didáctica 3.3',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(124,4,'Unidad didáctica 3.4',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(125,4,'Unidad didáctica 3.5',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(126,4,'Unidad didáctica 3.6',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(127,4,'Unidad didáctica 4.1',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(128,4,'Unidad didáctica 4.2',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(129,4,'Unidad didáctica 4.3',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(130,4,'Unidad didáctica 4.4',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(131,4,'Unidad didáctica 4.5',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(132,4,'Unidad didáctica 4.6',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(133,4,'Unidad didáctica 5.1',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(134,4,'Unidad didáctica 5.2',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(135,4,'Unidad didáctica 5.3',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(136,4,'Unidad didáctica 5.4',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(137,4,'Unidad didáctica 5.5',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(138,4,'Unidad didáctica 5.6',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(139,4,'Unidad didáctica 6.1',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(140,4,'Unidad didáctica 6.2',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(141,4,'Unidad didáctica 6.3',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(142,4,'Unidad didáctica 6.4',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(143,4,'Unidad didáctica 6.5',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(144,4,'Unidad didáctica 6.6',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(145,5,'Fundamentos de programación',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(146,5,'Arquitectura de computadoras',1,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(147,5,'Ofimática',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(148,5,'Comunicación oral',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(149,5,'Matemática aplicada',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(150,5,'Inglés básico',1,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(151,5,'Base de datos I',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(152,5,'Redes de computadoras I',2,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(153,5,'Sistemas operativos I',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(154,5,'Programación orientada a objetos',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(155,5,'Comunicación efectiva',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(156,5,'Estadística',2,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(157,5,'Desarrollo de aplicaciones web',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(158,5,'Base de datos II',3,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(159,5,'Sistemas operativos II',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(160,5,'Seguridad informática',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(161,5,'Inglés técnico',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(162,5,'Arquitectura de plataformas',3,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(163,5,'Redes de computadoras II',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(164,5,'Desarrollo móvil',4,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(165,5,'Virtualización',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(166,5,'Gestión de servicios TI',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(167,5,'Ética profesional',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(168,5,'Innovación tecnológica',4,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(169,5,'Arquitectura y programación web',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(170,5,'Computación en la nube',5,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(171,5,'Administración de servidores',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(172,5,'Auditoría de sistemas',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(173,5,'Emprendimiento',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(174,5,'Investigación tecnológica',5,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(175,5,'Proyecto integrador',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(176,5,'Ciberseguridad aplicada',6,4,5,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(177,5,'Soporte de infraestructura',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(178,5,'Gestión de proyectos TI',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(179,5,'Experiencias formativas',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(180,5,'Solución de problemas',6,3,4,1,'2026-11-21 05:29:03','2026-11-21 05:29:03');
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `estudiantes`
--

DROP TABLE IF EXISTS `estudiantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `estudiantes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `programa_id` bigint(20) unsigned NOT NULL,
  `dni` char(8) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `ciclo_actual` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `tipo_ingreso` enum('examen','exoneracion_discapacidad','exoneracion_puesto','exoneracion_militar') NOT NULL,
  `anio_ingreso` year(4) NOT NULL,
  `estado` enum('activo','inactivo','egresado','retirado') NOT NULL DEFAULT 'activo',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `estudiantes_user_id_unique` (`user_id`),
  UNIQUE KEY `estudiantes_dni_unique` (`dni`),
  KEY `estudiantes_programa_id_foreign` (`programa_id`),
  CONSTRAINT `estudiantes_programa_id_foreign` FOREIGN KEY (`programa_id`) REFERENCES `programas` (`id`),
  CONSTRAINT `estudiantes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiantes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `estudiantes` WRITE;
/*!40000 ALTER TABLE `estudiantes` DISABLE KEYS */;
INSERT INTO `estudiantes` VALUES
(1,4,5,'70000001','Ana Lucía','Quispe Mamani',3,'examen',2025,'activo','2026-11-21 05:29:04','2026-11-21 05:29:04'),
(2,5,5,'70000002','Carlos','Huamán Ccori',1,'examen',2026,'activo','2026-11-21 05:29:05','2026-11-21 05:29:05'),
(3,6,5,'70000003','Pedro','Condori Apaza',3,'examen',2025,'retirado','2026-11-21 05:29:05','2026-11-21 05:29:05'),
(4,7,5,'70000004','Rosa','Mamani Huillca',2,'examen',2026,'activo','2026-11-21 05:29:05','2026-11-21 05:29:05'),
(5,8,5,'70000005','Luis','Ccahua Puma',1,'examen',2026,'activo','2026-11-21 05:29:06','2026-11-21 05:29:06');
/*!40000 ALTER TABLE `estudiantes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `fichas_notas`
--

DROP TABLE IF EXISTS `fichas_notas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fichas_notas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `estudiante_id` bigint(20) unsigned NOT NULL,
  `periodo_id` bigint(20) unsigned NOT NULL,
  `generada_en` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fichas_notas_estudiante_id_periodo_id_unique` (`estudiante_id`,`periodo_id`),
  KEY `fichas_notas_periodo_id_foreign` (`periodo_id`),
  CONSTRAINT `fichas_notas_estudiante_id_foreign` FOREIGN KEY (`estudiante_id`) REFERENCES `estudiantes` (`id`),
  CONSTRAINT `fichas_notas_periodo_id_foreign` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fichas_notas`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `fichas_notas` WRITE;
/*!40000 ALTER TABLE `fichas_notas` DISABLE KEYS */;
INSERT INTO `fichas_notas` VALUES
(1,1,2,'2026-11-21 00:42:05','2026-11-21 05:42:05','2026-11-21 05:42:05'),
(2,4,2,'2026-11-21 00:42:05','2026-11-21 05:42:05','2026-11-21 05:42:05');
/*!40000 ALTER TABLE `fichas_notas` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `matricula_detalles`
--

DROP TABLE IF EXISTS `matricula_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `matricula_detalles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `matricula_id` bigint(20) unsigned NOT NULL,
  `curso_id` bigint(20) unsigned NOT NULL,
  `tipo` enum('regular','repitencia') NOT NULL,
  `pendiente_pago` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `matricula_detalles_matricula_id_curso_id_unique` (`matricula_id`,`curso_id`),
  KEY `matricula_detalles_curso_id_foreign` (`curso_id`),
  CONSTRAINT `matricula_detalles_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`),
  CONSTRAINT `matricula_detalles_matricula_id_foreign` FOREIGN KEY (`matricula_id`) REFERENCES `matriculas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matricula_detalles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `matricula_detalles` WRITE;
/*!40000 ALTER TABLE `matricula_detalles` DISABLE KEYS */;
INSERT INTO `matricula_detalles` VALUES
(1,1,146,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(2,1,148,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(3,1,145,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(4,1,150,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(5,1,149,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(6,1,147,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(7,2,151,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(8,2,155,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(9,2,156,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(10,2,154,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(11,2,152,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(12,2,153,'regular',0,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(13,3,146,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(14,3,148,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(15,3,145,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(16,3,150,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(17,3,149,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(18,3,147,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(19,4,146,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(20,4,148,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(21,4,145,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(22,4,150,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(23,4,149,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(24,4,147,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(25,5,151,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(26,5,155,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(27,5,156,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(28,5,154,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(29,5,152,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(30,5,153,'regular',0,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(31,6,146,'regular',0,'2026-11-21 05:29:06','2026-11-21 05:29:06'),
(32,6,148,'regular',0,'2026-11-21 05:29:06','2026-11-21 05:29:06'),
(33,6,145,'regular',0,'2026-11-21 05:29:06','2026-11-21 05:29:06'),
(34,6,150,'regular',0,'2026-11-21 05:29:06','2026-11-21 05:29:06'),
(35,6,149,'regular',0,'2026-11-21 05:29:06','2026-11-21 05:29:06'),
(36,6,147,'regular',0,'2026-11-21 05:29:06','2026-11-21 05:29:06');
/*!40000 ALTER TABLE `matricula_detalles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `matriculas`
--

DROP TABLE IF EXISTS `matriculas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `matriculas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `estudiante_id` bigint(20) unsigned NOT NULL,
  `periodo_id` bigint(20) unsigned NOT NULL,
  `ciclo` tinyint(3) unsigned NOT NULL,
  `estado` enum('pendiente','pagada','confirmada','observada','anulada') NOT NULL DEFAULT 'pendiente',
  `montos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`montos`)),
  `fecha_matricula` datetime NOT NULL,
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `matriculas_estudiante_id_periodo_id_unique` (`estudiante_id`,`periodo_id`),
  KEY `matriculas_periodo_id_foreign` (`periodo_id`),
  KEY `matriculas_periodo_id_estado_index` (`periodo_id`,`estado`),
  CONSTRAINT `matriculas_estudiante_id_foreign` FOREIGN KEY (`estudiante_id`) REFERENCES `estudiantes` (`id`),
  CONSTRAINT `matriculas_periodo_id_foreign` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matriculas`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `matriculas` WRITE;
/*!40000 ALTER TABLE `matriculas` DISABLE KEYS */;
INSERT INTO `matriculas` VALUES
(1,1,1,1,'confirmada',NULL,'2025-10-21 00:00:00',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(2,1,2,2,'confirmada',NULL,'2026-04-21 00:00:00',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(3,3,1,1,'confirmada',NULL,'2025-10-21 00:00:00',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(4,4,2,1,'confirmada',NULL,'2026-04-21 00:00:00',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(5,4,3,2,'pagada',NULL,'2026-11-11 00:00:00',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(6,5,3,1,'pendiente',NULL,'2026-11-11 00:00:00',NULL,'2026-11-21 05:29:06','2026-11-21 05:29:06');
/*!40000 ALTER TABLE `matriculas` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'0001_01_01_000000_create_users_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2026_11_18_000001_create_programas_table',1),
(5,'2026_11_18_000002_create_periodos_table',1),
(6,'2026_11_18_000003_create_cursos_table',1),
(7,'2026_11_18_000004_create_estudiantes_table',1),
(8,'2026_11_18_000005_create_matriculas_table',1),
(9,'2026_11_18_000006_create_matricula_detalles_table',1),
(10,'2026_11_18_000007_create_pagos_table',1),
(11,'2026_11_18_000008_create_fichas_notas_table',1),
(12,'2026_11_18_000009_create_notas_table',1),
(13,'2026_11_18_000010_create_auditoria_table',1),
(14,'2026_11_23_000011_create_configuraciones_table',2),
(15,'2026_11_24_000012_add_pendiente_pago_to_matricula_detalles_table',3),
(17,'2026_12_01_000013_add_indices_rendimiento',4),
(19,'2026_12_02_000014_add_montos_to_matriculas_table',5),
(21,'2026_12_02_000015_add_asistente_consentido_at_to_users_table',6),
(22,'2026_12_02_000016_create_personal_access_tokens_table',7),
(23,'2026_12_02_000017_create_integracion_tables',7);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notas`
--

DROP TABLE IF EXISTS `notas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `estudiante_id` bigint(20) unsigned NOT NULL,
  `curso_id` bigint(20) unsigned NOT NULL,
  `periodo_id` bigint(20) unsigned NOT NULL,
  `nota` decimal(4,2) NOT NULL,
  `estado` enum('aprobado','desaprobado') NOT NULL,
  `origen` varchar(15) NOT NULL DEFAULT 'manual',
  `acta_codigo` varchar(40) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `notas_estudiante_id_curso_id_periodo_id_unique` (`estudiante_id`,`curso_id`,`periodo_id`),
  KEY `notas_curso_id_foreign` (`curso_id`),
  KEY `notas_periodo_id_foreign` (`periodo_id`),
  KEY `notas_estudiante_id_estado_index` (`estudiante_id`,`estado`),
  CONSTRAINT `notas_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`),
  CONSTRAINT `notas_estudiante_id_foreign` FOREIGN KEY (`estudiante_id`) REFERENCES `estudiantes` (`id`),
  CONSTRAINT `notas_periodo_id_foreign` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notas`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notas` WRITE;
/*!40000 ALTER TABLE `notas` DISABLE KEYS */;
INSERT INTO `notas` VALUES
(1,1,146,1,14.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(2,1,148,1,15.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(3,1,145,1,16.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(4,1,150,1,17.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(5,1,149,1,10.00,'desaprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(6,1,147,1,15.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(7,1,151,2,14.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(8,1,155,2,15.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(9,1,156,2,16.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(10,1,154,2,17.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(11,1,152,2,11.00,'desaprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(12,1,153,2,15.00,'aprobado','manual',NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(13,3,146,1,9.00,'desaprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(14,3,148,1,7.00,'desaprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(15,3,145,1,8.00,'desaprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(16,3,150,1,17.00,'aprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(17,3,149,1,6.00,'desaprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(18,3,147,1,10.00,'desaprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(19,4,146,2,14.00,'aprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(20,4,148,2,15.00,'aprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(21,4,145,2,16.00,'aprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(22,4,150,2,17.00,'aprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(23,4,149,2,14.00,'aprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(24,4,147,2,15.00,'aprobado','manual',NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05');
/*!40000 ALTER TABLE `notas` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pagos`
--

DROP TABLE IF EXISTS `pagos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `estudiante_id` bigint(20) unsigned NOT NULL,
  `periodo_id` bigint(20) unsigned NOT NULL,
  `matricula_id` bigint(20) unsigned DEFAULT NULL,
  `tipo` enum('ficha_notas','matricula','repitencia') NOT NULL,
  `monto` decimal(8,2) NOT NULL,
  `fecha_pago` datetime NOT NULL,
  `n_operacion` varchar(30) NOT NULL,
  `comprobante` varchar(255) NOT NULL,
  `motivo_rechazo` varchar(255) DEFAULT NULL,
  `estado` enum('pendiente','confirmado','rechazado') NOT NULL DEFAULT 'pendiente',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pagos_estudiante_id_foreign` (`estudiante_id`),
  KEY `pagos_periodo_id_foreign` (`periodo_id`),
  KEY `pagos_matricula_id_foreign` (`matricula_id`),
  KEY `pagos_estado_periodo_id_index` (`estado`,`periodo_id`),
  KEY `pagos_n_operacion_index` (`n_operacion`),
  CONSTRAINT `pagos_estudiante_id_foreign` FOREIGN KEY (`estudiante_id`) REFERENCES `estudiantes` (`id`),
  CONSTRAINT `pagos_matricula_id_foreign` FOREIGN KEY (`matricula_id`) REFERENCES `matriculas` (`id`),
  CONSTRAINT `pagos_periodo_id_foreign` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pagos` WRITE;
/*!40000 ALTER TABLE `pagos` DISABLE KEYS */;
INSERT INTO `pagos` VALUES
(1,1,1,1,'matricula',100.00,'2025-10-21 00:00:00','OP-700000011','vouchers/demo/voucher-demo.pdf',NULL,'confirmado','2026-11-21 05:29:04','2026-11-21 05:29:04'),
(2,1,2,2,'matricula',100.00,'2026-04-21 00:00:00','OP-700000012','vouchers/demo/voucher-demo.pdf',NULL,'confirmado','2026-11-21 05:29:04','2026-11-21 05:29:04'),
(3,3,1,3,'matricula',100.00,'2025-10-21 00:00:00','OP-700000031','vouchers/demo/voucher-demo.pdf',NULL,'confirmado','2026-11-21 05:29:05','2026-11-21 05:29:05'),
(4,4,2,4,'matricula',100.00,'2026-04-21 00:00:00','OP-700000041','vouchers/demo/voucher-demo.pdf',NULL,'confirmado','2026-11-21 05:29:05','2026-11-21 05:29:05'),
(5,4,3,5,'ficha_notas',1.00,'2026-11-11 00:00:00','OP-100201','vouchers/demo/voucher-demo.pdf',NULL,'confirmado','2026-11-21 05:29:05','2026-11-21 05:29:05'),
(6,4,3,5,'matricula',100.00,'2026-11-11 00:00:00','OP-100201','vouchers/demo/voucher-demo.pdf',NULL,'confirmado','2026-11-21 05:29:05','2026-11-21 05:29:05'),
(7,5,3,6,'matricula',100.00,'2026-11-11 00:00:00','OP-100355','vouchers/demo/voucher-demo.pdf',NULL,'pendiente','2026-11-21 05:29:06','2026-11-21 05:29:06');
/*!40000 ALTER TABLE `pagos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `periodos`
--

DROP TABLE IF EXISTS `periodos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `periodos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(10) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `fecha_inicio_matricula` date NOT NULL,
  `fecha_fin_matricula` date NOT NULL,
  `estado` enum('activo','inactivo','cerrado') NOT NULL DEFAULT 'inactivo',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `periodos_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `periodos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `periodos` WRITE;
/*!40000 ALTER TABLE `periodos` DISABLE KEYS */;
INSERT INTO `periodos` VALUES
(1,'2025-2','2025-10-21','2026-03-21','2025-10-21','2025-11-06','cerrado','2026-11-21 05:29:04','2026-11-21 05:29:04'),
(2,'2026-1','2026-04-21','2026-09-21','2026-04-21','2026-05-06','cerrado','2026-11-21 05:29:04','2026-11-21 05:29:04'),
(3,'2026-2','2026-11-01','2027-03-21','2026-11-11','2026-12-11','activo','2026-11-21 05:29:04','2026-11-21 05:29:04');
/*!40000 ALTER TABLE `periodos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `programas`
--

DROP TABLE IF EXISTS `programas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `programas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `duracion_ciclos` tinyint(3) unsigned NOT NULL DEFAULT 6,
  `estado` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `programas_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programas`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `programas` WRITE;
/*!40000 ALTER TABLE `programas` DISABLE KEYS */;
INSERT INTO `programas` VALUES
(1,'Producción Agropecuaria',NULL,6,1,'2026-11-21 05:29:02','2026-11-21 05:29:02'),
(2,'Mecánica de Producción Industrial',NULL,6,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(3,'Electrónica Industrial',NULL,6,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(4,'Operaciones Mineras',NULL,6,1,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(5,'Arquitectura de Plataformas y Servicios de Tecnologías de la Información',NULL,6,1,'2026-11-21 05:29:03','2026-11-21 05:29:03');
/*!40000 ALTER TABLE `programas` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
('LX0pZyb6T5VuJBSJFdAdoLv3W11boJnWhGu0yrUw',1,'127.0.0.1','Mozilla/5.0 (X11; Linux x86_64; rv:153.0) Gecko/20100101 Firefox/153.0','YTo2OntzOjY6Il90b2tlbiI7czo0MDoiWnlYUDVMWDFLTXlqdW40TFBlRGFmV1NTbXF1RTFyV3ZlbzZwNnVnRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MDp7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjlkZTI0Y2RmMmVhYmMyYzA2ZDRkNWQ5ZTBlNDM4NmJmMDhhMzlkYjUyY2NjM2RlZTRjNWFmYjcyMDliZDg5OGUiO30=',1796916188);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','secretaria','tesoreria','estudiante') NOT NULL DEFAULT 'estudiante',
  `estado` tinyint(1) NOT NULL DEFAULT 1,
  `asistente_consentido_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'Administrador Demo','admin@iestp.test',NULL,'$2y$12$iahFOpcSg.FjxcTw8vPRZ.L0yYOMuS9JL1SiAtbDSZ9ilOmIxReJy','admin',1,NULL,NULL,'2026-11-21 05:29:03','2026-11-21 05:29:03'),
(2,'Secretaría Académica Demo','secretaria@iestp.test',NULL,'$2y$12$cvDuNeO1/V7GYD3Sz1pEr.ywNb0TrNbi.BoAkqVuVU9gepdhE6JP6','secretaria',1,NULL,NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(3,'Tesorería Demo','tesoreria@iestp.test',NULL,'$2y$12$SOTdweXCQUkFx/2fqbqN7OsbJQBVv5e5F2GrWS8Zd55dOXq/HKYxG','tesoreria',1,NULL,NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(4,'Ana Lucía Quispe Mamani','estudiante@iestp.test',NULL,'$2y$12$F4H.uR54rmGbWS.rSbZ9r.r3ug4QOUHvU3JFXt09kVWPuDVCLMvoG','estudiante',1,NULL,NULL,'2026-11-21 05:29:04','2026-11-21 05:29:04'),
(5,'Carlos Huamán Ccori','ingresante@iestp.test',NULL,'$2y$12$2MdP4RlREau7DSGNcXfFZO1cKoLWJQms/kNEzeiIgGh0cOPpbXaIS','estudiante',1,NULL,NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(6,'Pedro Condori Apaza','retirado@iestp.test',NULL,'$2y$12$1lnBkh9d7K6fqZTeorDHj.libGB7SOsjsCV3hRyNfXivEgQDJMsxO','estudiante',1,NULL,NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(7,'Rosa Mamani Huillca','rosa@iestp.test',NULL,'$2y$12$8HWS4DOPPepSY78I9W13r.KLac3Kh2cnLmhFPWH6zheauLrU4eeMm','estudiante',1,NULL,NULL,'2026-11-21 05:29:05','2026-11-21 05:29:05'),
(8,'Luis Ccahua Puma','luis@iestp.test',NULL,'$2y$12$2.eymFbWcsZ3IkIF2oEGs.w8P.5HkLCiYgF6dbhvo9W2943Lk/fiu','estudiante',1,NULL,NULL,'2026-11-21 05:29:06','2026-11-21 05:29:06');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'bd_matriculas'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-11 13:03:38
