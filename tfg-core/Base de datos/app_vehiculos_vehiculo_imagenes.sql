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
-- Table structure for table `vehiculo_imagenes`
--

DROP TABLE IF EXISTS `vehiculo_imagenes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehiculo_imagenes` (
  `vehiculo_id` bigint NOT NULL,
  `url_imagen` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`vehiculo_id`,`url_imagen`),
  CONSTRAINT `vehiculo_imagenes_ibfk_1` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehiculo_imagenes`
--

LOCK TABLES `vehiculo_imagenes` WRITE;
/*!40000 ALTER TABLE `vehiculo_imagenes` DISABLE KEYS */;
INSERT INTO `vehiculo_imagenes` VALUES (159,'/api/imagenes/veh_159_08de66cd-744d-4160-9336-a4d9614b8a1e.jpg'),(159,'/api/imagenes/veh_159_5b4de16c-fac2-4016-8a86-0ba3d197af4c.jpg'),(159,'/api/imagenes/veh_159_7115ca48-20a8-46b6-b2cf-626f4553f2e2.jpg'),(159,'/api/imagenes/veh_159_74e4bf5e-f2d2-4633-a012-4753d16edac0.jpg'),(159,'/api/imagenes/veh_159_d6b4effc-dc5f-4bfe-a476-80702faba478.jpg'),(160,'/api/imagenes/veh_160_2661fd81-c544-4516-8303-d85ba9103c8d.jpg'),(160,'/api/imagenes/veh_160_38e07649-cfdf-40e7-a906-88c05b8a0d32.jpg'),(160,'/api/imagenes/veh_160_39ce9453-f489-414b-acc7-ce99dfc5aa74.jpg'),(160,'/api/imagenes/veh_160_9e0513b0-736e-4f5c-8dad-b147b8dd3aea.jpg'),(161,'/api/imagenes/veh_161_5da83f08-564e-495c-af5e-ad30aadd6b14.jpg'),(161,'/api/imagenes/veh_161_727cac99-3e85-4f79-8cdf-6cf0a26f2887.jpg'),(161,'/api/imagenes/veh_161_dd3469bf-7990-4e12-9882-1d0701f0777b.jpg'),(161,'/api/imagenes/veh_161_ee7a2732-716b-4ef4-bbae-d65c3e4d389b.jpg'),(162,'/api/imagenes/veh_162_1a281503-73f8-4101-8015-964c5df48835.jpg'),(162,'/api/imagenes/veh_162_b193c0a4-813c-4eaf-8cb5-c6cdb5b3654f.jpg'),(162,'/api/imagenes/veh_162_dc227732-dc20-4a53-9453-beb699750897.jpg'),(162,'/api/imagenes/veh_162_fe394f93-1680-4f42-aeb5-dbc5167bf284.jpg'),(163,'/api/imagenes/veh_163_48af24b5-1a74-4553-959e-3e0894a47717.jpg'),(163,'/api/imagenes/veh_163_771fd19b-b4fe-47c5-b776-46f741fe6564.jpg'),(163,'/api/imagenes/veh_163_78a900ca-c9ba-4832-8d0c-85f0290ef486.jpg'),(163,'/api/imagenes/veh_163_c36981e2-3a58-4cab-92b0-309223ea0426.jpg');
/*!40000 ALTER TABLE `vehiculo_imagenes` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-12 16:54:11
