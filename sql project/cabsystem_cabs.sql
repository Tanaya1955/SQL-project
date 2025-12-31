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
-- Table structure for table `cabs`
--

DROP TABLE IF EXISTS `cabs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cabs` (
  `cab_id` int NOT NULL AUTO_INCREMENT,
  `driver_id` int DEFAULT NULL,
  `vehicle_type` varchar(20) NOT NULL,
  `vehicle_number` varchar(15) NOT NULL,
  `vehicle_model` varchar(50) NOT NULL,
  `is_available` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`cab_id`),
  KEY `driver_id` (`driver_id`),
  CONSTRAINT `cabs_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`driver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cabs`
--

LOCK TABLES `cabs` WRITE;
/*!40000 ALTER TABLE `cabs` DISABLE KEYS */;
INSERT INTO `cabs` VALUES (1,1,'Sedan','CAB001A','Toyota Camry 2023',1),(2,2,'SUV','CAB002B','Honda CR-V 2023',1),(3,3,'Sedan','CAB003C','Nissan Altima 2022',1),(4,4,'Premium','CAB004D','BMW 3 Series 2024',1),(5,5,'SUV','CAB005E','Toyota RAV4 2023',1),(6,6,'Hatchback','CAB006F','Honda Civic 2022',1),(7,1,'Sedan','CAB001A','Toyota Camry 2023',1),(8,2,'SUV','CAB002B','Honda CR-V 2023',1),(9,3,'Sedan','CAB003C','Nissan Altima 2022',1),(10,4,'Premium','CAB004D','BMW 3 Series 2024',1),(11,5,'SUV','CAB005E','Toyota RAV4 2023',1),(12,6,'Hatchback','CAB006F','Honda Civic 2022',1),(13,1,'Sedan','CAB001A','Toyota Camry 2023',1),(14,2,'SUV','CAB002B','Honda CR-V 2023',1),(15,3,'Sedan','CAB003C','Nissan Altima 2022',1),(16,4,'Premium','CAB004D','BMW 3 Series 2024',1),(17,5,'SUV','CAB005E','Toyota RAV4 2023',1),(18,6,'Hatchback','CAB006F','Honda Civic 2022',1),(19,1,'Sedan','CAB001A','Toyota Camry 2023',1),(20,2,'SUV','CAB002B','Honda CR-V 2023',1),(21,3,'Sedan','CAB003C','Nissan Altima 2022',1),(22,4,'Premium','CAB004D','BMW 3 Series 2024',1),(23,5,'SUV','CAB005E','Toyota RAV4 2023',1),(24,6,'Hatchback','CAB006F','Honda Civic 2022',1);
/*!40000 ALTER TABLE `cabs` ENABLE KEYS */;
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
