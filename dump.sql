-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: batch_1_dont_drop
-- ------------------------------------------------------
-- Server version	8.0.43-0ubuntu0.22.04.1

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
-- Table structure for table `AUTHOR`
--

DROP TABLE IF EXISTS `AUTHOR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AUTHOR` (
  `Author_id` int NOT NULL,
  `Name` varchar(20) DEFAULT NULL,
  `Email` varchar(30) DEFAULT NULL,
  `Phone_Number` varchar(20) DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Author_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AUTHOR`
--

LOCK TABLES `AUTHOR` WRITE;
/*!40000 ALTER TABLE `AUTHOR` DISABLE KEYS */;
INSERT INTO `AUTHOR` VALUES (12,'SS.RAMAN','SR PUBLISHERS@gmail.com','1234567899','Available'),(13,'SK.RAMAJUAM','SR PUBLISHERS@gmail.com','1234597899','Available'),(14,'SS.SATHYAN','SR PUBLISHERS@gmail.com','1233367899','Available'),(15,'SKS MATHAY','SR PUBLISHERS@gmail.com','1434567899','Available'),(16,'VELAYUTHAN','SR PUBLISHERS@gmail.com','1334567899','Available');
/*!40000 ALTER TABLE `AUTHOR` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Available_Books`
--

DROP TABLE IF EXISTS `Available_Books`;
/*!50001 DROP VIEW IF EXISTS `Available_Books`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Available_Books` AS SELECT 
 1 AS `Book_Id`,
 1 AS `Title`,
 1 AS `MRP`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `BOOK`
--

DROP TABLE IF EXISTS `BOOK`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOK` (
  `Book_Id` int NOT NULL,
  `Title` varchar(20) DEFAULT NULL,
  `Language_Id` int DEFAULT NULL,
  `MRP` decimal(10,2) DEFAULT NULL,
  `Publisher_Id` int DEFAULT NULL,
  `Published_Date` varchar(20) DEFAULT NULL,
  `Volume` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Book_Id`),
  KEY `Language_Id` (`Language_Id`),
  KEY `Publisher_Id` (`Publisher_Id`),
  KEY `index_1` (`Book_Id`),
  CONSTRAINT `BOOK_ibfk_1` FOREIGN KEY (`Language_Id`) REFERENCES `LANGUAGE` (`Language_id`),
  CONSTRAINT `BOOK_ibfk_2` FOREIGN KEY (`Publisher_Id`) REFERENCES `PUBLISHER` (`Publisher_id`),
  CONSTRAINT `BOOK_chk_1` CHECK ((`MRP` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOK`
--

LOCK TABLES `BOOK` WRITE;
/*!40000 ALTER TABLE `BOOK` DISABLE KEYS */;
INSERT INTO `BOOK` VALUES (1,'hello',12,1111.00,21,'2025-09-03',3,'NOT AVAILABLE'),(2,'land of wowzers',13,2.01,22,'2025-6-10',7,'AVAILABLE'),(3,'land of hungry',14,2.00,23,'2025-6-10',6,'AVAILABLE'),(4,'land of lands',15,14.00,24,'2025-6-10',4,'AVAILABLE'),(5,'land of mountains',16,13.22,25,'2025-6-10',1,'ISSUED'),(6,'Title',15,90.10,21,'2025-9-8',2,'AVAILABLE');
/*!40000 ALTER TABLE `BOOK` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`s4b1`@`localhost`*/ /*!50003 TRIGGER `trg1` BEFORE INSERT ON `BOOK` FOR EACH ROW begin  if new.MRP <=0 then  signal sqlstate '45000' set message_text='MRP should be greater than 0'; end if; end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `BOOK_AUTHOR`
--

DROP TABLE IF EXISTS `BOOK_AUTHOR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOK_AUTHOR` (
  `BA_id` int NOT NULL,
  `Book_id` int DEFAULT NULL,
  `Author_id` int DEFAULT NULL,
  PRIMARY KEY (`BA_id`),
  KEY `Book_id` (`Book_id`),
  KEY `Author_id` (`Author_id`),
  CONSTRAINT `BOOK_AUTHOR_ibfk_1` FOREIGN KEY (`Book_id`) REFERENCES `BOOK` (`Book_Id`),
  CONSTRAINT `BOOK_AUTHOR_ibfk_2` FOREIGN KEY (`Author_id`) REFERENCES `AUTHOR` (`Author_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOK_AUTHOR`
--

LOCK TABLES `BOOK_AUTHOR` WRITE;
/*!40000 ALTER TABLE `BOOK_AUTHOR` DISABLE KEYS */;
INSERT INTO `BOOK_AUTHOR` VALUES (121,1,12),(123,2,13),(124,3,14),(125,4,15),(126,5,16);
/*!40000 ALTER TABLE `BOOK_AUTHOR` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `BOOK_ISSUE`
--

DROP TABLE IF EXISTS `BOOK_ISSUE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOK_ISSUE` (
  `Issue_Id` int NOT NULL,
  `Date_Of_Issue` varchar(20) DEFAULT NULL,
  `Book_id` int DEFAULT NULL,
  `Member_id` int DEFAULT NULL,
  `Expected_Date_Of_Return` varchar(20) DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `id` int DEFAULT NULL,
  PRIMARY KEY (`Issue_Id`),
  KEY `Book_id` (`Book_id`),
  KEY `Member_id` (`Member_id`),
  KEY `id` (`id`),
  CONSTRAINT `BOOK_ISSUE_ibfk_1` FOREIGN KEY (`Book_id`) REFERENCES `BOOK` (`Book_Id`),
  CONSTRAINT `BOOK_ISSUE_ibfk_2` FOREIGN KEY (`Member_id`) REFERENCES `MEMBER` (`Member_id`),
  CONSTRAINT `BOOK_ISSUE_ibfk_3` FOREIGN KEY (`id`) REFERENCES `LATE_FEE_RULE` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOK_ISSUE`
--

LOCK TABLES `BOOK_ISSUE` WRITE;
/*!40000 ALTER TABLE `BOOK_ISSUE` DISABLE KEYS */;
INSERT INTO `BOOK_ISSUE` VALUES (89,'12-09-2025',1,111,'12-30-2025','Available',12),(90,'12-09-2025',2,112,'12-30-2026','Available',13),(91,'12-09-2025',3,113,'12-30-2026','Available',14),(92,'12-09-2025',4,114,'12-30-2026','Available',15),(93,'12-09-2025',5,115,'12-30-2026','ISSUED',16);
/*!40000 ALTER TABLE `BOOK_ISSUE` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`s4b1`@`localhost`*/ /*!50003 TRIGGER `trg2` AFTER UPDATE ON `BOOK_ISSUE` FOR EACH ROW begin update BOOK set Status="ISSUED" where Book_Id=new.Book_id;  end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `BOOK_RETURN`
--

DROP TABLE IF EXISTS `BOOK_RETURN`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOK_RETURN` (
  `BR_id` int NOT NULL,
  `Issue_id` int DEFAULT NULL,
  `Actual_Date_Of_Return` varchar(20) DEFAULT NULL,
  `LateDays` varchar(20) DEFAULT NULL,
  `id` int DEFAULT NULL,
  PRIMARY KEY (`BR_id`),
  KEY `Issue_id` (`Issue_id`),
  KEY `id` (`id`),
  CONSTRAINT `BOOK_RETURN_ibfk_1` FOREIGN KEY (`Issue_id`) REFERENCES `BOOK_ISSUE` (`Issue_Id`),
  CONSTRAINT `BOOK_RETURN_ibfk_2` FOREIGN KEY (`id`) REFERENCES `LATE_FEE_RULE` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOK_RETURN`
--

LOCK TABLES `BOOK_RETURN` WRITE;
/*!40000 ALTER TABLE `BOOK_RETURN` DISABLE KEYS */;
INSERT INTO `BOOK_RETURN` VALUES (61,89,'12-09-2025','12-30-2026',13),(62,91,'12-09-2025','12-30-2026',14),(63,92,'12-09-2025','12-30-2026',15),(64,93,'12-09-2025','12-30-2026',16);
/*!40000 ALTER TABLE `BOOK_RETURN` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Employee1`
--

DROP TABLE IF EXISTS `Employee1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Employee1` (
  `Name` varchar(20) DEFAULT NULL,
  `Departement` varchar(20) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `Year_of_Experience` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Employee1`
--

LOCK TABLES `Employee1` WRITE;
/*!40000 ALTER TABLE `Employee1` DISABLE KEYS */;
INSERT INTO `Employee1` VALUES ('Abhishek Pawar','Production',45000.00,1),('Pranav Deshmukh','HR',59900.00,3),('Shubham Mahale','Accounts',57000.00,2),('Aakash Singh','Development',7200.00,2);
/*!40000 ALTER TABLE `Employee1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Employee2`
--

DROP TABLE IF EXISTS `Employee2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Employee2` (
  `Name` varchar(20) DEFAULT NULL,
  `Departement` varchar(20) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `Year_of_Experience` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Employee2`
--

LOCK TABLES `Employee2` WRITE;
/*!40000 ALTER TABLE `Employee2` DISABLE KEYS */;
INSERT INTO `Employee2` VALUES ('Prashant Wagh','R&D',49000.00,1),('Abhishek Pawar','Production',45000.00,1),('Gautam Jain','Development',56000.00,4),('Shubham Mahale','Accounts',57000.00,2);
/*!40000 ALTER TABLE `Employee2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `LANGUAGE`
--

DROP TABLE IF EXISTS `LANGUAGE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LANGUAGE` (
  `Language_id` int NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `LANGUAGE`
--

LOCK TABLES `LANGUAGE` WRITE;
/*!40000 ALTER TABLE `LANGUAGE` DISABLE KEYS */;
INSERT INTO `LANGUAGE` VALUES (12,'Malyalam'),(13,'Malyalam'),(14,'Tamil'),(15,'Malyalam'),(16,'English'),(45,'Hindi');
/*!40000 ALTER TABLE `LANGUAGE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `LATE_FEE_RULE`
--

DROP TABLE IF EXISTS `LATE_FEE_RULE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LATE_FEE_RULE` (
  `id` int NOT NULL,
  `FromDays` varchar(20) DEFAULT NULL,
  `ToDays` varchar(20) DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `LATE_FEE_RULE`
--

LOCK TABLES `LATE_FEE_RULE` WRITE;
/*!40000 ALTER TABLE `LATE_FEE_RULE` DISABLE KEYS */;
INSERT INTO `LATE_FEE_RULE` VALUES (12,'12-07-2025','12-10-2025',1200.00),(13,'14-07-2025','10-10-2025',12.00),(14,'17-20-2025','09-11-2025',120.00),(15,'18-21-2025','08-12-2025',1289.00),(16,'19-22-2025','07-10-2025',1290.00);
/*!40000 ALTER TABLE `LATE_FEE_RULE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MEMBER`
--

DROP TABLE IF EXISTS `MEMBER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MEMBER` (
  `Member_id` int NOT NULL,
  `Name` varchar(20) DEFAULT NULL,
  `Branch_Code` varchar(20) DEFAULT NULL,
  `Roll_Number` int DEFAULT NULL,
  `Phone_Number` decimal(10,0) DEFAULT NULL,
  `Email_Id` varchar(20) DEFAULT NULL,
  `Date_of_Join` varchar(20) DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MEMBER`
--

LOCK TABLES `MEMBER` WRITE;
/*!40000 ALTER TABLE `MEMBER` DISABLE KEYS */;
INSERT INTO `MEMBER` VALUES (111,'Rahul','CSE',89,9867453234,'hELLO@gmail.com','12-06-2025','Available'),(112,'Rihul','CSE',90,9867453234,'hddd@gmail.com','12-09-2025','Available'),(113,'Rohpl','S48',91,9767453234,'rohp@gmail.com','12-08-2025','Available'),(114,'Rehhl','S49',92,9167453234,'hyO@gmail.com','12-12-2025','Available'),(115,'heuil','S47',93,9667453234,'hpppO@gmail.com','12-3-2025','Available');
/*!40000 ALTER TABLE `MEMBER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PUBLISHER`
--

DROP TABLE IF EXISTS `PUBLISHER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PUBLISHER` (
  `Publisher_id` int NOT NULL,
  `Name` varchar(20) DEFAULT NULL,
  `Address` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Publisher_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PUBLISHER`
--

LOCK TABLES `PUBLISHER` WRITE;
/*!40000 ALTER TABLE `PUBLISHER` DISABLE KEYS */;
INSERT INTO `PUBLISHER` VALUES (12,'fsdfd','fdfsdfsda'),(21,'SR PUB','kuthuparmaba 123'),(22,'SG PUB','Kannur 16044'),(23,'So PUB','Kannur 16044'),(24,'Sk PUB','Kannur 16044'),(25,'Sp PUB','Kannur 16044'),(26,'Sp tyu','Kannur 697976');
/*!40000 ALTER TABLE `PUBLISHER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `Available_Books`
--

/*!50001 DROP VIEW IF EXISTS `Available_Books`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`s4b1`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `Available_Books` AS select `BOOK`.`Book_Id` AS `Book_Id`,`BOOK`.`Title` AS `Title`,`BOOK`.`MRP` AS `MRP` from `BOOK` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-17 15:14:03
