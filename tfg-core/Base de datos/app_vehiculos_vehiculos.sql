-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: app_vehiculos
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `vehiculos`
--

DROP TABLE IF EXISTS `vehiculos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehiculos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ubicacion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `marca` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `año` int NOT NULL,
  `kilometraje` int NOT NULL,
  `precio_por_dia` double DEFAULT NULL,
  `precio_total` double DEFAULT NULL,
  `capacidad_pasajeros` int NOT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT '1',
  `validada` tinyint(1) NOT NULL DEFAULT '0',
  `tipo_operacion` enum('VENTA','ALQUILER') COLLATE utf8mb4_unicode_ci NOT NULL,
  `reservado` tinyint(1) NOT NULL DEFAULT '0',
  `usuario_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `matricula` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKau8rk7pxld24tunej7jq0vdbd` (`matricula`,`tipo_operacion`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `vehiculos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehiculos`
--

LOCK TABLES `vehiculos` WRITE;
/*!40000 ALTER TABLE `vehiculos` DISABLE KEYS */;
INSERT INTO `vehiculos` VALUES (159,'Como nuevo','Sevilla','Mercedes','A35',2022,54270,50,NULL,5,1,1,'ALQUILER',0,25,'2025-06-10 16:14:27','2025-06-10 16:15:05','8163HSB'),(160,'Opel en perfecto estado','Madrid','Opel','Corsa',2023,20648,NULL,20000,5,1,1,'VENTA',0,25,'2025-06-11 14:26:59','2025-06-11 14:30:59','8471MDY'),(161,'Perfecto ara viajes en familia.','Barcelona','Hyundai','Tucson',2023,120548,60,NULL,5,1,1,'ALQUILER',0,29,'2025-06-11 14:29:06','2025-06-11 14:30:58','0274KUC'),(162,'Coche amplio perfecto para viajes largos.','Sevilla','Opel','Mokka',2024,35781,40,NULL,5,1,1,'ALQUILER',0,17,'2025-06-11 14:30:46','2025-06-11 14:30:46','5173MYS'),(163,'Suv deportivo','Sevilla','Cupra','Formentor',2020,186249,50,NULL,5,1,1,'ALQUILER',0,17,'2025-06-11 14:32:58','2025-06-11 14:32:58','7371JFH');
/*!40000 ALTER TABLE `vehiculos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-12 16:54:15
