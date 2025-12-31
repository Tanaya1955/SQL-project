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
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `date_registered` date NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(2,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(3,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(4,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(5,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(6,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(7,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(8,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(9,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(10,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(11,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(12,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(13,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(14,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(15,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(16,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(17,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(18,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(19,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(20,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(21,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(22,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(23,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(24,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(25,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(26,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(27,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(28,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(29,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(30,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(31,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(32,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(33,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(34,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(35,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(36,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(37,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(38,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(39,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(40,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(41,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(42,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(43,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(44,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(45,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(46,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(47,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(48,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(49,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(50,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(51,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(52,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(53,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(54,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(55,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(56,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(57,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(58,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(59,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(60,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(61,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(62,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(63,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(64,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(65,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(66,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(67,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(68,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(69,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(70,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(71,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(72,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1),(73,'John','Smith','+1234567890','john.smith@email.com','2025-09-20',1),(74,'Sarah','Johnson','+1234567891','sarah.johnson@email.com','2025-09-21',1),(75,'Michael','Brown','+1234567892','michael.brown@email.com','2025-09-22',1),(76,'Emma','Davis','+1234567893','emma.davis@email.com','2025-09-23',1),(77,'Robert','Wilson','+1234567894','robert.wilson@email.com','2025-09-24',1),(78,'Lisa','Anderson','+1234567895','lisa.anderson@email.com','2025-09-25',1),(79,'David','Taylor','+1234567896','david.taylor@email.com','2025-10-01',1),(80,'Jennifer','Martinez','+1234567897','jennifer.martinez@email.com','2025-10-05',1);
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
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
