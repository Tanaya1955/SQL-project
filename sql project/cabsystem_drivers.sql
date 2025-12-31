-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: cabsystem
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `drivers`
--

DROP TABLE IF EXISTS `drivers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drivers` (
  `driver_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `license_number` varchar(20) NOT NULL,
  `date_joined` date NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `total_trips` int DEFAULT '0',
  `average_rating` decimal(3,2) DEFAULT '0.00',
  PRIMARY KEY (`driver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drivers`
--

LOCK TABLES `drivers` WRITE;
/*!40000 ALTER TABLE `drivers` DISABLE KEYS */;
INSERT INTO `drivers` VALUES (1,'James','Miller','+1987654321','james.miller@driver.com','DL001234567','2025-09-15',1,25,4.20),(2,'Maria','Lopez','+1987654322','maria.lopez@driver.com','DL001234568','2025-09-16',1,30,4.50),(3,'William','Clark','+1987654323','william.clark@driver.com','DL001234569','2025-09-17',1,22,2.80),(4,'Patricia','Lewis','+1987654324','patricia.lewis@driver.com','DL001234570','2025-09-18',1,28,4.70),(5,'Thomas','Walker','+1987654325','thomas.walker@driver.com','DL001234571','2025-09-19',1,35,4.10),(6,'Linda','Hall','+1987654326','linda.hall@driver.com','DL001234572','2025-09-20',1,18,2.90),(7,'James','Miller','+1987654321','james.miller@driver.com','DL001234567','2025-09-15',1,25,4.20),(8,'Maria','Lopez','+1987654322','maria.lopez@driver.com','DL001234568','2025-09-16',1,30,4.50),(9,'William','Clark','+1987654323','william.clark@driver.com','DL001234569','2025-09-17',1,22,2.80),(10,'Patricia','Lewis','+1987654324','patricia.lewis@driver.com','DL001234570','2025-09-18',1,28,4.70),(11,'Thomas','Walker','+1987654325','thomas.walker@driver.com','DL001234571','2025-09-19',1,35,4.10),(12,'Linda','Hall','+1987654326','linda.hall@driver.com','DL001234572','2025-09-20',1,18,2.90),(13,'James','Miller','+1987654321','james.miller@driver.com','DL001234567','2025-09-15',1,25,4.20),(14,'Maria','Lopez','+1987654322','maria.lopez@driver.com','DL001234568','2025-09-16',1,30,4.50),(15,'William','Clark','+1987654323','william.clark@driver.com','DL001234569','2025-09-17',1,22,2.80),(16,'Patricia','Lewis','+1987654324','patricia.lewis@driver.com','DL001234570','2025-09-18',1,28,4.70),(17,'Thomas','Walker','+1987654325','thomas.walker@driver.com','DL001234571','2025-09-19',1,35,4.10),(18,'Linda','Hall','+1987654326','linda.hall@driver.com','DL001234572','2025-09-20',1,18,2.90),(19,'James','Miller','+1987654321','james.miller@driver.com','DL001234567','2025-09-15',1,25,4.20),(20,'Maria','Lopez','+1987654322','maria.lopez@driver.com','DL001234568','2025-09-16',1,30,4.50),(21,'William','Clark','+1987654323','william.clark@driver.com','DL001234569','2025-09-17',1,22,2.80),(22,'Patricia','Lewis','+1987654324','patricia.lewis@driver.com','DL001234570','2025-09-18',1,28,4.70),(23,'Thomas','Walker','+1987654325','thomas.walker@driver.com','DL001234571','2025-09-19',1,35,4.10),(24,'Linda','Hall','+1987654326','linda.hall@driver.com','DL001234572','2025-09-20',1,18,2.90),(25,'James','Miller','+1987654321','james.miller@driver.com','DL001234567','2025-09-15',1,25,4.20),(26,'Maria','Lopez','+1987654322','maria.lopez@driver.com','DL001234568','2025-09-16',1,30,4.50),(27,'William','Clark','+1987654323','william.clark@driver.com','DL001234569','2025-09-17',1,22,2.80),(28,'Patricia','Lewis','+1987654324','patricia.lewis@driver.com','DL001234570','2025-09-18',1,28,4.70),(29,'Thomas','Walker','+1987654325','thomas.walker@driver.com','DL001234571','2025-09-19',1,35,4.10),(30,'Linda','Hall','+1987654326','linda.hall@driver.com','DL001234572','2025-09-20',1,18,2.90),(31,'James','Miller','+1987654321','james.miller@driver.com','DL001234567','2025-09-15',1,25,4.20),(32,'Maria','Lopez','+1987654322','maria.lopez@driver.com','DL001234568','2025-09-16',1,30,4.50),(33,'William','Clark','+1987654323','william.clark@driver.com','DL001234569','2025-09-17',1,22,2.80),(34,'Patricia','Lewis','+1987654324','patricia.lewis@driver.com','DL001234570','2025-09-18',1,28,4.70),(35,'Thomas','Walker','+1987654325','thomas.walker@driver.com','DL001234571','2025-09-19',1,35,4.10),(36,'Linda','Hall','+1987654326','linda.hall@driver.com','DL001234572','2025-09-20',1,18,2.90),(37,'James','Miller','+1987654321','james.miller@driver.com','DL001234567','2025-09-15',1,25,4.20),(38,'Maria','Lopez','+1987654322','maria.lopez@driver.com','DL001234568','2025-09-16',1,30,4.50),(39,'William','Clark','+1987654323','william.clark@driver.com','DL001234569','2025-09-17',1,22,2.80),(40,'Patricia','Lewis','+1987654324','patricia.lewis@driver.com','DL001234570','2025-09-18',1,28,4.70),(41,'Thomas','Walker','+1987654325','thomas.walker@driver.com','DL001234571','2025-09-19',1,35,4.10),(42,'Linda','Hall','+1987654326','linda.hall@driver.com','DL001234572','2025-09-20',1,18,2.90);
/*!40000 ALTER TABLE `drivers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-31 12:47:07
