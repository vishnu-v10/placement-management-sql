-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: placements_management
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `applications` (
  `APP_ID` int NOT NULL AUTO_INCREMENT,
  `STUD_ID` int NOT NULL,
  `JOB_ID` int NOT NULL,
  `DEADLINE` varchar(20) NOT NULL,
  `STATUS` varchar(20) NOT NULL,
  PRIMARY KEY (`APP_ID`),
  UNIQUE KEY `unique_application` (`STUD_ID`,`JOB_ID`),
  KEY `JOB_ID` (`JOB_ID`),
  CONSTRAINT `applications_ibfk_1` FOREIGN KEY (`STUD_ID`) REFERENCES `students` (`STUD_ID`),
  CONSTRAINT `applications_ibfk_2` FOREIGN KEY (`JOB_ID`) REFERENCES `jobs` (`JOB_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
INSERT INTO `applications` VALUES (9,1,5,'21 MAY 2026','PENDING'),(10,2,6,'4 MARCH 2026','PENDING'),(11,3,7,'20 FEB 2026','SHORTLISTED'),(12,4,8,'7 JUNE 2026','PENDING'),(13,5,1,'30 JAN 2026','SELECTED'),(14,6,2,'11 FEB 2026','SELECTED'),(15,7,3,'04 JAN 2026','REJECTED'),(16,8,4,'21 FEB 2026','REJECTED');
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `companies` (
  `COMP_ID` int NOT NULL AUTO_INCREMENT,
  `COMP_NAME` varchar(10) NOT NULL,
  `LOCATION` varchar(20) NOT NULL,
  `PACKAGE` varchar(10) NOT NULL,
  `ELIGIBILITY_CGPA` decimal(4,2) NOT NULL,
  PRIMARY KEY (`COMP_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `companies`
--

LOCK TABLES `companies` WRITE;
/*!40000 ALTER TABLE `companies` DISABLE KEYS */;
INSERT INTO `companies` VALUES (1,'AMAZON','MUMBAI','24LPA',9.50),(2,'DELOITE','HYDERABAD','8LPA',7.00),(3,'IBM','PUNE','12LPA',8.50),(4,'INFOSYS','MYSORE','6LPA',6.00),(5,'TCS','VIZAG','3LPA',5.00),(6,'GOOGLE','BANGLORE','20LPA',9.00),(7,'ACCENTURE','HYDERABAD','4LPA',7.00),(8,'COGNIZANT','CHENNAI','4LPA',6.00);
/*!40000 ALTER TABLE `companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `JOB_ID` int NOT NULL AUTO_INCREMENT,
  `COMP_ID` int NOT NULL,
  `ROLE` varchar(20) NOT NULL,
  `JOB_TYPE` varchar(20) NOT NULL,
  `SALARY` varchar(10) NOT NULL,
  PRIMARY KEY (`JOB_ID`),
  KEY `COMP_ID` (`COMP_ID`),
  CONSTRAINT `jobs_ibfk_1` FOREIGN KEY (`COMP_ID`) REFERENCES `companies` (`COMP_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
INSERT INTO `jobs` VALUES (1,1,'DEVELOPER','FULL TIME','24LPA'),(2,2,'TESTER','FULL TIME','8LPA'),(3,3,'DESIGNER','FULL TIME','12LPA'),(4,4,'DEVELOPER','INTERNSHIP','30K'),(5,5,'FRONTEND','FULL TIME','3LPA'),(6,6,'BACKEND','FULL TIME','20LPA'),(7,7,'FULL STACK','INTERNSHIP','30K'),(8,8,'SUPPORT','FULL TIME','3LPA');
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `offer`
--

DROP TABLE IF EXISTS `offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `offer` (
  `OFFER_ID` int NOT NULL AUTO_INCREMENT,
  `STUD_ID` int NOT NULL,
  `COMP_ID` int NOT NULL,
  `JOINING_DATE` varchar(15) NOT NULL,
  PRIMARY KEY (`OFFER_ID`),
  KEY `fk_offer_student` (`STUD_ID`),
  KEY `fk_offer_company` (`COMP_ID`),
  CONSTRAINT `fk_offer_company` FOREIGN KEY (`COMP_ID`) REFERENCES `companies` (`COMP_ID`),
  CONSTRAINT `fk_offer_student` FOREIGN KEY (`STUD_ID`) REFERENCES `students` (`STUD_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offer`
--

LOCK TABLES `offer` WRITE;
/*!40000 ALTER TABLE `offer` DISABLE KEYS */;
INSERT INTO `offer` VALUES (1,3,7,'2026-05-11'),(2,5,1,'2026-03-14'),(3,6,2,'2026-02-20');
/*!40000 ALTER TABLE `offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `STUD_ID` int NOT NULL AUTO_INCREMENT,
  `FULL_NAME` varchar(15) NOT NULL,
  `CGPA` decimal(4,2) NOT NULL,
  `BRANCH` varchar(50) NOT NULL,
  `GRAD_YEAR` int NOT NULL,
  `BACKLOGS` int NOT NULL,
  `EMAIL` varchar(50) NOT NULL,
  `SKILLS` varchar(100) NOT NULL,
  `EXPERIENCE_YEARS` int NOT NULL,
  `MOB_NO` varchar(15) NOT NULL,
  `CITY` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`STUD_ID`),
  UNIQUE KEY `EMAIL` (`EMAIL`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'Vishnu',7.15,'Information Technology',2025,0,'vishnu@gmail.com','Frontend',0,'3545235235','Vizag'),(2,'Sandeep',7.80,'Information Technology',2025,0,'gemba@gmail.com','BackEnd',0,'354342355','Vizag'),(3,'Abdul',8.56,'Information Technology',2025,0,'Debal@gmail.com','Java',0,'1543546424','Vizag'),(4,'Sanjana',7.55,'Information Technology',2025,0,'Sanjaa@gmail.com','Python',0,'3542143465','Vizag'),(5,'Divya',8.85,'Information Technology',2025,0,'Bejja@gmail.com','.Net',0,'35451542465','Tenali'),(6,'Swami',7.15,'Information Technology',2025,0,'Mantha@gmail.com','Cyber',0,'35424875235','Hyderabad'),(7,'Vinay',7.25,'Information Technology',2025,0,'Moyya@gmail.com','Java',0,'3545165754','Vizag'),(8,'Santosh',8.25,'Information Technology',2025,0,'Banda@gmail.com','Developer',0,'35216545235','Mysore');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-21 17:22:09
