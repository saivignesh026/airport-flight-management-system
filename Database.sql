-- MySQL dump 10.13  Distrib 26.10.0, for macos27.0 (arm64)
--
-- Host: localhost    Database: AF_DB2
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
-- Current Database: `AF_DB2`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `AF_DB2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `AF_DB2`;

-- Remove legacy lowercase view names before restoring consistently cased views.
DROP VIEW IF EXISTS `aircraft_details`;
DROP VIEW IF EXISTS `airport_infrastructure`;
DROP VIEW IF EXISTS `booking_details`;
DROP VIEW IF EXISTS `booking_status_details`;
DROP VIEW IF EXISTS `employee_details`;
DROP VIEW IF EXISTS `flight_details`;
DROP VIEW IF EXISTS `flight_operational_details`;
DROP VIEW IF EXISTS `gate_details`;
DROP VIEW IF EXISTS `passenger_booking_details`;
DROP VIEW IF EXISTS `passenger_manifest`;
DROP VIEW IF EXISTS `role_details`;
DROP VIEW IF EXISTS `runway_details`;
DROP VIEW IF EXISTS `terminal_details`;


--
-- Table structure for table `Aircraft`
--

DROP TABLE IF EXISTS `Aircraft`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Aircraft` (
  `Aircraft_ID` int NOT NULL AUTO_INCREMENT,
  `Tail_Number` varchar(20) DEFAULT NULL,
  `Model` varchar(100) NOT NULL,
  `Capacity` int NOT NULL,
  `Airline_ID` int NOT NULL,
  PRIMARY KEY (`Aircraft_ID`),
  UNIQUE KEY `Tail_Number` (`Tail_Number`),
  KEY `Fk_Aircraft_Airline` (`Airline_ID`),
  CONSTRAINT `Fk_Aircraft_Airline` FOREIGN KEY (`Airline_ID`) REFERENCES `Airline` (`Airline_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Aircraft`
--

LOCK TABLES `Aircraft` WRITE;
/*!40000 ALTER TABLE `Aircraft` DISABLE KEYS */;
INSERT INTO `Aircraft` VALUES (1,'VT-IUZ','Airbus A321-Neo',222,1),(2,'VT-ANB','Airbus A320neo',186,2),(3,'VT-ANC','Boeing 787-9',256,2),(4,'A6-EQA','Boeing 777-300ER',354,3),(5,'A6-EQB','Airbus A380-800',519,3),(6,'VT-ANAA','Airbus A320neo',186,1),(7,'VT-ANAB','Airbus A321neo',232,1),(8,'VT-ANAC','Airbus A320neo',180,2),(9,'VT-ANAD','Airbus A321neo',220,2),(10,'VT-ANAE','Boeing 787-8',256,2),(11,'VT-ANAF','Boeing 787-9',296,2),(12,'9V-AAG','Airbus A350-900',300,4),(13,'9V-AAH','Boeing 777-300ER',354,4),(14,'9V-AAI','Airbus A380-800',519,4),(15,'A7-AAJ','Airbus A350-1000',369,5),(16,'A7-AAK','Boeing 787-10',330,5),(17,'A6-EQAL','Boeing 777-300ER',396,6),(18,'A6-EQAM','Airbus A350-900',324,6),(19,'G-AAN','Boeing 787-9',294,7),(20,'G-AAO','Airbus A330-300',277,7),(21,'D-AAP','Boeing 777-300ER',400,8),(22,'F-AAQ','Airbus A330-300',285,9),(23,'PH-AAR','Boeing 787-9',296,10),(24,'TC-AAS','Boeing 737-800',189,11),(25,'N10019','Airbus A321neo',220,12),(26,'N10020','Boeing 787-9',236,13),(27,'N10021','Airbus A350-900',369,14),(28,'C-FAW','Boeing 787-10',294,15),(29,'VH-AAX','Airbus A350-900',280,16),(30,'JA-AAY','Airbus A330-300',292,17),(31,'JA-AAZ','Boeing 737-800',189,18),(32,'B-HQBA','Airbus A330-300',285,19),(33,'HS-ABB','Boeing 787-9',274,20),(34,'9M-ABC','Airbus A330-300',275,21),(35,'PK-ABD','Boeing 777-300ER',350,22),(36,'VN-ABE','Airbus A320neo',186,23),(37,'4R-ABF','Airbus A321neo',220,24),(38,'AP-ABG','Boeing 737-800',189,25),(39,'A9C-ABH','Airbus A320neo',180,26),(40,'A4O-ABI','Boeing 787-9',280,27),(41,'9K-ABJ','Airbus A350-900',300,28),(42,'HZ-ABK','Boeing 737-800',189,29),(43,'ET-ABL','Boeing 787-9',302,30),(44,'5Y-ABM','Airbus A320neo',180,31),(45,'ZS-ABN','Boeing 737 MAX 8',189,32),(46,'ZK-ABO','Airbus A321neo',220,33),(47,'VH-ABP','Boeing 737-800',189,34),(48,'VH-ABQ','Airbus A320neo',186,35),(49,'RP-C1043','Airbus A320neo',180,36),(50,'RP-C1044','Airbus A321neo',220,37),(51,'B-3046','Boeing 737 MAX 8',189,38),(52,'B-3047','Airbus A320neo',186,39),(53,'HL-ABV','Boeing 737-800',189,40),(54,'HL-ABW','Airbus A321neo',220,41),(55,'B-3050','Boeing 737-800',189,42);
/*!40000 ALTER TABLE `Aircraft` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Aircraft_Details`
--

DROP TABLE IF EXISTS `Aircraft_Details`;
/*!50001 DROP VIEW IF EXISTS `Aircraft_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Aircraft_Details` AS SELECT 
 1 AS `Aircraft_ID`,
 1 AS `Tail_Number`,
 1 AS `Model`,
 1 AS `Capacity`,
 1 AS `Airline_ID`,
 1 AS `Airline_Name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Airline`
--

DROP TABLE IF EXISTS `Airline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Airline` (
  `Airline_ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `IATA_Code` char(2) DEFAULT NULL,
  `ICAO_Code` char(3) DEFAULT NULL,
  `Country` varchar(100) NOT NULL,
  PRIMARY KEY (`Airline_ID`),
  UNIQUE KEY `IATA_Code` (`IATA_Code`),
  UNIQUE KEY `ICAO_Code` (`ICAO_Code`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Airline`
--

LOCK TABLES `Airline` WRITE;
/*!40000 ALTER TABLE `Airline` DISABLE KEYS */;
INSERT INTO `Airline` VALUES (1,'Indigo','6E','IGO','India'),(2,'Air India','AI','AIC','India'),(3,'Emirates','EK','UAE','United Arab Emirates'),(4,'Singapore Airlines','SQ','SIA','Singapore'),(5,'Qatar Airways','QR','QTR','Qatar'),(6,'Etihad Airways','EY','ETD','United Arab Emirates'),(7,'British Airways','BA','BAW','United Kingdom'),(8,'Lufthansa','LH','DLH','Germany'),(9,'Air France','AF','AFR','France'),(10,'KLM','KL','KLM','Netherlands'),(11,'Turkish Airlines','TK','THY','Türkiye'),(12,'American Airlines','AA','AAL','United States'),(13,'Delta Air Lines','DL','DAL','United States'),(14,'United Airlines','UA','UAL','United States'),(15,'Air Canada','AC','ACA','Canada'),(16,'Qantas','QF','QFA','Australia'),(17,'Japan Airlines','JL','JAL','Japan'),(18,'All Nippon Airways','NH','ANA','Japan'),(19,'Cathay Pacific','CX','CPA','Hong Kong'),(20,'Thai Airways','TG','THA','Thailand'),(21,'Malaysia Airlines','MH','MAS','Malaysia'),(22,'Garuda Indonesia','GA','GIA','Indonesia'),(23,'Vietnam Airlines','VN','HVN','Vietnam'),(24,'SriLankan Airlines','UL','ALK','Sri Lanka'),(25,'Pakistan International Airlines','PK','PIA','Pakistan'),(26,'Gulf Air','GF','GFA','Bahrain'),(27,'Oman Air','WY','OMA','Oman'),(28,'Kuwait Airways','KU','KAC','Kuwait'),(29,'Saudia','SV','SVA','Saudi Arabia'),(30,'Ethiopian Airlines','ET','ETH','Ethiopia'),(31,'Kenya Airways','KQ','KQA','Kenya'),(32,'South African Airways','SA','SAA','South Africa'),(33,'Air New Zealand','NZ','ANZ','New Zealand'),(34,'Virgin Australia','VA','VOZ','Australia'),(35,'Jetstar Airways','JQ','JST','Australia'),(36,'Cebu Pacific','5J','CEB','Philippines'),(37,'Philippine Airlines','PR','PAL','Philippines'),(38,'China Airlines','CI','CAL','Taiwan'),(39,'EVA Air','BR','EVA','Taiwan'),(40,'Asiana Airlines','OZ','AAR','South Korea'),(41,'Korean Air','KE','KAL','South Korea'),(42,'China Eastern Airlines','MU','CES','China'),(43,'Air China','CA','CCA','China'),(44,'China Southern Airlines','CZ','CSN','China'),(45,'SpiceJet','SG','SEJ','India'),(46,'Akasa Air','QP','AKJ','India'),(47,'Alliance Air','9I','LLR','India'),(48,'Air India Express','IX','AXB','India'),(49,'Air Arabia','G9','ABY','United Arab Emirates'),(50,'flydubai','FZ','FDB','United Arab Emirates'),(51,'Wizz Air','W6','WZZ','Hungary'),(52,'Ryanair','FR','RYR','Ireland'),(53,'easyJet','U2','EZY','United Kingdom');
/*!40000 ALTER TABLE `Airline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Airport`
--

DROP TABLE IF EXISTS `Airport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Airport` (
  `Airport_ID` int NOT NULL AUTO_INCREMENT,
  `IATA_Code` varchar(3) NOT NULL,
  `Airport_Name` varchar(100) NOT NULL,
  `Airport_City` varchar(100) NOT NULL,
  `Airport_Country` varchar(100) NOT NULL,
  PRIMARY KEY (`Airport_ID`),
  UNIQUE KEY `IATA_Code` (`IATA_Code`),
  UNIQUE KEY `Airport_Name` (`Airport_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Airport`
--

LOCK TABLES `Airport` WRITE;
/*!40000 ALTER TABLE `Airport` DISABLE KEYS */;
INSERT INTO `Airport` VALUES (1,'HYD','Rajiv Gandhi International Airport','Hyderabad','India'),(2,'BOM','Chhatrapati Shivaji Maharaj International Airport','Mumbai','India'),(3,'DEL','Indira Gandhi International Airport','Delhi','India'),(4,'BLR','Kempegowda International Airport','Bengaluru','India'),(5,'MAA','Chennai International Airport','Chennai','India'),(6,'CCU','Netaji Subhas Chandra Bose International Airport','Kolkata','India'),(7,'COK','Cochin International Airport','Kochi','India'),(8,'AMD','Sardar Vallabhbhai Patel International Airport','Ahmedabad','India'),(9,'GOI','Dabolim Airport','Vasco da Gama','India'),(10,'GOX','Manohar International Airport','Mopa','India'),(11,'PNQ','Pune Airport','Pune','India'),(12,'JAI','Jaipur International Airport','Jaipur','India'),(13,'LKO','Chaudhary Charan Singh International Airport','Lucknow','India'),(14,'ATQ','Sri Guru Ram Dass Jee International Airport','Amritsar','India'),(15,'IXC','Shaheed Bhagat Singh International Airport','Chandigarh','India'),(16,'IXB','Bagdogra Airport','Bagdogra','India'),(17,'IXE','Mangaluru International Airport','Mangaluru','India'),(18,'IXJ','Jammu Airport','Jammu','India'),(19,'IXR','Birsa Munda Airport','Ranchi','India'),(20,'IXZ','Veer Savarkar International Airport','Port Blair','India'),(21,'VTZ','Visakhapatnam International Airport','Visakhapatnam','India'),(22,'VNS','Lal Bahadur Shastri International Airport','Varanasi','India'),(23,'BBI','Biju Patnaik International Airport','Bhubaneswar','India'),(24,'GAU','Lokpriya Gopinath Bordoloi International Airport','Guwahati','India'),(25,'IDR','Devi Ahilya Bai Holkar Airport','Indore','India'),(26,'BHO','Raja Bhoj Airport','Bhopal','India'),(27,'NAG','Dr. Babasaheb Ambedkar International Airport','Nagpur','India'),(28,'PAT','Jay Prakash Narayan Airport','Patna','India'),(29,'RPR','Swami Vivekananda Airport','Raipur','India'),(30,'SXR','Sheikh ul-Alam International Airport','Srinagar','India'),(31,'TRV','Thiruvananthapuram International Airport','Thiruvananthapuram','India'),(32,'CJB','Coimbatore International Airport','Coimbatore','India'),(33,'IXM','Madurai Airport','Madurai','India'),(34,'TIR','Tirupati Airport','Tirupati','India'),(35,'HBX','Hubballi Airport','Hubballi','India'),(36,'BDQ','Vadodara Airport','Vadodara','India'),(37,'RAJ','Rajkot Airport','Rajkot','India'),(38,'UDR','Maharana Pratap Airport','Udaipur','India'),(39,'JDH','Jodhpur Airport','Jodhpur','India'),(40,'JSA','Jaisalmer Airport','Jaisalmer','India'),(41,'DIB','Dibrugarh Airport','Dibrugarh','India'),(42,'IMF','Bir Tikendrajit International Airport','Imphal','India'),(43,'AGX','Agatti Airport','Agatti','India'),(44,'IXU','Aurangabad Airport','Chhatrapati Sambhajinagar','India'),(45,'RDP','Kazi Nazrul Islam Airport','Durgapur','India'),(46,'DXB','Dubai International Airport','Dubai','United Arab Emirates'),(47,'AUH','Zayed International Airport','Abu Dhabi','United Arab Emirates'),(48,'DOH','Hamad International Airport','Doha','Qatar'),(49,'SIN','Singapore Changi Airport','Singapore','Singapore'),(50,'KUL','Kuala Lumpur International Airport','Sepang','Malaysia'),(51,'BKK','Suvarnabhumi Airport','Bangkok','Thailand'),(52,'LHR','Heathrow Airport','London','United Kingdom'),(53,'HKG','Hong Kong International Airport','Hong Kong','Hong Kong'),(54,'CMB','Bandaranaike International Airport','Colombo','Sri Lanka');
/*!40000 ALTER TABLE `Airport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Airport_Infrastructure`
--

DROP TABLE IF EXISTS `Airport_Infrastructure`;
/*!50001 DROP VIEW IF EXISTS `Airport_Infrastructure`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Airport_Infrastructure` AS SELECT 
 1 AS `IATA_Code`,
 1 AS `Airport_Name`,
 1 AS `Airport_City`,
 1 AS `Terminal_Number`,
 1 AS `Terminal_Name`,
 1 AS `Terminal_Status`,
 1 AS `Gate_Number`,
 1 AS `Gate_Status`,
 1 AS `Runway_Code`,
 1 AS `Runway_Length`,
 1 AS `Runway_Status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Baggage`
--

DROP TABLE IF EXISTS `Baggage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Baggage` (
  `Baggage_ID` int NOT NULL AUTO_INCREMENT,
  `Weight_KG` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Baggage_Type` varchar(50) NOT NULL,
  `Baggage_Status` enum('Checked-In','Screened','Sorted','Loaded','In-Transit','Unloaded','Claimed','Lost') NOT NULL,
  `Booking_ID` int DEFAULT NULL,
  PRIMARY KEY (`Baggage_ID`),
  KEY `fk_Baggage_Booking` (`Booking_ID`),
  CONSTRAINT `fk_Baggage_Booking` FOREIGN KEY (`Booking_ID`) REFERENCES `Booking` (`Booking_ID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Baggage`
--

LOCK TABLES `Baggage` WRITE;
/*!40000 ALTER TABLE `Baggage` DISABLE KEYS */;
INSERT INTO `Baggage` VALUES (1,14.50,'Checked','Loaded',1),(2,18.20,'Checked','Loaded',2),(3,12.50,'Checked','Loaded',3),(4,20.00,'Checked','Loaded',4),(5,16.40,'Checked','Loaded',5),(6,11.80,'Checked','Loaded',6),(7,15.60,'Checked','Loaded',7),(8,19.30,'Checked','Loaded',8),(9,13.70,'Checked','Loaded',9),(10,17.90,'Checked','Loaded',10),(11,10.50,'Checked','Loaded',11),(12,14.20,'Checked','Loaded',12),(13,7.50,'Cabin','Screened',2),(14,8.20,'Cabin','Screened',3),(15,9.00,'Cabin','Screened',4),(16,14.50,'Checked','Loaded',13),(17,18.20,'Checked','Loaded',14),(18,12.50,'Cabin','Screened',15),(19,20.00,'Checked','Sorted',16),(20,16.40,'Checked','In-Transit',17),(21,11.80,'Checked','Checked-In',18),(22,15.60,'Checked','Unloaded',19),(23,19.30,'Cabin','Claimed',20),(24,13.70,'Checked','Lost',21),(25,17.90,'Checked','Loaded',22),(26,10.50,'Checked','Loaded',23),(27,14.20,'Checked','Loaded',24),(28,7.50,'Cabin','Screened',25),(29,8.20,'Checked','Sorted',26),(30,9.00,'Checked','In-Transit',27),(31,14.50,'Checked','Checked-In',28),(32,18.20,'Checked','Unloaded',29),(33,12.50,'Cabin','Claimed',30),(34,20.00,'Checked','Lost',31),(35,16.40,'Checked','Loaded',32),(36,11.80,'Checked','Loaded',33),(37,15.60,'Checked','Loaded',34),(38,19.30,'Cabin','Screened',35),(39,13.70,'Checked','Sorted',36),(40,17.90,'Checked','In-Transit',37),(41,10.50,'Checked','Checked-In',38),(42,14.20,'Checked','Unloaded',39),(43,7.50,'Cabin','Claimed',40),(44,8.20,'Checked','Lost',41),(45,9.00,'Checked','Loaded',42),(46,14.50,'Checked','Loaded',43),(47,18.20,'Checked','Loaded',44),(48,12.50,'Cabin','Screened',45),(49,20.00,'Checked','Sorted',46),(50,16.40,'Checked','In-Transit',47),(51,11.80,'Checked','Checked-In',48),(52,15.60,'Checked','Unloaded',49),(53,19.30,'Cabin','Claimed',50),(54,13.70,'Checked','Lost',51),(55,17.90,'Checked','Loaded',52),(56,10.50,'Checked','Loaded',53),(57,14.20,'Checked','Loaded',54),(58,7.50,'Cabin','Screened',55),(59,8.20,'Checked','Sorted',56),(60,9.00,'Checked','In-Transit',57),(61,14.50,'Checked','Checked-In',58),(62,18.20,'Checked','Unloaded',59),(63,12.50,'Cabin','Claimed',60),(64,20.00,'Checked','Lost',61),(65,16.40,'Checked','Loaded',62);
/*!40000 ALTER TABLE `Baggage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Booking`
--

DROP TABLE IF EXISTS `Booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Booking` (
  `Booking_ID` int NOT NULL AUTO_INCREMENT,
  `Booking_Date` datetime NOT NULL,
  `Booking_Status` enum('Pending','Confirmed','Cancelled','Refunded') NOT NULL,
  `Booking_Price` decimal(10,2) NOT NULL,
  `Seat_Number` varchar(3) NOT NULL,
  `Class` varchar(50) NOT NULL,
  `Passenger_ID` int DEFAULT NULL,
  `Instance_ID` int DEFAULT NULL,
  PRIMARY KEY (`Booking_ID`),
  UNIQUE KEY `Instance_ID` (`Instance_ID`,`Seat_Number`),
  KEY `fk_Booking_Passenger` (`Passenger_ID`),
  KEY `fk_Booking_Flight_Instance` (`Instance_ID`),
  CONSTRAINT `fk_Booking_Flight_Instance` FOREIGN KEY (`Instance_ID`) REFERENCES `Flight_Instance` (`Instance_ID`) ON DELETE RESTRICT,
  CONSTRAINT `fk_Booking_Passenger` FOREIGN KEY (`Passenger_ID`) REFERENCES `Passenger` (`Passenger_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Booking`
--

LOCK TABLES `Booking` WRITE;
/*!40000 ALTER TABLE `Booking` DISABLE KEYS */;
INSERT INTO `Booking` VALUES (1,'2026-08-15 14:30:00','Confirmed',5500.00,'12A','Economy',1,1),(2,'2026-09-10 10:00:00','Confirmed',6200.00,'14A','Economy',2,2),(3,'2026-09-11 11:30:00','Confirmed',7200.00,'16B','Economy',3,3),(4,'2026-09-12 12:00:00','Confirmed',8500.00,'04A','Business',4,4),(5,'2026-09-13 13:00:00','Confirmed',9100.00,'08C','Economy',5,5),(6,'2026-09-14 14:00:00','Confirmed',5800.00,'11D','Economy',6,6),(7,'2026-09-15 15:00:00','Confirmed',6500.00,'15A','Economy',7,7),(8,'2026-09-16 16:00:00','Confirmed',7600.00,'18B','Economy',8,8),(9,'2026-09-17 17:00:00','Confirmed',8800.00,'06A','Business',9,9),(10,'2026-09-18 18:00:00','Confirmed',6900.00,'20C','Economy',10,10),(11,'2026-09-19 19:00:00','Confirmed',6100.00,'21A','Economy',1,2),(12,'2026-09-20 20:00:00','Confirmed',7300.00,'22B','Economy',2,3),(13,'2026-09-21 08:00:00','Confirmed',5500.00,'04A','Economy',11,11),(14,'2026-09-22 08:37:00','Confirmed',6200.00,'08C','Economy',12,12),(15,'2026-09-23 09:14:00','Pending',7200.00,'11D','Economy',13,13),(16,'2026-09-24 09:51:00','Cancelled',8500.00,'12A','Business',14,14),(17,'2026-09-25 10:28:00','Refunded',9100.00,'14A','Premium Economy',15,15),(18,'2026-09-26 11:05:00','Confirmed',5800.00,'16B','Economy',16,16),(19,'2026-09-27 11:42:00','Confirmed',6500.00,'18B','Economy',17,17),(20,'2026-09-28 12:19:00','Pending',7600.00,'20C','Economy',18,18),(21,'2026-09-29 12:56:00','Cancelled',8800.00,'21A','Business',19,19),(22,'2026-09-30 13:33:00','Refunded',6900.00,'22B','Premium Economy',20,20),(23,'2026-10-01 14:10:00','Confirmed',5500.00,'03C','Economy',21,21),(24,'2026-10-02 14:47:00','Confirmed',6200.00,'07D','Economy',22,22),(25,'2026-10-03 15:24:00','Pending',7200.00,'09A','Economy',23,23),(26,'2026-10-04 16:01:00','Cancelled',8500.00,'15F','Business',24,24),(27,'2026-10-05 16:38:00','Refunded',9100.00,'24B','Premium Economy',25,25),(28,'2026-10-06 17:15:00','Confirmed',5800.00,'02A','Economy',26,26),(29,'2026-10-07 17:52:00','Confirmed',6500.00,'17C','Economy',27,27),(30,'2026-10-08 08:29:00','Pending',7600.00,'19D','Economy',28,28),(31,'2026-10-09 09:06:00','Cancelled',8800.00,'25A','Business',29,29),(32,'2026-10-10 09:43:00','Refunded',6900.00,'28F','Premium Economy',30,30),(33,'2026-10-11 10:20:00','Confirmed',5500.00,'04A','Economy',31,31),(34,'2026-10-12 10:57:00','Confirmed',6200.00,'08C','Economy',32,32),(35,'2026-10-13 11:34:00','Pending',7200.00,'11D','Economy',33,33),(36,'2026-10-14 12:11:00','Cancelled',8500.00,'12A','Business',34,34),(37,'2026-10-15 12:48:00','Refunded',9100.00,'14A','Premium Economy',35,35),(38,'2026-10-16 13:25:00','Confirmed',5800.00,'16B','Economy',36,36),(39,'2026-10-17 14:02:00','Confirmed',6500.00,'18B','Economy',37,37),(40,'2026-10-18 14:39:00','Pending',7600.00,'20C','Economy',38,38),(41,'2026-10-19 15:16:00','Cancelled',8800.00,'21A','Business',39,39),(42,'2026-10-20 15:53:00','Refunded',6900.00,'22B','Premium Economy',40,40),(43,'2026-10-21 16:30:00','Confirmed',5500.00,'03C','Economy',41,41),(44,'2026-10-22 17:07:00','Confirmed',6200.00,'07D','Economy',42,42),(45,'2026-10-23 17:44:00','Pending',7200.00,'09A','Economy',43,43),(46,'2026-10-24 08:21:00','Cancelled',8500.00,'15F','Business',44,44),(47,'2026-10-25 08:58:00','Refunded',9100.00,'24B','Premium Economy',45,45),(48,'2026-09-21 09:35:00','Confirmed',5800.00,'02A','Economy',46,46),(49,'2026-09-22 10:12:00','Confirmed',6500.00,'17C','Economy',47,47),(50,'2026-09-23 10:49:00','Pending',7600.00,'19D','Economy',48,48),(51,'2026-09-24 11:26:00','Cancelled',8800.00,'25A','Business',49,49),(52,'2026-09-25 12:03:00','Refunded',6900.00,'28F','Premium Economy',50,50),(53,'2026-09-26 12:40:00','Confirmed',5500.00,'04A','Economy',51,51),(54,'2026-09-27 13:17:00','Confirmed',6200.00,'08C','Economy',52,52),(55,'2026-09-28 13:54:00','Pending',7200.00,'11D','Economy',53,53),(56,'2026-09-29 14:31:00','Cancelled',8500.00,'12A','Business',54,54),(57,'2026-09-30 15:08:00','Refunded',9100.00,'14A','Premium Economy',55,55),(58,'2026-10-01 15:45:00','Confirmed',5800.00,'16B','Economy',56,56),(59,'2026-10-02 16:22:00','Confirmed',6500.00,'18B','Economy',57,57),(60,'2026-10-03 16:59:00','Pending',7600.00,'20C','Economy',58,58),(61,'2026-10-04 17:36:00','Cancelled',8800.00,'21A','Business',59,59),(62,'2026-10-05 08:13:00','Refunded',6900.00,'22B','Premium Economy',60,60);
/*!40000 ALTER TABLE `Booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Booking_Details`
--

DROP TABLE IF EXISTS `Booking_Details`;
/*!50001 DROP VIEW IF EXISTS `Booking_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Booking_Details` AS SELECT 
 1 AS `Booking_ID`,
 1 AS `Passenger_Name`,
 1 AS `Passport_Number`,
 1 AS `Flight_Number`,
 1 AS `Seat_Number`,
 1 AS `Class`,
 1 AS `Booking_Price`,
 1 AS `Booking_Status`,
 1 AS `Payment_Method`,
 1 AS `Payment_Status`,
 1 AS `Transaction_Reference`,
 1 AS `CheckIn_Status`,
 1 AS `Boarding_Status`,
 1 AS `Baggage_Type`,
 1 AS `Weight_KG`,
 1 AS `Baggage_Status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `Booking_Status_Details`
--

DROP TABLE IF EXISTS `Booking_Status_Details`;
/*!50001 DROP VIEW IF EXISTS `Booking_Status_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Booking_Status_Details` AS SELECT 
 1 AS `Booking_ID`,
 1 AS `Passenger_Name`,
 1 AS `Flight_Number`,
 1 AS `Booking_Status`,
 1 AS `Amount`,
 1 AS `Payment_Method`,
 1 AS `Payment_Status`,
 1 AS `CheckIn_Status`,
 1 AS `Boarding_Status`,
 1 AS `Baggage_Type`,
 1 AS `Weight_KG`,
 1 AS `Baggage_Status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Check_In`
--

DROP TABLE IF EXISTS `Check_In`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Check_In` (
  `CheckIn_ID` int NOT NULL AUTO_INCREMENT,
  `Booking_ID` int NOT NULL,
  `CheckIn_Time` datetime NOT NULL,
  `CheckIn_Status` enum('Pending','Checked-In','No Show') DEFAULT NULL,
  `Boarding_Status` enum('Not Boarded','Boarding','Boarded') DEFAULT NULL,
  PRIMARY KEY (`CheckIn_ID`),
  UNIQUE KEY `Booking_ID` (`Booking_ID`),
  KEY `Fk_CheckIn_BookingID` (`Booking_ID`),
  CONSTRAINT `Fk_CheckIn_BookingID` FOREIGN KEY (`Booking_ID`) REFERENCES `Booking` (`Booking_ID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Check_In`
--

LOCK TABLES `Check_In` WRITE;
/*!40000 ALTER TABLE `Check_In` DISABLE KEYS */;
INSERT INTO `Check_In` VALUES (1,1,'2026-08-29 07:30:00','Checked-In','Not Boarded'),(2,2,'2026-09-30 08:00:00','Checked-In','Not Boarded'),(3,3,'2026-09-30 11:00:00','Checked-In','Boarding'),(4,4,'2026-09-30 14:00:00','Checked-In','Not Boarded'),(5,5,'2026-09-30 18:00:00','Checked-In','Not Boarded'),(6,6,'2026-10-01 09:00:00','Checked-In','Not Boarded'),(7,7,'2026-10-01 12:00:00','Checked-In','Not Boarded'),(8,8,'2026-10-01 15:00:00','Checked-In','Not Boarded'),(9,9,'2026-10-02 14:00:00','Checked-In','Not Boarded'),(10,10,'2026-10-02 18:00:00','Checked-In','Not Boarded'),(11,11,'2026-09-30 08:15:00','Checked-In','Not Boarded'),(12,12,'2026-09-30 11:15:00','Checked-In','Not Boarded'),(13,13,'2026-10-27 05:00:00','Checked-In','Not Boarded'),(14,14,'2026-10-28 05:41:00','Checked-In','Boarding'),(15,15,'2026-10-29 06:22:00','Pending','Boarded'),(16,16,'2026-10-30 07:03:00','No Show','Not Boarded'),(17,17,'2026-10-31 07:44:00','Checked-In','Not Boarded'),(18,18,'2026-11-01 08:25:00','Checked-In','Not Boarded'),(19,19,'2026-11-02 09:06:00','Checked-In','Boarding'),(20,20,'2026-11-03 09:47:00','Pending','Boarded'),(21,21,'2026-11-04 10:28:00','No Show','Not Boarded'),(22,22,'2026-11-05 11:09:00','Checked-In','Not Boarded'),(23,23,'2026-11-06 11:50:00','Checked-In','Not Boarded'),(24,24,'2026-11-07 12:31:00','Checked-In','Boarding'),(25,25,'2026-11-08 13:12:00','Pending','Boarded'),(26,26,'2026-11-09 13:53:00','No Show','Not Boarded'),(27,27,'2026-11-10 14:34:00','Checked-In','Not Boarded'),(28,28,'2026-11-11 05:15:00','Checked-In','Not Boarded'),(29,29,'2026-11-12 05:56:00','Checked-In','Boarding'),(30,30,'2026-11-13 06:37:00','Pending','Boarded'),(31,31,'2026-11-14 07:18:00','No Show','Not Boarded'),(32,32,'2026-11-15 07:59:00','Checked-In','Not Boarded'),(33,33,'2026-10-27 08:40:00','Checked-In','Not Boarded'),(34,34,'2026-10-28 09:21:00','Checked-In','Boarding'),(35,35,'2026-10-29 10:02:00','Pending','Boarded'),(36,36,'2026-10-30 10:43:00','No Show','Not Boarded'),(37,37,'2026-10-31 11:24:00','Checked-In','Not Boarded'),(38,38,'2026-11-01 12:05:00','Checked-In','Not Boarded'),(39,39,'2026-11-02 12:46:00','Checked-In','Boarding'),(40,40,'2026-11-03 13:27:00','Pending','Boarded'),(41,41,'2026-11-04 14:08:00','No Show','Not Boarded'),(42,42,'2026-11-05 14:49:00','Checked-In','Not Boarded'),(43,43,'2026-11-06 05:30:00','Checked-In','Not Boarded'),(44,44,'2026-11-07 06:11:00','Checked-In','Boarding'),(45,45,'2026-11-08 06:52:00','Pending','Boarded'),(46,46,'2026-11-09 07:33:00','No Show','Not Boarded'),(47,47,'2026-11-10 08:14:00','Checked-In','Not Boarded'),(48,48,'2026-11-11 08:55:00','Checked-In','Not Boarded'),(49,49,'2026-11-12 09:36:00','Checked-In','Boarding'),(50,50,'2026-11-13 10:17:00','Pending','Boarded'),(51,51,'2026-11-14 10:58:00','No Show','Not Boarded'),(52,52,'2026-11-15 11:39:00','Checked-In','Not Boarded'),(53,53,'2026-10-27 12:20:00','Checked-In','Not Boarded'),(54,54,'2026-10-28 13:01:00','Checked-In','Boarding'),(55,55,'2026-10-29 13:42:00','Pending','Boarded'),(56,56,'2026-10-30 14:23:00','No Show','Not Boarded'),(57,57,'2026-10-31 05:04:00','Checked-In','Not Boarded'),(58,58,'2026-11-01 05:45:00','Checked-In','Not Boarded'),(59,59,'2026-11-02 06:26:00','Checked-In','Boarding'),(60,60,'2026-11-03 07:07:00','Pending','Boarded'),(61,61,'2026-11-04 07:48:00','No Show','Not Boarded'),(62,62,'2026-11-05 08:29:00','Checked-In','Not Boarded');
/*!40000 ALTER TABLE `Check_In` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Department`
--

DROP TABLE IF EXISTS `Department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Department` (
  `Department_ID` int NOT NULL AUTO_INCREMENT,
  `Department_Name` varchar(100) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Department_ID`),
  UNIQUE KEY `Unique_Department_Name` (`Department_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Department`
--

LOCK TABLES `Department` WRITE;
/*!40000 ALTER TABLE `Department` DISABLE KEYS */;
INSERT INTO `Department` VALUES (1,'Airport Operations','Day-to-day running of terminals, gates and apron'),(2,'Air Traffic Control','Runway and airspace coordination'),(3,'Passenger Services','Check-in, boarding and customer help'),(4,'Baggage Handling','Baggage screening, sorting and loading'),(5,'Security','Passenger, baggage and perimeter security'),(6,'Maintenance','Runway, gate, terminal and equipment upkeep'),(7,'IT','Systems, networks and databases'),(8,'HR & Administration','Hiring, payroll and office administration'),(9,'Flight Operations','Flight scheduling and coordination'),(10,'Ground Operations','Aircraft turnaround and ramp coordination'),(11,'Cargo Operations','Cargo acceptance, handling and dispatch'),(12,'Airport Fire and Rescue','Fire prevention and emergency response'),(13,'Airside Operations','Airside inspections and movement-area coordination'),(14,'Landside Operations','Road access, parking and public areas'),(15,'Terminal Management','Terminal facilities and passenger flow'),(16,'Customer Relations','Passenger feedback and service recovery'),(17,'Lost and Found','Lost property registration and return'),(18,'Airport Medical Services','First aid and medical assistance'),(19,'Emergency Planning','Emergency procedures and drills'),(20,'Airport Compliance','Regulatory compliance and audits'),(21,'Safety Management','Operational safety reporting and prevention'),(22,'Facilities Management','Buildings and common-area maintenance'),(23,'Electrical Maintenance','Electrical systems and lighting maintenance'),(24,'HVAC Maintenance','Heating, ventilation and cooling systems'),(25,'Ground Support Equipment','Ground service equipment maintenance'),(26,'Fuel Services','Aircraft refuelling coordination'),(27,'Apron Control','Aircraft stand and apron coordination'),(28,'Ramp Services','Ramp handling and aircraft turnaround'),(29,'Cargo Security','Cargo screening and access control'),(30,'Passenger Assistance','Special assistance and accessibility services'),(31,'Immigration Coordination','Coordination with immigration authorities'),(32,'Customs Coordination','Coordination with customs authorities'),(33,'Airport Transport','Shuttle and ground transport services'),(34,'Car Park Operations','Parking management and traffic flow'),(35,'Retail and Concessions','Retail and concession coordination'),(36,'Commercial Services','Commercial facilities and tenant services'),(37,'Airport Planning','Airport capacity and infrastructure planning'),(38,'Environmental Management','Waste, noise and environmental monitoring'),(39,'Energy Management','Energy use and efficiency monitoring'),(40,'Procurement','Purchasing and vendor coordination'),(41,'Finance','Budgeting, accounts and financial controls'),(42,'Payroll','Employee payroll and benefits administration'),(43,'Training and Development','Staff training and competency records'),(44,'Quality Assurance','Service quality reviews and corrective action'),(45,'Business Continuity','Continuity planning and recovery readiness'),(46,'Cybersecurity','Security monitoring for airport information systems'),(47,'Network Operations','Airport communications and network support'),(48,'Application Support','Business application support and maintenance'),(49,'Data Management','Operational data quality and reporting'),(50,'Public Relations','Public information and media coordination'),(51,'Protocol Services','Official delegation and VIP coordination'),(52,'Airline Relations','Airline coordination and service liaison'),(53,'Slot Coordination','Flight slot planning and allocation'),(54,'Operations Control Centre','Central monitoring of airport operations'),(55,'Wildlife Hazard Management','Wildlife monitoring and hazard mitigation'),(56,'Perimeter Security','Perimeter patrol and access protection'),(57,'Staff Transport','Employee transport coordination'),(58,'Document Control','Controlled records and operational documentation');
/*!40000 ALTER TABLE `Department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Employee`
--

DROP TABLE IF EXISTS `Employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Employee` (
  `Employee_ID` int NOT NULL AUTO_INCREMENT,
  `Employee_Name` varchar(100) NOT NULL,
  `Employee_Email` varchar(100) NOT NULL,
  `Contact_Number` varchar(100) NOT NULL,
  `Department_ID` int DEFAULT NULL,
  `Role_ID` int DEFAULT NULL,
  `Hire_Date` date DEFAULT NULL,
  `Employee_Status` enum('Active','On Leave','Resigned') NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`Employee_ID`),
  UNIQUE KEY `Unique_Email` (`Employee_Email`),
  KEY `fk_Employee_Department` (`Department_ID`),
  KEY `fk_Employee_Role` (`Role_ID`),
  CONSTRAINT `fk_Employee_Department` FOREIGN KEY (`Department_ID`) REFERENCES `Department` (`Department_ID`) ON DELETE RESTRICT,
  CONSTRAINT `fk_Employee_Role` FOREIGN KEY (`Role_ID`) REFERENCES `Role` (`Role_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Employee`
--

LOCK TABLES `Employee` WRITE;
/*!40000 ALTER TABLE `Employee` DISABLE KEYS */;
INSERT INTO `Employee` VALUES (1,'Arjun Mehta','arjun.mehta@airport.com','9876543210',2,4,'2015-06-02','Active'),(2,'Rahul Sharma','rahul.sharma@airport.com','9876543211',2,4,'2016-08-01','Active'),(3,'Vikram Rao','vikram.rao@airport.com','9876543212',2,4,'2017-02-20','Active'),(4,'Karan Patel','karan.patel@airport.com','9876543213',2,4,'2018-06-15','On Leave'),(5,'Priya Nair','priya.nair@airport.com','9876543214',3,7,'2019-01-07','Active'),(6,'Sneha Reddy','sneha.reddy@airport.com','9876543215',3,7,'2019-09-23','Active'),(7,'Ananya Singh','ananya.singh@airport.com','9876543216',3,7,'2020-03-02','Active'),(8,'Neha Kapoor','neha.kapoor@airport.com','9876543217',3,7,'2020-11-16','Active'),(9,'Riya Menon','riya.menon@airport.com','9876543218',3,7,'2021-05-10','Active'),(10,'Amit Verma','amit.verma@airport.com','9876543219',4,10,'2016-03-14','Active'),(11,'Suresh Kumar','suresh.kumar@airport.com','9876543220',4,10,'2017-07-03','Active'),(12,'Pooja Iyer','pooja.iyer@airport.com','9876543221',4,11,'2018-01-22','Active'),(13,'Rajesh Gupta','rajesh.gupta@airport.com','9876543222',5,12,'2018-10-08','Active'),(14,'Nitin Joshi','nitin.joshi@airport.com','9876543223',5,13,'2019-04-29','Active'),(15,'Meera Das','meera.das@airport.com','9876543224',5,13,'2020-02-17','Active'),(16,'Aditya Rao','aditya.rao@airport.com','9876543225',5,14,'2014-12-01','Active'),(17,'Rohan Malhotra','rohan.malhotra@airport.com','9876543226',6,15,'2019-08-19','Active'),(18,'Kavya Sharma','kavya.sharma@airport.com','9876543227',6,16,'2021-01-11','Active'),(19,'Ishita Rao','ishita.rao@airport.com','9876543228',1,3,'2020-07-27','Active'),(20,'Aarav Nair','aarav.nair@airport.com','9876543229',1,2,'2017-11-06','Active'),(21,'Vivek Menon','vivek.menon@airport.com','9876543230',1,1,'2012-05-21','Active'),(22,'Megha Iyer','megha.iyer@airport.com','9876543231',3,8,'2021-09-13','Active'),(23,'Rakesh Verma','rakesh.verma@airport.com','9876543232',3,9,'2022-02-07','Active'),(24,'Divya Reddy','divya.reddy@airport.com','9876543233',7,18,'2018-03-26','Active'),(25,'Manish Gupta','manish.gupta@airport.com','9876543234',7,17,'2019-12-02','Active'),(26,'Aisha Khan','aisha.khan@airport.com','9876543235',8,19,'2016-10-10','Active'),(27,'Sanjay Joshi','sanjay.joshi@airport.com','9876543236',8,20,'2022-06-20','Active'),(28,'Aarav Nair','aarav.nair28@airport.com','9876543237',9,21,'2016-01-01','Active'),(29,'Vivaan Menon','vivaan.menon29@airport.com','9876543238',10,22,'2016-03-14','Active'),(30,'Aditya Chopra','aditya.chopra30@airport.com','9876543239',11,23,'2016-05-26','Active'),(31,'Vihaan Chatterjee','vihaan.chatterjee31@airport.com','9876543240',12,24,'2016-08-07','On Leave'),(32,'Arjun Verma','arjun.verma32@airport.com','9876543241',13,25,'2016-10-19','Resigned'),(33,'Reyansh Patel','reyansh.patel33@airport.com','9876543242',14,26,'2016-12-31','Active'),(34,'Krishna Malhotra','krishna.malhotra34@airport.com','9876543243',15,27,'2017-03-14','Active'),(35,'Ishaan Desai','ishaan.desai35@airport.com','9876543244',16,28,'2017-05-26','Active'),(36,'Shaurya Mukherjee','shaurya.mukherjee36@airport.com','9876543245',17,29,'2017-08-07','On Leave'),(37,'Atharv Kapoor','atharv.kapoor37@airport.com','9876543246',18,30,'2017-10-19','Resigned'),(38,'Ananya Joshi','ananya.joshi38@airport.com','9876543247',19,31,'2017-12-31','Active'),(39,'Aadhya Kulkarni','aadhya.kulkarni39@airport.com','9876543248',20,32,'2018-03-14','Active'),(40,'Diya Yadav','diya.yadav40@airport.com','9876543249',21,33,'2018-05-26','Active'),(41,'Saanvi Mehta','saanvi.mehta41@airport.com','9876543250',22,34,'2018-08-07','On Leave'),(42,'Anika Kumar','anika.kumar42@airport.com','9876543251',23,35,'2018-10-19','Resigned'),(43,'Ira Mishra','ira.mishra43@airport.com','9876543252',24,36,'2018-12-31','Active'),(44,'Myra Saxena','myra.saxena44@airport.com','9876543253',25,37,'2019-03-14','Active'),(45,'Kiara Reddy','kiara.reddy45@airport.com','9876543254',26,38,'2019-05-26','Active'),(46,'Meera Iyer','meera.iyer46@airport.com','9876543255',27,39,'2019-08-07','On Leave'),(47,'Priya Khan','priya.khan47@airport.com','9876543256',28,40,'2019-10-19','Resigned'),(48,'Rahul Bhat','rahul.bhat48@airport.com','9876543257',29,41,'2019-12-31','Active'),(49,'Rohan Sharma','rohan.sharma49@airport.com','9876543258',30,42,'2020-03-13','Active'),(50,'Karan Singh','karan.singh50@airport.com','9876543259',31,43,'2020-05-25','Active'),(51,'Vikram Das','vikram.das51@airport.com','9876543260',32,44,'2020-08-06','On Leave'),(52,'Nikhil Pillai','nikhil.pillai52@airport.com','9876543261',33,45,'2020-10-18','Resigned'),(53,'Sneha Jain','sneha.jain53@airport.com','9876543262',34,46,'2020-12-30','Active'),(54,'Pooja Rao','pooja.rao54@airport.com','9876543263',35,47,'2021-03-13','Active'),(55,'Neha Gupta','neha.gupta55@airport.com','9876543264',36,48,'2021-05-25','Active'),(56,'Riya Bose','riya.bose56@airport.com','9876543265',37,49,'2021-08-06','On Leave'),(57,'Kavya Shetty','kavya.shetty57@airport.com','9876543266',38,50,'2021-10-18','Resigned'),(58,'Amit Nair','amit.nair58@airport.com','9876543267',39,51,'2021-12-30','Active'),(59,'Suresh Menon','suresh.menon59@airport.com','9876543268',40,52,'2022-03-13','Active'),(60,'Rajesh Chopra','rajesh.chopra60@airport.com','9876543269',41,53,'2022-05-25','Active'),(61,'Manish Chatterjee','manish.chatterjee61@airport.com','9876543270',42,54,'2022-08-06','On Leave'),(62,'Divya Verma','divya.verma62@airport.com','9876543271',43,55,'2022-10-18','Resigned'),(63,'Aisha Patel','aisha.patel63@airport.com','9876543272',44,56,'2022-12-30','Active'),(64,'Zoya Malhotra','zoya.malhotra64@airport.com','9876543273',45,57,'2023-03-13','Active'),(65,'Farhan Desai','farhan.desai65@airport.com','9876543274',46,58,'2023-05-25','Active'),(66,'Imran Mukherjee','imran.mukherjee66@airport.com','9876543275',47,59,'2023-08-06','On Leave'),(67,'Tanya Kapoor','tanya.kapoor67@airport.com','9876543276',48,60,'2023-10-18','Resigned'),(68,'Ishita Joshi','ishita.joshi68@airport.com','9876543277',49,61,'2023-12-30','Active'),(69,'Megha Kulkarni','megha.kulkarni69@airport.com','9876543278',50,62,'2024-03-12','Active'),(70,'Rakesh Yadav','rakesh.yadav70@airport.com','9876543279',51,63,'2024-05-24','Active'),(71,'Sanjay Mehta','sanjay.mehta71@airport.com','9876543280',52,64,'2024-08-05','On Leave'),(72,'Varun Kumar','varun.kumar72@airport.com','9876543281',53,65,'2024-10-17','Resigned'),(73,'Tanvi Mishra','tanvi.mishra73@airport.com','9876543282',54,66,'2024-12-29','Active'),(74,'Naveen Saxena','naveen.saxena74@airport.com','9876543283',55,67,'2025-03-12','Active'),(75,'Pallavi Reddy','pallavi.reddy75@airport.com','9876543284',56,68,'2025-05-24','Active'),(76,'Shreya Iyer','shreya.iyer76@airport.com','9876543285',57,69,'2025-08-05','On Leave'),(77,'Harish Khan','harish.khan77@airport.com','9876543286',58,70,'2025-10-17','Resigned');
/*!40000 ALTER TABLE `Employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Employee_Details`
--

DROP TABLE IF EXISTS `Employee_Details`;
/*!50001 DROP VIEW IF EXISTS `Employee_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Employee_Details` AS SELECT 
 1 AS `Employee_ID`,
 1 AS `Employee_Name`,
 1 AS `Employee_Email`,
 1 AS `Contact_Number`,
 1 AS `Hire_Date`,
 1 AS `Employee_Status`,
 1 AS `Department_ID`,
 1 AS `Department_Name`,
 1 AS `Role_ID`,
 1 AS `Role_Name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Flight`
--

DROP TABLE IF EXISTS `Flight`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Flight` (
  `Flight_ID` int NOT NULL AUTO_INCREMENT,
  `Flight_Number` varchar(100) NOT NULL,
  `Airline_ID` int NOT NULL,
  `Departure_Airport_ID` int NOT NULL,
  `Arrival_Airport_ID` int NOT NULL,
  `Scheduled_Departure_Time` time NOT NULL,
  `Scheduled_Arrival_Time` time NOT NULL,
  `Status` enum('Scheduled','Delayed','Cancelled') DEFAULT NULL,
  PRIMARY KEY (`Flight_ID`),
  KEY `Fk_Flight_Airline` (`Airline_ID`),
  KEY `Fk_Flight_Departure_Airport` (`Departure_Airport_ID`),
  KEY `Fk_Flight_Arrival_Airport` (`Arrival_Airport_ID`),
  CONSTRAINT `Fk_Flight_Airline` FOREIGN KEY (`Airline_ID`) REFERENCES `Airline` (`Airline_ID`) ON DELETE RESTRICT,
  CONSTRAINT `Fk_Flight_Arrival_Airport` FOREIGN KEY (`Arrival_Airport_ID`) REFERENCES `Airport` (`Airport_ID`) ON DELETE RESTRICT,
  CONSTRAINT `Fk_Flight_Departure_Airport` FOREIGN KEY (`Departure_Airport_ID`) REFERENCES `Airport` (`Airport_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Flight`
--

LOCK TABLES `Flight` WRITE;
/*!40000 ALTER TABLE `Flight` DISABLE KEYS */;
INSERT INTO `Flight` VALUES (1,'6E101',1,1,2,'08:00:00','09:30:00','Scheduled'),(2,'AI201',2,3,1,'10:00:00','12:15:00','Scheduled'),(3,'AI202',2,1,4,'13:00:00','15:15:00','Scheduled'),(4,'EK501',3,1,3,'16:00:00','19:00:00','Scheduled'),(5,'EK502',3,4,1,'20:00:00','23:00:00','Scheduled'),(6,'6E205',1,2,2,'11:30:00','13:45:00','Scheduled'),(7,'6E301',1,1,9,'05:30:00','06:45:00','Scheduled'),(8,'AI302',2,2,16,'06:23:00','07:53:00','Scheduled'),(9,'EK303',3,3,23,'07:16:00','09:01:00','Scheduled'),(10,'BA304',7,4,30,'08:09:00','10:09:00','Delayed'),(11,'6E305',1,5,37,'09:02:00','11:17:00','Cancelled'),(12,'AI306',2,6,44,'09:55:00','12:25:00','Scheduled'),(13,'EK307',3,7,51,'10:48:00','13:33:00','Scheduled'),(14,'TK308',11,8,4,'11:41:00','14:41:00','Scheduled'),(15,'6E309',1,9,11,'12:34:00','16:04:00','Delayed'),(16,'AI310',2,10,18,'13:27:00','17:27:00','Cancelled'),(17,'EK311',3,11,25,'14:20:00','15:35:00','Scheduled'),(18,'AC312',15,12,32,'15:13:00','16:43:00','Scheduled'),(19,'6E313',1,13,39,'16:06:00','17:51:00','Scheduled'),(20,'AI314',2,14,46,'16:59:00','18:59:00','Delayed'),(21,'EK315',3,15,53,'17:52:00','20:07:00','Cancelled'),(22,'CX316',19,16,6,'18:45:00','21:15:00','Scheduled'),(23,'6E317',1,17,13,'19:38:00','22:23:00','Scheduled'),(24,'AI318',2,18,20,'20:31:00','23:31:00','Scheduled'),(25,'EK319',3,19,27,'21:24:00','00:54:00','Delayed'),(26,'VN320',23,20,34,'22:17:00','02:17:00','Cancelled'),(27,'6E321',1,21,41,'06:10:00','07:25:00','Scheduled'),(28,'AI322',2,22,48,'07:03:00','08:33:00','Scheduled'),(29,'EK323',3,23,1,'07:56:00','09:41:00','Scheduled'),(30,'WY324',27,24,8,'08:49:00','10:49:00','Delayed'),(31,'6E325',1,25,15,'09:42:00','11:57:00','Cancelled'),(32,'AI326',2,26,22,'10:35:00','13:05:00','Scheduled'),(33,'EK327',3,27,29,'11:28:00','14:13:00','Scheduled'),(34,'KQ328',31,28,36,'12:21:00','15:21:00','Scheduled'),(35,'6E329',1,29,43,'13:14:00','16:44:00','Delayed'),(36,'AI330',2,30,50,'14:07:00','18:07:00','Cancelled'),(37,'EK331',3,31,3,'15:00:00','16:15:00','Scheduled'),(38,'JQ332',35,32,10,'15:53:00','17:23:00','Scheduled'),(39,'6E333',1,33,17,'16:46:00','18:31:00','Scheduled'),(40,'AI334',2,34,24,'17:39:00','19:39:00','Delayed'),(41,'EK335',3,35,31,'18:32:00','20:47:00','Cancelled'),(42,'BR336',39,36,38,'19:25:00','21:55:00','Scheduled'),(43,'6E337',1,37,45,'20:18:00','23:03:00','Scheduled'),(44,'AI338',2,38,52,'21:11:00','00:11:00','Scheduled'),(45,'EK339',3,39,5,'22:04:00','01:34:00','Delayed'),(46,'CA340',43,40,12,'05:57:00','09:57:00','Cancelled'),(47,'6E341',1,41,19,'06:50:00','08:05:00','Scheduled'),(48,'AI342',2,42,26,'07:43:00','09:13:00','Scheduled'),(49,'EK343',3,43,33,'08:36:00','10:21:00','Scheduled'),(50,'9I344',47,44,40,'09:29:00','11:29:00','Delayed'),(51,'6E345',1,45,47,'10:22:00','12:37:00','Cancelled'),(52,'AI346',2,46,54,'11:15:00','13:45:00','Scheduled'),(53,'EK347',3,47,7,'12:08:00','14:53:00','Scheduled'),(54,'W6348',51,48,14,'13:01:00','16:01:00','Scheduled'),(55,'6E349',1,49,21,'13:54:00','17:24:00','Delayed'),(56,'AI350',2,50,28,'14:47:00','18:47:00','Cancelled'),(57,'6e',1,1,1,'13:20:00','13:22:00','Delayed');
/*!40000 ALTER TABLE `Flight` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Flight_Details`
--

DROP TABLE IF EXISTS `Flight_Details`;
/*!50001 DROP VIEW IF EXISTS `Flight_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Flight_Details` AS SELECT 
 1 AS `Flight_ID`,
 1 AS `Flight_Number`,
 1 AS `Airline_Name`,
 1 AS `Departure_Airport`,
 1 AS `Arrival_Airport`,
 1 AS `Scheduled_Departure_Time`,
 1 AS `Scheduled_Arrival_Time`,
 1 AS `Flight_Status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Flight_Instance`
--

DROP TABLE IF EXISTS `Flight_Instance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Flight_Instance` (
  `Instance_ID` int NOT NULL AUTO_INCREMENT,
  `Scheduled_Departure` datetime NOT NULL,
  `Scheduled_Arrival` datetime NOT NULL,
  `Actual_Departure` datetime DEFAULT NULL,
  `Actual_Arrival` datetime DEFAULT NULL,
  `Flight_Instance_Status` enum('On Time','Scheduled','Delayed','Boarding','Departed','Arrived','Cancelled') NOT NULL,
  `Flight_ID` int DEFAULT NULL,
  `Aircraft_ID` int DEFAULT NULL,
  `Gate_ID` int DEFAULT NULL,
  `Runway_ID` int DEFAULT NULL,
  PRIMARY KEY (`Instance_ID`),
  KEY `fk_Flight_Instance_Flight` (`Flight_ID`),
  KEY `fk_Flight_Instance_Aircraft` (`Aircraft_ID`),
  KEY `fk_Flight_Instance_Runway` (`Runway_ID`),
  KEY `fk_Flight_Instance_Gate` (`Gate_ID`),
  CONSTRAINT `fk_Flight_Instance_Aircraft` FOREIGN KEY (`Aircraft_ID`) REFERENCES `Aircraft` (`Aircraft_ID`) ON DELETE RESTRICT,
  CONSTRAINT `fk_Flight_Instance_Flight` FOREIGN KEY (`Flight_ID`) REFERENCES `Flight` (`Flight_ID`) ON DELETE RESTRICT,
  CONSTRAINT `fk_Flight_Instance_Gate` FOREIGN KEY (`Gate_ID`) REFERENCES `Gate` (`Gate_ID`) ON DELETE RESTRICT,
  CONSTRAINT `fk_Flight_Instance_Runway` FOREIGN KEY (`Runway_ID`) REFERENCES `Runway` (`Runway_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Flight_Instance`
--

LOCK TABLES `Flight_Instance` WRITE;
/*!40000 ALTER TABLE `Flight_Instance` DISABLE KEYS */;
INSERT INTO `Flight_Instance` VALUES (1,'2026-08-30 08:30:00','2026-08-30 10:45:00',NULL,NULL,'On Time',1,1,1,1),(2,'2026-09-30 10:00:00','2026-09-30 12:15:00',NULL,NULL,'On Time',2,2,8,2),(3,'2026-09-30 13:00:00','2026-09-30 15:15:00',NULL,NULL,'Boarding',3,3,3,1),(4,'2026-09-30 16:00:00','2026-09-30 19:00:00',NULL,NULL,'On Time',4,4,2,1),(5,'2026-09-30 20:00:00','2026-09-30 23:00:00',NULL,NULL,'On Time',5,5,9,4),(6,'2026-10-01 11:30:00','2026-10-01 13:45:00',NULL,NULL,'On Time',6,1,4,3),(7,'2026-10-01 14:00:00','2026-10-01 16:15:00',NULL,NULL,'On Time',2,2,10,2),(8,'2026-10-01 17:00:00','2026-10-01 19:15:00',NULL,NULL,'On Time',3,3,5,1),(9,'2026-10-02 16:00:00','2026-10-02 19:00:00',NULL,NULL,'Delayed',4,4,6,1),(10,'2026-10-02 20:00:00','2026-10-02 23:00:00',NULL,NULL,'On Time',5,5,7,4),(11,'2026-10-27 05:30:00','2026-10-27 06:45:00',NULL,NULL,'Scheduled',1,1,1,1),(12,'2026-10-28 06:17:00','2026-10-28 07:47:00',NULL,NULL,'On Time',2,2,2,2),(13,'2026-10-29 07:04:00','2026-10-29 08:49:00',NULL,NULL,'Scheduled',3,3,3,3),(14,'2026-10-30 07:51:00','2026-10-30 09:51:00',NULL,NULL,'Delayed',4,4,4,4),(15,'2026-10-31 08:38:00','2026-10-31 10:53:00',NULL,NULL,'Boarding',5,5,5,5),(16,'2026-11-01 09:25:00','2026-11-01 11:55:00',NULL,NULL,'Departed',6,6,6,6),(17,'2026-11-02 10:12:00','2026-11-02 12:57:00',NULL,NULL,'Arrived',7,7,7,7),(18,'2026-11-03 10:59:00','2026-11-03 13:59:00',NULL,NULL,'Scheduled',8,8,8,8),(19,'2026-11-04 11:46:00','2026-11-04 15:16:00',NULL,NULL,'On Time',9,9,9,9),(20,'2026-11-05 12:33:00','2026-11-05 16:33:00',NULL,NULL,'Scheduled',10,10,10,10),(21,'2026-11-06 13:20:00','2026-11-06 14:35:00',NULL,NULL,'Delayed',11,11,11,11),(22,'2026-11-07 14:07:00','2026-11-07 15:37:00',NULL,NULL,'Boarding',12,12,12,12),(23,'2026-11-08 14:54:00','2026-11-08 16:39:00',NULL,NULL,'Departed',13,13,13,13),(24,'2026-11-09 15:41:00','2026-11-09 17:41:00',NULL,NULL,'Arrived',14,14,14,14),(25,'2026-11-10 16:28:00','2026-11-10 18:43:00',NULL,NULL,'Scheduled',15,15,15,15),(26,'2026-11-11 17:15:00','2026-11-11 19:45:00',NULL,NULL,'On Time',16,16,16,16),(27,'2026-11-12 18:02:00','2026-11-12 20:47:00',NULL,NULL,'Scheduled',17,17,17,17),(28,'2026-11-13 18:49:00','2026-11-13 21:49:00',NULL,NULL,'Delayed',18,18,18,18),(29,'2026-11-14 19:36:00','2026-11-14 23:06:00',NULL,NULL,'Boarding',19,19,19,19),(30,'2026-11-15 20:23:00','2026-11-16 00:23:00',NULL,NULL,'Departed',20,20,20,20),(31,'2026-10-27 06:10:00','2026-10-27 07:25:00',NULL,NULL,'Arrived',21,21,21,21),(32,'2026-10-28 06:57:00','2026-10-28 08:27:00',NULL,NULL,'Scheduled',22,22,22,22),(33,'2026-10-29 07:44:00','2026-10-29 09:29:00',NULL,NULL,'On Time',23,23,23,23),(34,'2026-10-30 08:31:00','2026-10-30 10:31:00',NULL,NULL,'Scheduled',24,24,24,24),(35,'2026-10-31 09:18:00','2026-10-31 11:33:00',NULL,NULL,'Delayed',25,25,25,25),(36,'2026-11-01 10:05:00','2026-11-01 12:35:00',NULL,NULL,'Boarding',26,26,26,26),(37,'2026-11-02 10:52:00','2026-11-02 13:37:00',NULL,NULL,'Departed',27,27,27,27),(38,'2026-11-03 11:39:00','2026-11-03 14:39:00',NULL,NULL,'Arrived',28,28,28,28),(39,'2026-11-04 12:26:00','2026-11-04 15:56:00',NULL,NULL,'Scheduled',29,29,29,29),(40,'2026-11-05 13:13:00','2026-11-05 17:13:00',NULL,NULL,'On Time',30,30,30,30),(41,'2026-11-06 14:00:00','2026-11-06 15:15:00',NULL,NULL,'Scheduled',31,31,31,31),(42,'2026-11-07 14:47:00','2026-11-07 16:17:00',NULL,NULL,'Delayed',32,32,32,32),(43,'2026-11-08 15:34:00','2026-11-08 17:19:00',NULL,NULL,'Boarding',33,33,33,33),(44,'2026-11-09 16:21:00','2026-11-09 18:21:00',NULL,NULL,'Departed',34,34,34,34),(45,'2026-11-10 17:08:00','2026-11-10 19:23:00',NULL,NULL,'Arrived',35,35,35,35),(46,'2026-11-11 17:55:00','2026-11-11 20:25:00',NULL,NULL,'Scheduled',36,36,36,36),(47,'2026-11-12 18:42:00','2026-11-12 21:27:00',NULL,NULL,'On Time',37,37,37,37),(48,'2026-11-13 19:29:00','2026-11-13 22:29:00',NULL,NULL,'Scheduled',38,38,38,38),(49,'2026-11-14 20:16:00','2026-11-14 23:46:00',NULL,NULL,'Delayed',39,39,39,39),(50,'2026-11-15 06:03:00','2026-11-15 10:03:00',NULL,NULL,'Boarding',40,40,40,40),(51,'2026-10-27 06:50:00','2026-10-27 08:05:00',NULL,NULL,'Departed',41,41,41,41),(52,'2026-10-28 07:37:00','2026-10-28 09:07:00',NULL,NULL,'Arrived',42,42,42,42),(53,'2026-10-29 08:24:00','2026-10-29 10:09:00',NULL,NULL,'Scheduled',43,43,43,43),(54,'2026-10-30 09:11:00','2026-10-30 11:11:00',NULL,NULL,'On Time',44,44,44,44),(55,'2026-10-31 09:58:00','2026-10-31 12:13:00',NULL,NULL,'Scheduled',45,45,45,45),(56,'2026-11-01 10:45:00','2026-11-01 13:15:00',NULL,NULL,'Delayed',46,46,46,46),(57,'2026-11-02 11:32:00','2026-11-02 14:17:00',NULL,NULL,'Boarding',47,47,47,47),(58,'2026-11-03 12:19:00','2026-11-03 15:19:00',NULL,NULL,'Departed',48,48,48,48),(59,'2026-11-04 13:06:00','2026-11-04 16:36:00',NULL,NULL,'Arrived',49,49,49,49),(60,'2026-11-05 13:53:00','2026-11-05 17:53:00',NULL,NULL,'Scheduled',50,50,50,50),(61,'2026-10-01 06:00:00','2026-10-01 08:15:00','2026-10-01 06:08:00','2026-10-01 08:21:00','Arrived',1,1,1,1),(62,'2026-10-03 09:30:00','2026-10-03 11:45:00','2026-10-03 09:38:00','2026-10-03 11:52:00','Arrived',1,1,1,1),(63,'2026-10-06 13:15:00','2026-10-06 15:30:00','2026-10-06 13:12:00','2026-10-06 15:23:00','Arrived',1,1,1,1),(64,'2026-10-10 17:45:00','2026-10-10 20:00:00','2026-10-10 18:05:00','2026-10-10 20:19:00','Arrived',1,1,1,1),(65,'2026-10-15 21:00:00','2026-10-15 23:10:00','2026-10-15 21:03:00','2026-10-15 23:05:00','Arrived',1,1,1,1),(66,'2026-10-18 05:45:00','2026-10-18 08:00:00','2026-10-18 05:51:00','2026-10-18 08:09:00','Arrived',1,1,1,1),(67,'2026-10-19 07:20:00','2026-10-19 09:40:00','2026-10-19 07:35:00','2026-10-19 09:58:00','Arrived',1,1,1,1),(68,'2026-10-20 10:10:00','2026-10-20 12:25:00','2026-10-20 10:06:00','2026-10-20 12:18:00','Arrived',1,1,1,1),(69,'2026-10-21 12:50:00','2026-10-21 15:05:00','2026-10-21 13:01:00','2026-10-21 15:14:00','Arrived',1,1,1,1),(70,'2026-10-22 15:30:00','2026-10-22 17:45:00','2026-10-22 15:48:00','2026-10-22 18:07:00','Arrived',1,1,1,1),(71,'2026-10-23 18:15:00','2026-10-23 20:35:00','2026-10-23 18:14:00','2026-10-23 20:29:00','Arrived',1,1,1,1),(72,'2026-10-24 20:40:00','2026-10-24 23:00:00','2026-10-24 20:57:00','2026-10-24 23:16:00','Arrived',1,1,1,1),(73,'2026-10-25 22:30:00','2026-10-26 00:45:00','2026-10-25 22:34:00','2026-10-26 00:52:00','Arrived',1,1,1,1);
/*!40000 ALTER TABLE `Flight_Instance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Flight_Operational_Details`
--

DROP TABLE IF EXISTS `Flight_Operational_Details`;
/*!50001 DROP VIEW IF EXISTS `Flight_Operational_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Flight_Operational_Details` AS SELECT 
 1 AS `Flight_Number`,
 1 AS `Instance_ID`,
 1 AS `Tail_Number`,
 1 AS `Aircraft_Model`,
 1 AS `Gate_Number`,
 1 AS `Terminal_Number`,
 1 AS `Airport`,
 1 AS `Runway_Code`,
 1 AS `Scheduled_Departure`,
 1 AS `Actual_Departure`,
 1 AS `Scheduled_Arrival`,
 1 AS `Actual_Arrival`,
 1 AS `Instance_Status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Gate`
--

DROP TABLE IF EXISTS `Gate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Gate` (
  `Gate_ID` int NOT NULL AUTO_INCREMENT,
  `Gate_Number` varchar(3) NOT NULL,
  `Gate_Status` enum('Open','Closed','Maintenance') NOT NULL,
  `Terminal_ID` int DEFAULT NULL,
  PRIMARY KEY (`Gate_ID`),
  KEY `fk_Gate_Terminal` (`Terminal_ID`),
  CONSTRAINT `fk_Gate_Terminal` FOREIGN KEY (`Terminal_ID`) REFERENCES `Terminal` (`Terminal_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Gate`
--

LOCK TABLES `Gate` WRITE;
/*!40000 ALTER TABLE `Gate` DISABLE KEYS */;
INSERT INTO `Gate` VALUES (1,'G15','Open',1),(2,'G16','Open',1),(3,'G17','Open',1),(4,'G18','Open',2),(5,'G19','Open',2),(6,'G20','Open',3),(7,'G21','Open',4),(8,'G22','Open',5),(9,'G23','Open',6),(10,'G24','Open',6),(11,'G25','Open',7),(12,'G26','Open',8),(13,'G27','Open',9),(14,'G28','Closed',10),(15,'G29','Maintenance',11),(16,'G30','Open',12),(17,'G31','Open',13),(18,'G32','Open',14),(19,'G33','Closed',15),(20,'G34','Maintenance',16),(21,'G35','Open',17),(22,'G36','Open',18),(23,'G37','Open',19),(24,'G38','Closed',20),(25,'G39','Maintenance',21),(26,'G40','Open',22),(27,'G41','Open',23),(28,'G42','Open',24),(29,'G43','Closed',25),(30,'G44','Maintenance',26),(31,'G45','Open',27),(32,'G46','Open',28),(33,'G47','Open',29),(34,'G48','Closed',30),(35,'G49','Maintenance',31),(36,'G50','Open',32),(37,'G51','Open',33),(38,'G52','Open',34),(39,'G53','Closed',35),(40,'G54','Maintenance',36),(41,'G55','Open',37),(42,'G56','Open',38),(43,'G57','Open',39),(44,'G58','Closed',40),(45,'G59','Maintenance',41),(46,'G60','Open',42),(47,'G61','Open',43),(48,'G62','Open',44),(49,'G63','Closed',45),(50,'G64','Maintenance',46),(51,'G65','Open',47),(52,'G66','Open',48),(53,'G67','Open',49),(54,'G68','Closed',50),(55,'G69','Maintenance',51),(56,'G70','Open',52),(57,'G71','Open',53),(58,'G72','Open',54),(59,'G73','Closed',55),(60,'G74','Maintenance',56);
/*!40000 ALTER TABLE `Gate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Gate_Details`
--

DROP TABLE IF EXISTS `Gate_Details`;
/*!50001 DROP VIEW IF EXISTS `Gate_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Gate_Details` AS SELECT 
 1 AS `Gate_ID`,
 1 AS `Gate_Number`,
 1 AS `Gate_Status`,
 1 AS `Terminal_Name`,
 1 AS `Terminal_Number`,
 1 AS `Airport_Name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Passenger`
--

DROP TABLE IF EXISTS `Passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Passenger` (
  `Passenger_ID` int NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(100) NOT NULL,
  `Last_Name` varchar(100) NOT NULL,
  `Passport_Number` varchar(20) DEFAULT NULL,
  `Nationality` varchar(100) NOT NULL,
  `Contact_Number` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  PRIMARY KEY (`Passenger_ID`),
  UNIQUE KEY `Passenger_Email` (`Email`),
  UNIQUE KEY `Passport_Number` (`Passport_Number`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Passenger`
--

LOCK TABLES `Passenger` WRITE;
/*!40000 ALTER TABLE `Passenger` DISABLE KEYS */;
INSERT INTO `Passenger` VALUES (1,'Nikhil','Kumar','Y8905182','India','+919366201988','nikhilkumar@gmail.com'),(2,'Rahul','Sharma','Y8905183','India','+919366201989','rahulsharma@gmail.com'),(3,'Priya','Nair','Y8905184','India','+919366201990','priyanair@gmail.com'),(4,'Arjun','Mehta','Y8905185','India','+919366201991','arjunmehta@gmail.com'),(5,'Sneha','Reddy','Y8905186','India','+919366201992','snehareddy@gmail.com'),(6,'Vikram','Rao','Y8905187','India','+919366201993','trr@gmail.com'),(7,'Ananya','Singh','Y8905188','India','+919366201994','ananyasingh@gmail.com'),(8,'Neha','Kapoor','Y8905189','India','+919366201995','nehakapoor@gmail.com'),(9,'Riya','Menon','Y8905190','India','+919366201996','riyamenon@gmail.com'),(10,'Pooja','Iyer','Y8905191','India','+919366201997','poojaiyer@gmail.com'),(11,'Vivaan','Reddy','Y8905192','India','+919366202001','vivaanreddy11@gmail.com'),(12,'Arjun','Singh','Y8905193','India','+919366202002','arjunsingh12@gmail.com'),(13,'Ishaan','Gupta','Y8905194','India','+919366202003','ishaangupta13@gmail.com'),(14,'Ananya','Chopra','Y8905195','India','+919366202004','ananyachopra14@gmail.com'),(15,'Saanvi','Desai','Y8905196','United Arab Emirates','+919366202005','saanvidesai15@gmail.com'),(16,'Myra','Yadav','Y8905197','India','+919366202006','myrayadav16@gmail.com'),(17,'Priya','Reddy','Y8905198','Singapore','+919366202007','priyareddy17@gmail.com'),(18,'Karan','Singh','Y8905199','India','+919366202008','karansingh18@gmail.com'),(19,'Sneha','Gupta','Y8905200','India','+919366202009','snehagupta19@gmail.com'),(20,'Riya','Chopra','Y8905201','India','+919366202010','riyachopra20@gmail.com'),(21,'Suresh','Desai','Y8905202','India','+919366202011','sureshdesai21@gmail.com'),(22,'Divya','Yadav','Y8905203','United Arab Emirates','+919366202012','divyayadav22@gmail.com'),(23,'Farhan','Reddy','Y8905204','India','+919366202013','farhanreddy23@gmail.com'),(24,'Ishita','Singh','Y8905205','Singapore','+919366202014','ishitasingh24@gmail.com'),(25,'Sanjay','Gupta','Y8905206','India','+919366202015','sanjaygupta25@gmail.com'),(26,'Naveen','Chopra','Y8905207','India','+919366202016','naveenchopra26@gmail.com'),(27,'Harish','Desai','Y8905208','India','+919366202017','harishdesai27@gmail.com'),(28,'Aditya','Yadav','Y8905209','India','+919366202018','adityayadav28@gmail.com'),(29,'Reyansh','Reddy','Y8905210','United Arab Emirates','+919366202019','reyanshreddy29@gmail.com'),(30,'Shaurya','Singh','Y8905211','India','+919366202020','shauryasingh30@gmail.com'),(31,'Aadhya','Gupta','Y8905212','Singapore','+919366202021','aadhyagupta31@gmail.com'),(32,'Anika','Chopra','Y8905213','India','+919366202022','anikachopra32@gmail.com'),(33,'Kiara','Desai','Y8905214','India','+919366202023','kiaradesai33@gmail.com'),(34,'Rahul','Yadav','Y8905215','India','+919366202024','rahulyadav34@gmail.com'),(35,'Vikram','Reddy','Y8905216','India','+919366202025','vikramreddy35@gmail.com'),(36,'Pooja','Singh','Y8905217','United Arab Emirates','+919366202026','poojasingh36@gmail.com'),(37,'Kavya','Gupta','Y8905218','India','+919366202027','kavyagupta37@gmail.com'),(38,'Rajesh','Chopra','Y8905219','Singapore','+919366202028','rajeshchopra38@gmail.com'),(39,'Aisha','Desai','Y8905220','India','+919366202029','aishadesai39@gmail.com'),(40,'Imran','Yadav','Y8905221','India','+919366202030','imranyadav40@gmail.com'),(41,'Megha','Reddy','Y8905222','India','+919366202031','meghareddy41@gmail.com'),(42,'Varun','Singh','Y8905223','India','+919366202032','varunsingh42@gmail.com'),(43,'Pallavi','Gupta','Y8905224','United Arab Emirates','+919366202033','pallavigupta43@gmail.com'),(44,'Aarav','Chopra','Y8905225','India','+919366202034','aaravchopra44@gmail.com'),(45,'Vihaan','Desai','Y8905226','Singapore','+919366202035','vihaandesai45@gmail.com'),(46,'Krishna','Yadav','Y8905227','India','+919366202036','krishnayadav46@gmail.com'),(47,'Atharv','Reddy','Y8905228','India','+919366202037','atharvreddy47@gmail.com'),(48,'Diya','Singh','Y8905229','India','+919366202038','diyasingh48@gmail.com'),(49,'Ira','Gupta','Y8905230','India','+919366202039','iragupta49@gmail.com'),(50,'Meera','Chopra','Y8905231','United Arab Emirates','+919366202040','meerachopra50@gmail.com'),(51,'Rohan','Desai','Y8905232','India','+919366202041','rohandesai51@gmail.com'),(52,'Nikhil','Yadav','Y8905233','Singapore','+919366202042','nikhilyadav52@gmail.com'),(53,'Neha','Reddy','Y8905234','India','+919366202043','nehareddy53@gmail.com'),(54,'Amit','Singh','Y8905235','India','+919366202044','amitsingh54@gmail.com'),(55,'Manish','Gupta','Y8905236','India','+919366202045','manishgupta55@gmail.com'),(56,'Zoya','Chopra','Y8905237','India','+919366202046','zoyachopra56@gmail.com'),(57,'Tanya','Desai','Y8905238','United Arab Emirates','+919366202047','tanyadesai57@gmail.com'),(58,'Rakesh','Yadav','Y8905239','India','+919366202048','rakeshyadav58@gmail.com'),(59,'Tanvi','Reddy','Y8905240','Singapore','+919366202049','tanvireddy59@gmail.com'),(60,'Shreya','Singh','Y8905241','India','+919366202050','shreyasingh60@gmail.com');
/*!40000 ALTER TABLE `Passenger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Passenger_Booking_Details`
--

DROP TABLE IF EXISTS `Passenger_Booking_Details`;
/*!50001 DROP VIEW IF EXISTS `Passenger_Booking_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Passenger_Booking_Details` AS SELECT 
 1 AS `Passenger_ID`,
 1 AS `Passenger_Name`,
 1 AS `Passport_Number`,
 1 AS `Booking_ID`,
 1 AS `Booking_Date`,
 1 AS `Booking_Status`,
 1 AS `Seat_Number`,
 1 AS `Class`,
 1 AS `Booking_Price`,
 1 AS `Flight_Number`,
 1 AS `Instance_ID`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `Passenger_Manifest`
--

DROP TABLE IF EXISTS `Passenger_Manifest`;
/*!50001 DROP VIEW IF EXISTS `Passenger_Manifest`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Passenger_Manifest` AS SELECT 
 1 AS `Passenger_ID`,
 1 AS `Passenger_Name`,
 1 AS `Passport_Number`,
 1 AS `Nationality`,
 1 AS `Contact_Number`,
 1 AS `Email`,
 1 AS `Flight_ID`,
 1 AS `Flight_Number`,
 1 AS `Airline_Name`,
 1 AS `From_Airport_ID`,
 1 AS `From_Airport_Name`,
 1 AS `From_IATA`,
 1 AS `From_City`,
 1 AS `To_Airport_ID`,
 1 AS `To_Airport_Name`,
 1 AS `To_IATA`,
 1 AS `To_City`,
 1 AS `Scheduled_Departure`,
 1 AS `Flight_Instance_Status`,
 1 AS `Booking_ID`,
 1 AS `Seat_Number`,
 1 AS `Class`,
 1 AS `Booking_Status`,
 1 AS `CheckIn_Status`,
 1 AS `Boarding_Status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Payment`
--

DROP TABLE IF EXISTS `Payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payment` (
  `Payment_ID` int NOT NULL AUTO_INCREMENT,
  `Booking_ID` int NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `Payment_Date` datetime NOT NULL,
  `Payment_Method` varchar(100) NOT NULL,
  `Payment_Status` enum('Pending','Payment Received','Failed','Refunded') NOT NULL,
  `Transaction_Reference` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Payment_ID`),
  UNIQUE KEY `Transaction_Reference` (`Transaction_Reference`),
  KEY `Fk_Payment_BookingID` (`Booking_ID`),
  CONSTRAINT `Fk_Payment_BookingID` FOREIGN KEY (`Booking_ID`) REFERENCES `Booking` (`Booking_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payment`
--

LOCK TABLES `Payment` WRITE;
/*!40000 ALTER TABLE `Payment` DISABLE KEYS */;
INSERT INTO `Payment` VALUES (1,1,5365.65,'2026-08-15 14:30:00','Credit Card','Payment Received','TXNRFE1009829'),(2,2,6200.00,'2026-09-10 10:05:00','Credit Card','Payment Received','TXNRFE1009830'),(3,3,7200.00,'2026-09-11 11:35:00','UPI','Payment Received','TXNRFE1009831'),(4,4,8500.00,'2026-09-12 12:05:00','Debit Card','Payment Received','TXNRFE1009832'),(5,5,9100.00,'2026-09-13 13:05:00','Credit Card','Payment Received','TXNRFE1009833'),(6,6,5800.00,'2026-09-14 14:05:00','UPI','Payment Received','TXNRFE1009834'),(7,7,6500.00,'2026-09-15 15:05:00','Credit Card','Payment Received','TXNRFE1009835'),(8,8,7600.00,'2026-09-16 16:05:00','UPI','Payment Received','TXNRFE1009836'),(9,9,8800.00,'2026-09-17 17:05:00','Debit Card','Payment Received','TXNRFE1009837'),(10,10,6900.00,'2026-09-18 18:05:00','Credit Card','Payment Received','TXNRFE1009838'),(11,11,6100.00,'2026-09-19 19:05:00','UPI','Payment Received','TXNRFE1009839'),(12,12,7300.00,'2026-09-20 20:05:00','Credit Card','Payment Received','TXNRFE1009840'),(13,13,5500.00,'2026-09-21 08:05:00','Credit Card','Payment Received','TXNRFE1009841'),(14,14,6200.00,'2026-09-22 08:42:00','Credit Card','Payment Received','TXNRFE1009842'),(15,15,7200.00,'2026-09-23 09:19:00','UPI','Pending','TXNRFE1009843'),(16,16,8500.00,'2026-09-24 09:56:00','Debit Card','Failed','TXNRFE1009844'),(17,17,9100.00,'2026-09-25 10:33:00','Credit Card','Refunded','TXNRFE1009845'),(18,18,5800.00,'2026-09-26 11:10:00','Credit Card','Payment Received','TXNRFE1009846'),(19,19,6500.00,'2026-09-27 11:47:00','Credit Card','Payment Received','TXNRFE1009847'),(20,20,7600.00,'2026-09-28 12:24:00','UPI','Pending','TXNRFE1009848'),(21,21,8800.00,'2026-09-29 13:01:00','Debit Card','Failed','TXNRFE1009849'),(22,22,6900.00,'2026-09-30 13:38:00','Credit Card','Refunded','TXNRFE1009850'),(23,23,5500.00,'2026-10-01 14:15:00','Credit Card','Payment Received','TXNRFE1009851'),(24,24,6200.00,'2026-10-02 14:52:00','Credit Card','Payment Received','TXNRFE1009852'),(25,25,7200.00,'2026-10-03 15:29:00','UPI','Pending','TXNRFE1009853'),(26,26,8500.00,'2026-10-04 16:06:00','Debit Card','Failed','TXNRFE1009854'),(27,27,9100.00,'2026-10-05 16:43:00','Credit Card','Refunded','TXNRFE1009855'),(28,28,5800.00,'2026-10-06 17:20:00','Credit Card','Payment Received','TXNRFE1009856'),(29,29,6500.00,'2026-10-07 17:57:00','Credit Card','Payment Received','TXNRFE1009857'),(30,30,7600.00,'2026-10-08 08:34:00','UPI','Pending','TXNRFE1009858'),(31,31,8800.00,'2026-10-09 09:11:00','Debit Card','Failed','TXNRFE1009859'),(32,32,6900.00,'2026-10-10 09:48:00','Credit Card','Refunded','TXNRFE1009860'),(33,33,5500.00,'2026-10-11 10:25:00','Credit Card','Payment Received','TXNRFE1009861'),(34,34,6200.00,'2026-10-12 11:02:00','Credit Card','Payment Received','TXNRFE1009862'),(35,35,7200.00,'2026-10-13 11:39:00','UPI','Pending','TXNRFE1009863'),(36,36,8500.00,'2026-10-14 12:16:00','Debit Card','Failed','TXNRFE1009864'),(37,37,9100.00,'2026-10-15 12:53:00','Credit Card','Refunded','TXNRFE1009865'),(38,38,5800.00,'2026-10-16 13:30:00','Credit Card','Payment Received','TXNRFE1009866'),(39,39,6500.00,'2026-10-17 14:07:00','Credit Card','Payment Received','TXNRFE1009867'),(40,40,7600.00,'2026-10-18 14:44:00','UPI','Pending','TXNRFE1009868'),(41,41,8800.00,'2026-10-19 15:21:00','Debit Card','Failed','TXNRFE1009869'),(42,42,6900.00,'2026-10-20 15:58:00','Credit Card','Refunded','TXNRFE1009870'),(43,43,5500.00,'2026-10-21 16:35:00','Credit Card','Payment Received','TXNRFE1009871'),(44,44,6200.00,'2026-10-22 17:12:00','Credit Card','Payment Received','TXNRFE1009872'),(45,45,7200.00,'2026-10-23 17:49:00','UPI','Pending','TXNRFE1009873'),(46,46,8500.00,'2026-10-24 08:26:00','Debit Card','Failed','TXNRFE1009874'),(47,47,9100.00,'2026-10-25 09:03:00','Credit Card','Refunded','TXNRFE1009875'),(48,48,5800.00,'2026-09-21 09:40:00','Credit Card','Payment Received','TXNRFE1009876'),(49,49,6500.00,'2026-09-22 10:17:00','Credit Card','Payment Received','TXNRFE1009877'),(50,50,7600.00,'2026-09-23 10:54:00','UPI','Pending','TXNRFE1009878'),(51,51,8800.00,'2026-09-24 11:31:00','Debit Card','Failed','TXNRFE1009879'),(52,52,6900.00,'2026-09-25 12:08:00','Credit Card','Refunded','TXNRFE1009880'),(53,53,5500.00,'2026-09-26 12:45:00','Credit Card','Payment Received','TXNRFE1009881'),(54,54,6200.00,'2026-09-27 13:22:00','Credit Card','Payment Received','TXNRFE1009882'),(55,55,7200.00,'2026-09-28 13:59:00','UPI','Pending','TXNRFE1009883'),(56,56,8500.00,'2026-09-29 14:36:00','Debit Card','Failed','TXNRFE1009884'),(57,57,9100.00,'2026-09-30 15:13:00','Credit Card','Refunded','TXNRFE1009885'),(58,58,5800.00,'2026-10-01 15:50:00','Credit Card','Payment Received','TXNRFE1009886'),(59,59,6500.00,'2026-10-02 16:27:00','Credit Card','Payment Received','TXNRFE1009887'),(60,60,7600.00,'2026-10-03 17:04:00','UPI','Pending','TXNRFE1009888'),(61,61,8800.00,'2026-10-04 17:41:00','Debit Card','Failed','TXNRFE1009889'),(62,62,6900.00,'2026-10-05 08:18:00','Credit Card','Refunded','TXNRFE1009890');
/*!40000 ALTER TABLE `Payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Role`
--

DROP TABLE IF EXISTS `Role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role` (
  `Role_ID` int NOT NULL AUTO_INCREMENT,
  `Role_Name` varchar(100) NOT NULL,
  `Department_ID` int NOT NULL,
  PRIMARY KEY (`Role_ID`),
  UNIQUE KEY `Unique_Role_Per_Dept` (`Role_Name`,`Department_ID`),
  KEY `fk_Role_Department` (`Department_ID`),
  CONSTRAINT `fk_Role_Department` FOREIGN KEY (`Department_ID`) REFERENCES `Department` (`Department_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Role`
--

LOCK TABLES `Role` WRITE;
/*!40000 ALTER TABLE `Role` DISABLE KEYS */;
INSERT INTO `Role` VALUES (53,'Accounts Executive',41),(20,'Administrative Officer',8),(4,'Air Traffic Controller',2),(64,'Airline Relations Executive',52),(24,'Airport Firefighter',12),(1,'Airport Manager',1),(30,'Airport Medical Officer',18),(49,'Airport Planning Analyst',37),(25,'Airside Safety Officer',13),(60,'Application Support Analyst',48),(39,'Apron Controller',27),(5,'ATC Supervisor',2),(10,'Baggage Handler',4),(11,'Baggage Supervisor',4),(8,'Boarding Gate Agent',3),(57,'Business Continuity Analyst',45),(23,'Cargo Operations Agent',11),(41,'Cargo Security Officer',29),(7,'Check-in Agent',3),(48,'Commercial Services Officer',36),(32,'Compliance Officer',20),(47,'Concessions Coordinator',35),(9,'Customer Service Executive',3),(44,'Customs Liaison Officer',32),(58,'Cybersecurity Analyst',46),(61,'Data Analyst',49),(18,'Database Administrator',7),(70,'Document Controller',58),(35,'Electrical Technician',23),(31,'Emergency Planning Officer',19),(51,'Energy Analyst',39),(50,'Environmental Officer',38),(34,'Facilities Coordinator',22),(21,'Flight Operations Controller',9),(38,'Fuel Operations Coordinator',26),(3,'Gate Coordinator',1),(37,'Ground Equipment Technician',25),(22,'Ground Operations Supervisor',10),(16,'Ground Technician',6),(19,'HR Executive',8),(36,'HVAC Technician',24),(43,'Immigration Liaison Officer',31),(26,'Landside Operations Officer',14),(29,'Lost Property Officer',17),(15,'Maintenance Engineer',6),(59,'Network Engineer',47),(66,'Operations Control Centre Officer',54),(2,'Operations Supervisor',2),(46,'Parking Operations Supervisor',34),(42,'Passenger Assistance Agent',30),(28,'Passenger Relations Officer',16),(54,'Payroll Officer',42),(68,'Perimeter Security Officer',56),(52,'Procurement Officer',40),(63,'Protocol Officer',51),(62,'Public Relations Officer',50),(56,'Quality Assurance Officer',44),(40,'Ramp Services Agent',28),(6,'Runway Coordinator',2),(33,'Safety Inspector',21),(14,'Security Head',5),(12,'Security Officer',5),(13,'Security Screener',5),(65,'Slot Coordinator',53),(69,'Staff Transport Supervisor',57),(17,'System Administrator',7),(27,'Terminal Duty Manager',15),(55,'Training Coordinator',43),(45,'Transport Coordinator',33),(67,'Wildlife Hazard Officer',55);
/*!40000 ALTER TABLE `Role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Role_Details`
--

DROP TABLE IF EXISTS `Role_Details`;
/*!50001 DROP VIEW IF EXISTS `Role_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Role_Details` AS SELECT 
 1 AS `Role_ID`,
 1 AS `Role_Name`,
 1 AS `Department_ID`,
 1 AS `Department_Name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Runway`
--

DROP TABLE IF EXISTS `Runway`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Runway` (
  `Runway_ID` int NOT NULL AUTO_INCREMENT,
  `Runway_Code` varchar(10) NOT NULL,
  `Runway_Length` decimal(6,2) NOT NULL,
  `Runway_Status` enum('Active','Inactive','Maintenance') NOT NULL,
  `Airport_ID` int DEFAULT NULL,
  PRIMARY KEY (`Runway_ID`),
  KEY `fk_Runway_Airport` (`Airport_ID`),
  CONSTRAINT `fk_Runway_Airport` FOREIGN KEY (`Airport_ID`) REFERENCES `Airport` (`Airport_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Runway`
--

LOCK TABLES `Runway` WRITE;
/*!40000 ALTER TABLE `Runway` DISABLE KEYS */;
INSERT INTO `Runway` VALUES (1,'09L/27R',4260.00,'Active',1),(2,'09R/27L',3810.00,'Active',1),(3,'14/32',3445.00,'Active',2),(4,'09/27',4000.00,'Active',3),(5,'09/27',4000.00,'Active',4),(6,'09/27',2743.00,'Active',5),(7,'08/26',3200.00,'Active',6),(8,'14/32',3658.00,'Active',7),(9,'05/23',4000.00,'Maintenance',8),(10,'10/28',4260.00,'Inactive',9),(11,'12/30',3810.00,'Active',10),(12,'18/36',3500.00,'Active',11),(13,'11/29',2900.00,'Active',12),(14,'04/22',4100.00,'Maintenance',13),(15,'06/24',3300.00,'Inactive',14),(16,'09/27',2743.00,'Active',15),(17,'08/26',3200.00,'Active',16),(18,'14/32',3658.00,'Active',17),(19,'05/23',4000.00,'Maintenance',18),(20,'10/28',4260.00,'Inactive',19),(21,'12/30',3810.00,'Active',20),(22,'18/36',3500.00,'Active',21),(23,'11/29',2900.00,'Active',22),(24,'04/22',4100.00,'Maintenance',23),(25,'06/24',3300.00,'Inactive',24),(26,'09/27',2743.00,'Active',25),(27,'08/26',3200.00,'Active',26),(28,'14/32',3658.00,'Active',27),(29,'05/23',4000.00,'Maintenance',28),(30,'10/28',4260.00,'Inactive',29),(31,'12/30',3810.00,'Active',30),(32,'18/36',3500.00,'Active',31),(33,'11/29',2900.00,'Active',32),(34,'04/22',4100.00,'Maintenance',33),(35,'06/24',3300.00,'Inactive',34),(36,'09/27',2743.00,'Active',35),(37,'08/26',3200.00,'Active',36),(38,'14/32',3658.00,'Active',37),(39,'05/23',4000.00,'Maintenance',38),(40,'10/28',4260.00,'Inactive',39),(41,'12/30',3810.00,'Active',40),(42,'18/36',3500.00,'Active',41),(43,'11/29',2900.00,'Active',42),(44,'04/22',4100.00,'Maintenance',43),(45,'06/24',3300.00,'Inactive',44),(46,'09/27',2743.00,'Active',45),(47,'08/26',3200.00,'Active',46),(48,'14/32',3658.00,'Active',47),(49,'05/23',4000.00,'Maintenance',48),(50,'10/28',4260.00,'Inactive',49),(51,'12/30',3810.00,'Active',50),(52,'18/36',3500.00,'Active',51),(53,'11/29',2900.00,'Active',52),(54,'04/22',4100.00,'Maintenance',53),(55,'06/24',3300.00,'Inactive',54);
/*!40000 ALTER TABLE `Runway` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Runway_Details`
--

DROP TABLE IF EXISTS `Runway_Details`;
/*!50001 DROP VIEW IF EXISTS `Runway_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Runway_Details` AS SELECT 
 1 AS `Runway_ID`,
 1 AS `Runway_Code`,
 1 AS `Runway_Length`,
 1 AS `Runway_Status`,
 1 AS `Airport_ID`,
 1 AS `Airport_Name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Terminal`
--

DROP TABLE IF EXISTS `Terminal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Terminal` (
  `Terminal_ID` int NOT NULL AUTO_INCREMENT,
  `Terminal_Number` varchar(4) DEFAULT NULL,
  `Terminal_Name` varchar(100) NOT NULL,
  `Terminal_Status` enum('Operational','Under Construction','Closed') DEFAULT NULL,
  `Airport_ID` int DEFAULT NULL,
  PRIMARY KEY (`Terminal_ID`),
  KEY `fk_Terminal_Airport` (`Airport_ID`),
  CONSTRAINT `fk_Terminal_Airport` FOREIGN KEY (`Airport_ID`) REFERENCES `Airport` (`Airport_ID`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Terminal`
--

LOCK TABLES `Terminal` WRITE;
/*!40000 ALTER TABLE `Terminal` DISABLE KEYS */;
INSERT INTO `Terminal` VALUES (1,'T1','Domestic Terminal','Operational',1),(2,'T2','International Terminal','Operational',1),(3,'T1','Terminal 1','Operational',2),(4,'T2','Terminal 2','Operational',2),(5,'T1','Terminal 1','Operational',3),(6,'T1','Terminal 1','Operational',4),(7,'T1','Domestic Terminal','Operational',5),(8,'T2','International Terminal','Operational',6),(9,'T3','Terminal 1','Operational',7),(10,'T1','Domestic Terminal','Operational',8),(11,'T2','International Terminal','Operational',9),(12,'T3','Terminal 1','Operational',10),(13,'T1','Domestic Terminal','Operational',11),(14,'T2','International Terminal','Operational',12),(15,'T3','Terminal 1','Operational',13),(16,'T1','Domestic Terminal','Operational',14),(17,'T2','International Terminal','Operational',15),(18,'T3','Terminal 1','Operational',16),(19,'T1','Domestic Terminal','Operational',17),(20,'T2','International Terminal','Operational',18),(21,'T3','Terminal 1','Operational',19),(22,'T1','Domestic Terminal','Operational',20),(23,'T2','International Terminal','Under Construction',21),(24,'T3','Terminal 1','Operational',22),(25,'T1','Domestic Terminal','Operational',23),(26,'T2','International Terminal','Operational',24),(27,'T3','Terminal 1','Operational',25),(28,'T1','Domestic Terminal','Operational',26),(29,'T2','International Terminal','Operational',27),(30,'T3','Terminal 1','Operational',28),(31,'T1','Domestic Terminal','Operational',29),(32,'T2','International Terminal','Operational',30),(33,'T3','Terminal 1','Operational',31),(34,'T1','Domestic Terminal','Operational',32),(35,'T2','International Terminal','Operational',33),(36,'T3','Terminal 1','Operational',34),(37,'T1','Domestic Terminal','Operational',35),(38,'T2','International Terminal','Under Construction',36),(39,'T3','Terminal 1','Operational',37),(40,'T1','Domestic Terminal','Operational',38),(41,'T2','International Terminal','Operational',39),(42,'T3','Terminal 1','Operational',40),(43,'T1','Domestic Terminal','Operational',41),(44,'T2','International Terminal','Operational',42),(45,'T3','Terminal 1','Operational',43),(46,'T1','Domestic Terminal','Operational',44),(47,'T2','International Terminal','Operational',45),(48,'T3','Terminal 1','Operational',46),(49,'T1','Domestic Terminal','Under Construction',47),(50,'T2','International Terminal','Operational',48),(51,'T3','Terminal 1','Operational',49),(52,'T1','Domestic Terminal','Operational',50),(53,'T2','International Terminal','Operational',51),(54,'T3','Terminal 1','Operational',52),(55,'T1','Domestic Terminal','Operational',53),(56,'T2','International Terminal','Operational',54);
/*!40000 ALTER TABLE `Terminal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `Terminal_Details`
--

DROP TABLE IF EXISTS `Terminal_Details`;
/*!50001 DROP VIEW IF EXISTS `Terminal_Details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Terminal_Details` AS SELECT 
 1 AS `Terminal_ID`,
 1 AS `Terminal_Number`,
 1 AS `Terminal_Name`,
 1 AS `Terminal_Status`,
 1 AS `Airport_ID`,
 1 AS `Airport_Name`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'AF_DB2'
--

--
-- Dumping routines for database 'AF_DB2'
--
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Aircraft` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Aircraft`(
    IN Tail_Number VARCHAR(20),
    IN Model VARCHAR(100),
    IN Capacity INT,
    IN Airline_ID INT
)
BEGIN
    INSERT INTO Aircraft (Tail_Number, Model, Capacity, Airline_ID)
    VALUES (Tail_Number, Model, Capacity, Airline_ID);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Airline` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Airline`(
    IN Name VARCHAR(100),
    IN IATA_Code CHAR(2),
    IN ICAO_Code CHAR(3),
    IN Country VARCHAR(100)
)
BEGIN
    INSERT INTO Airline (Name, IATA_Code, ICAO_Code, Country)
    VALUES (Name, IATA_Code, ICAO_Code, Country);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Airport` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Airport`(
    IN IATA_Code VARCHAR(3),
    IN Airport_Name VARCHAR(100),
    IN Airport_City VARCHAR(100),
    IN Airport_Country VARCHAR(100)
)
BEGIN
    INSERT INTO Airport (IATA_Code, Airport_Name, Airport_City, Airport_Country)
    VALUES (IATA_Code, Airport_Name, Airport_City, Airport_Country);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Baggage` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Baggage`(
    IN Weight_KG DECIMAL(10,2),
    IN Baggage_Type VARCHAR(50),
    IN Baggage_Status ENUM('Checked-In','Screened','Sorted','Loaded','In-Transit','Unloaded','Claimed','Lost'),
    IN Booking_ID INT
)
BEGIN
    INSERT INTO Baggage (
        Weight_KG,
        Baggage_Type,
        Baggage_Status,
        Booking_ID
    )
    VALUES (
        Weight_KG,
        Baggage_Type,
        Baggage_Status,
        Booking_ID
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Booking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Booking`(
    IN Booking_Status ENUM('Pending','Confirmed','Cancelled','Refunded'),
    IN Booking_Price DECIMAL(10,2),
    IN Seat_Number VARCHAR(3),
    IN Class VARCHAR(50),
    IN Passenger_ID INT,
    IN Instance_ID INT
)
BEGIN
    INSERT INTO Booking (
        Booking_Date,
        Booking_Status,
        Booking_Price,
        Seat_Number,
        Class,
        Passenger_ID,
        Instance_ID
    )
    VALUES (
        NOW(),
        Booking_Status,
        Booking_Price,
        Seat_Number,
        Class,
        Passenger_ID,
        Instance_ID
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Check_In` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Check_In`(
    IN Booking_ID INT,
    IN CheckIn_Time DATETIME,
    IN CheckIn_Status ENUM('Pending','Checked-In','No Show'),
    IN Boarding_Status ENUM('Not Boarded','Boarding','Boarded')
)
BEGIN
    INSERT INTO Check_In (
        Booking_ID,
        CheckIn_Time,
        CheckIn_Status,
        Boarding_Status
    )
    VALUES (
        Booking_ID,
        CheckIn_Time,
        CheckIn_Status,
        Boarding_Status
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Employee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Employee`(
    IN p_Employee_Name VARCHAR(100),
    IN p_Employee_Email VARCHAR(100),
    IN p_Contact_Number VARCHAR(100),
    IN p_Department_ID INT,
    IN p_Role_ID INT,
    IN p_Hire_Date DATE,
    IN p_Employee_Status ENUM('Active','On Leave','Resigned')
)
BEGIN
    INSERT INTO Employee (
        Employee_Name,
        Employee_Email,
        Contact_Number,
        Department_ID,
        Role_ID,
        Hire_Date,
        Employee_Status
    )
    VALUES (
        p_Employee_Name,
        p_Employee_Email,
        p_Contact_Number,
        p_Department_ID,
        p_Role_ID,
        p_Hire_Date,
        p_Employee_Status
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Flight` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Flight`(
    IN Flight_Number VARCHAR(100),
    IN Airline_ID INT,
    IN Departure_Airport_ID INT,
    IN Arrival_Airport_ID INT,
    IN Scheduled_Departure_Time TIME,
    IN Scheduled_Arrival_Time TIME,
    IN Status ENUM('Scheduled','Delayed','Cancelled')
)
BEGIN
    INSERT INTO Flight (
        Flight_Number,
        Airline_ID,
        Departure_Airport_ID,
        Arrival_Airport_ID,
        Scheduled_Departure_Time,
        Scheduled_Arrival_Time,
        Status
    )
    VALUES (
        Flight_Number,
        Airline_ID,
        Departure_Airport_ID,
        Arrival_Airport_ID,
        Scheduled_Departure_Time,
        Scheduled_Arrival_Time,
        Status
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Flight_Instance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Flight_Instance`(
    IN Scheduled_Departure DATETIME,
    IN Scheduled_Arrival DATETIME,
    IN Actual_Departure DATETIME,
    IN Actual_Arrival DATETIME,
    IN Flight_Instance_Status ENUM('On Time','Scheduled','Delayed','Boarding','Departed','Arrived','Cancelled'),
    IN Flight_ID INT,
    IN Aircraft_ID INT,
    IN Gate_ID INT,
    IN Runway_ID INT
)
BEGIN
    INSERT INTO Flight_Instance (
        Scheduled_Departure,
        Scheduled_Arrival,
        Actual_Departure,
        Actual_Arrival,
        Flight_Instance_Status,
        Flight_ID,
        Aircraft_ID,
        Gate_ID,
        Runway_ID
    )
    VALUES (
        Scheduled_Departure,
        Scheduled_Arrival,
        Actual_Departure,
        Actual_Arrival,
        Flight_Instance_Status,
        Flight_ID,
        Aircraft_ID,
        Gate_ID,
        Runway_ID
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Gate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Gate`(
    IN Gate_Number VARCHAR(3),
    IN Gate_Status ENUM('Open','Closed','Maintenance'),
    IN Terminal_ID INT
)
BEGIN
    INSERT INTO Gate (Gate_Number, Gate_Status, Terminal_ID)
    VALUES (Gate_Number, Gate_Status, Terminal_ID);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Passenger` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Passenger`(
    IN First_Name VARCHAR(100),
    IN Last_Name VARCHAR(100),
    IN Passport_Number VARCHAR(20),
    IN Nationality VARCHAR(100),
    IN Contact_Number VARCHAR(100),
    IN Email VARCHAR(100)
)
BEGIN
    INSERT INTO Passenger (
        First_Name,
        Last_Name,
        Passport_Number,
        Nationality,
        Contact_Number,
        Email
    )
    VALUES (
        First_Name,
        Last_Name,
        Passport_Number,
        Nationality,
        Contact_Number,
        Email
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Payment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Payment`(
    IN Booking_ID INT,
    IN Amount DECIMAL(10,2),
    IN Payment_Date DATETIME,
    IN Payment_Method VARCHAR(100),
    IN Payment_Status ENUM('Pending','Payment Received','Failed','Refunded'),
    IN Transaction_Reference VARCHAR(100)
)
BEGIN
    INSERT INTO Payment (
        Booking_ID,
        Amount,
        Payment_Date,
        Payment_Method,
        Payment_Status,
        Transaction_Reference
    )
    VALUES (
        Booking_ID,
        Amount,
        Payment_Date,
        Payment_Method,
        Payment_Status,
        Transaction_Reference
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Role` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Role`(
    IN p_Role_Name VARCHAR(100),
    IN p_Department_ID INT
)
BEGIN
    INSERT INTO Role (Role_Name, Department_ID)
    VALUES (p_Role_Name, p_Department_ID);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Runway` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Runway`(
    IN Runway_Code VARCHAR(10),
    IN Runway_Length DECIMAL(6,2),
    IN Runway_Status ENUM('Active','Inactive','Maintenance'),
    IN Airport_ID INT
)
BEGIN
    INSERT INTO Runway (
        Runway_Code,
        Runway_Length,
        Runway_Status,
        Airport_ID
    )
    VALUES (
        Runway_Code,
        Runway_Length,
        Runway_Status,
        Airport_ID
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Add_Terminal` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Add_Terminal`(
    IN Terminal_Number VARCHAR(4),
    IN Terminal_Name VARCHAR(100),
    IN Terminal_Status ENUM('Operational','Under Construction','Closed'),
    IN Airport_ID INT
)
BEGIN
    INSERT INTO Terminal (
        Terminal_Number,
        Terminal_Name,
        Terminal_Status,
        Airport_ID
    )
    VALUES (
        Terminal_Number,
        Terminal_Name,
        Terminal_Status,
        Airport_ID
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Aircraft_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Aircraft_To_Edit`( IN id INT)
BEGIN
    SELECT a.Aircraft_ID,a.Tail_Number,a.Model,a.Capacity,
    al.Name AS Airline_Name,a.Airline_ID
    FROM Aircraft a JOIN Airline al 
    ON a.Airline_ID=al.Airline_ID
    WHERE a.Aircraft_ID=id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Airline_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Airline_To_Edit`(IN id INT)
BEGIN
    SELECT al.Airline_ID, al.Name, al.IATA_Code, al.ICAO_Code, al.Country
    FROM Airline al
    WHERE al.Airline_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Airport_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Airport_To_Edit`(IN id INT)
BEGIN
    SELECT a.Airport_ID, a.IATA_Code, a.Airport_Name,
           a.Airport_City, a.Airport_Country
    FROM Airport a
    WHERE a.Airport_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Booking_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Booking_To_Edit`(IN id INT)
BEGIN
    SELECT 
        b.*, 
        py.Payment_Method, 
        py.Payment_Status, 
        py.Transaction_Reference,
        c.CheckIn_Status, 
        c.Boarding_Status,
        ba.Baggage_Type, 
        ba.Weight_KG, 
        ba.Baggage_Status
    FROM Booking b
    LEFT JOIN Payment py ON b.Booking_ID = py.Booking_ID
    LEFT JOIN Check_In c ON b.Booking_ID = c.Booking_ID
    LEFT JOIN Baggage ba ON b.Booking_ID = ba.Booking_ID
    WHERE b.Booking_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Aircraft` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Aircraft`(IN Aircraft_ID INT)
BEGIN
    DELETE FROM Aircraft
    WHERE Aircraft.Aircraft_ID = Aircraft_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Airline` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Airline`(IN Airline_ID INT)
BEGIN
    DELETE FROM Airline
    WHERE Airline.Airline_ID = Airline_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Airport` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Airport`(IN Airport_ID INT)
BEGIN
    DELETE FROM Airport
    WHERE Airport.Airport_ID = Airport_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Baggage` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Baggage`(IN Baggage_ID INT)
BEGIN
    DELETE FROM Baggage
    WHERE Baggage.Baggage_ID = Baggage_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Booking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Booking`(IN Booking_ID INT)
BEGIN
    DELETE FROM Baggage
    WHERE Baggage.Booking_ID = Booking_ID;

    DELETE FROM Check_In
    WHERE Check_In.Booking_ID = Booking_ID;

    DELETE FROM Payment
    WHERE Payment.Booking_ID = Booking_ID;

    DELETE FROM Booking
    WHERE Booking.Booking_ID = Booking_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Check_In` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Check_In`(IN CheckIn_ID INT)
BEGIN
    DELETE FROM Check_In
    WHERE Check_In.CheckIn_ID = CheckIn_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Employee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Employee`(IN Employee_ID INT)
BEGIN
    DELETE FROM Employee
    WHERE Employee.Employee_ID = Employee_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Flight` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Flight`(IN Flight_ID INT)
BEGIN
    DELETE FROM Flight
    WHERE Flight.Flight_ID = Flight_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Flight_Instance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Flight_Instance`(IN Instance_ID INT)
BEGIN
    DELETE FROM Flight_Instance
    WHERE Flight_Instance.Instance_ID = Instance_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Gate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Gate`(IN Gate_ID INT)
BEGIN
    DELETE FROM Gate
    WHERE Gate.Gate_ID = Gate_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Passenger` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Passenger`(IN Passenger_ID INT)
BEGIN
    DELETE FROM Passenger
    WHERE Passenger.Passenger_ID = Passenger_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Payment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Payment`(IN Payment_ID INT)
BEGIN
    DELETE FROM Payment
    WHERE Payment.Payment_ID = Payment_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Role` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Role`(
    IN p_Role_ID INT
)
BEGIN
    DELETE FROM Role
    WHERE Role_ID = p_Role_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Runway` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Runway`(IN Runway_ID INT)
BEGIN
    DELETE FROM Runway
    WHERE Runway.Runway_ID = Runway_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Delete_Terminal` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Delete_Terminal`(IN Terminal_ID INT)
BEGIN
    DELETE FROM Terminal
    WHERE Terminal.Terminal_ID = Terminal_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Department_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Department_To_Edit`(IN id INT)
BEGIN
    SELECT *
    FROM Department d
    WHERE d.Department_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Employee_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Employee_To_Edit`(IN id INT )
BEGIN

SELECT 	e.Employee_ID, e.Employee_Name, e.Hire_Date, e.Employee_Status,e.Employee_Email,e.Contact_Number,
e.Department_ID,d.Department_Name, e.Role_ID, r.Role_Name
FROM Employee e 
LEFT JOIN Department d ON e.Department_ID = d.Department_ID 
LEFT JOIN Role r ON e.Role_ID = r.Role_ID 
WHERE e.Employee_ID=id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Flight_Instance_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Flight_Instance_To_Edit`(IN id INT)
BEGIN
    SELECT fi.Instance_ID, fi.Scheduled_Departure,
           fi.Scheduled_Arrival, fi.Actual_Departure,
           fi.Actual_Arrival, fi.Flight_Instance_Status,
           fi.Flight_ID, fi.Aircraft_ID, fi.Gate_ID, fi.Runway_ID
    FROM Flight_Instance fi
    WHERE fi.Instance_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Flight_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Flight_To_Edit`(IN id INT)
BEGIN
    SELECT f.Flight_ID, f.Flight_Number,
           al.Name AS Airline_Name, f.Airline_ID,
           da.Airport_Name AS Departure_Airport,
           f.Departure_Airport_ID,
           aa.Airport_Name AS Arrival_Airport,
           f.Arrival_Airport_ID,
           f.Scheduled_Departure_Time,
           f.Scheduled_Arrival_Time, f.Status
    FROM Flight f
    JOIN Airline al
        ON f.Airline_ID = al.Airline_ID
    JOIN Airport da
        ON f.Departure_Airport_ID = da.Airport_ID
    JOIN Airport aa
        ON f.Arrival_Airport_ID = aa.Airport_ID
    WHERE f.Flight_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Gate_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Gate_To_Edit`(IN id INT)
BEGIN
    SELECT g.Gate_ID, g.Gate_Number, g.Gate_Status,
           t.Terminal_Name, g.Terminal_ID
    FROM Gate g
    JOIN Terminal t
        ON g.Terminal_ID = t.Terminal_ID
    WHERE g.Gate_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Passenger_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Passenger_To_Edit`(IN id INT)
BEGIN
    SELECT p.Passenger_ID, p.First_Name, p.Last_Name,
           p.Passport_Number, p.Nationality,
           p.Contact_Number, p.Email
    FROM Passenger p
    WHERE p.Passenger_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Role_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Role_To_Edit`(IN id INT)
BEGIN
 
 SELECT r.Role_ID,r.Role_Name,r.Department_ID,
d.Department_Name FROM Role r JOIN Department d 
ON r.Department_ID=d.Department_ID
WHERE r.Role_Id=id;
 
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Runway_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Runway_To_Edit`(IN id INT)
BEGIN
    SELECT r.Runway_ID, r.Runway_Code, r.Runway_Length, r.Runway_Status, r.Airport_ID, a.Airport_Name 
    FROM Runway r JOIN Airport a 
    ON r.Airport_ID = a.Airport_ID 
    WHERE r.Runway_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Terminal_To_Edit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Terminal_To_Edit`(IN id INT)
BEGIN
    SELECT t.Terminal_ID, t.Terminal_Number, t.Terminal_Name, t.Terminal_Status, t.Airport_ID, a.Airport_Name
    FROM Terminal t
    JOIN Airport a ON t.Airport_ID = a.Airport_ID
    WHERE t.Terminal_ID = id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Aircraft` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Aircraft`(IN p_Tail_Number VARCHAR(20), IN p_Model VARCHAR(100), IN p_Capacity INT, IN p_Airline_ID INT, IN p_Aircraft_ID INT)
BEGIN
    UPDATE Aircraft
    SET Tail_Number = p_Tail_Number, Model = p_Model, Capacity = p_Capacity, Airline_ID = p_Airline_ID
    WHERE Aircraft_ID = p_Aircraft_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Airline` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Airline`(IN p_Name VARCHAR(100), IN p_IATA_Code CHAR(2), IN p_ICAO_Code CHAR(3), IN p_Country VARCHAR(100), IN p_Airline_ID INT)
BEGIN
    UPDATE Airline
    SET Name = p_Name, IATA_Code = p_IATA_Code, ICAO_Code = p_ICAO_Code, Country = p_Country
    WHERE Airline_ID = p_Airline_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Airport` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Airport`(IN p_IATA_Code VARCHAR(3), IN p_Airport_Name VARCHAR(100), IN p_Airport_City VARCHAR(100), IN p_Airport_Country VARCHAR(100), IN p_Airport_ID INT)
BEGIN
    UPDATE Airport
    SET IATA_Code = p_IATA_Code, Airport_Name = p_Airport_Name, Airport_City = p_Airport_City, Airport_Country = p_Airport_Country
    WHERE Airport_ID = p_Airport_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Booking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Booking`(IN p_Passenger_ID INT, IN p_Instance_ID INT, IN p_Seat_Number VARCHAR(3), IN p_Class VARCHAR(50), IN p_Booking_Price DECIMAL(10,2), IN p_Booking_Status VARCHAR(20), IN p_Payment_Method VARCHAR(100), IN p_Payment_Status VARCHAR(20), IN p_Transaction_Reference VARCHAR(100), IN p_CheckIn_Status VARCHAR(20), IN p_Boarding_Status VARCHAR(20), IN p_Baggage_Type VARCHAR(50), IN p_Weight_KG DECIMAL(10,2), IN p_Baggage_Status VARCHAR(20), IN p_Booking_ID INT)
BEGIN
    UPDATE Booking
    SET Booking_Status = p_Booking_Status, Booking_Price = p_Booking_Price, Seat_Number = p_Seat_Number, Class = p_Class, Passenger_ID = p_Passenger_ID, Instance_ID = p_Instance_ID
    WHERE Booking_ID = p_Booking_ID;

    UPDATE Payment
    SET Amount = p_Booking_Price, Payment_Method = p_Payment_Method, Payment_Status = p_Payment_Status, Transaction_Reference = p_Transaction_Reference
    WHERE Booking_ID = p_Booking_ID;

    UPDATE Check_In
    SET CheckIn_Status = p_CheckIn_Status, Boarding_Status = p_Boarding_Status
    WHERE Booking_ID = p_Booking_ID;

    UPDATE Baggage
    SET Weight_KG = p_Weight_KG, Baggage_Type = p_Baggage_Type, Baggage_Status = p_Baggage_Status
    WHERE Booking_ID = p_Booking_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Department` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Department`(IN p_Department_Name VARCHAR(100), IN p_Description VARCHAR(255), IN p_Department_ID INT)
BEGIN
    UPDATE Department
    SET Department_Name = p_Department_Name, Description = p_Description
    WHERE Department_ID = p_Department_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Employee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Employee`(IN p_Employee_Name VARCHAR(100), IN p_Employee_Email VARCHAR(100), IN p_Contact_Number VARCHAR(100), IN p_Department_ID INT, IN p_Role_ID INT, IN p_Hire_Date DATE, IN p_Employee_Status VARCHAR(20), IN p_Employee_ID INT)
BEGIN
    UPDATE Employee
    SET Employee_Name = p_Employee_Name, Employee_Email = p_Employee_Email, Contact_Number = p_Contact_Number, Department_ID = p_Department_ID, Role_ID = p_Role_ID, Hire_Date = p_Hire_Date, Employee_Status = p_Employee_Status
    WHERE Employee_ID = p_Employee_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Flight` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Flight`(IN p_Flight_Number VARCHAR(100), IN p_Airline_ID INT, IN p_Departure_Airport_ID INT, IN p_Arrival_Airport_ID INT, IN p_Scheduled_Departure_Time TIME, IN p_Scheduled_Arrival_Time TIME, IN p_Status VARCHAR(20), IN p_Flight_ID INT)
BEGIN
    UPDATE Flight
    SET Flight_Number = p_Flight_Number, Airline_ID = p_Airline_ID, Departure_Airport_ID = p_Departure_Airport_ID, Arrival_Airport_ID = p_Arrival_Airport_ID, Scheduled_Departure_Time = p_Scheduled_Departure_Time, Scheduled_Arrival_Time = p_Scheduled_Arrival_Time, Status = p_Status
    WHERE Flight_ID = p_Flight_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Flight_Instance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Flight_Instance`(IN p_Scheduled_Departure DATETIME, IN p_Scheduled_Arrival DATETIME, IN p_Actual_Departure DATETIME, IN p_Actual_Arrival DATETIME, IN p_Flight_Instance_Status VARCHAR(20), IN p_Flight_ID INT, IN p_Aircraft_ID INT, IN p_Gate_ID INT, IN p_Runway_ID INT, IN p_Instance_ID INT)
BEGIN
    UPDATE Flight_Instance
    SET Scheduled_Departure = p_Scheduled_Departure, Scheduled_Arrival = p_Scheduled_Arrival, Actual_Departure = p_Actual_Departure, Actual_Arrival = p_Actual_Arrival, Flight_Instance_Status = p_Flight_Instance_Status, Flight_ID = p_Flight_ID, Aircraft_ID = p_Aircraft_ID, Gate_ID = p_Gate_ID, Runway_ID = p_Runway_ID
    WHERE Instance_ID = p_Instance_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Gate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Gate`(IN p_Gate_Number VARCHAR(3), IN p_Gate_Status VARCHAR(20), IN p_Terminal_ID INT, IN p_Gate_ID INT)
BEGIN
    UPDATE Gate
    SET Gate_Number = p_Gate_Number, Gate_Status = p_Gate_Status, Terminal_ID = p_Terminal_ID
    WHERE Gate_ID = p_Gate_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Passenger` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Passenger`(IN p_First_Name VARCHAR(100), IN p_Last_Name VARCHAR(100), IN p_Passport_Number VARCHAR(20), IN p_Nationality VARCHAR(100), IN p_Contact_Number VARCHAR(100), IN p_Email VARCHAR(100), IN p_Passenger_ID INT)
BEGIN
    UPDATE Passenger
    SET First_Name = p_First_Name, Last_Name = p_Last_Name, Passport_Number = p_Passport_Number, Nationality = p_Nationality, Contact_Number = p_Contact_Number, Email = p_Email
    WHERE Passenger_ID = p_Passenger_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Role` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Role`(IN p_Role_Name VARCHAR(100), IN p_Department_ID INT, IN p_Role_ID INT)
BEGIN
    UPDATE Role
    SET Role_Name = p_Role_Name, Department_ID = p_Department_ID
    WHERE Role_ID = p_Role_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Runway` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Runway`(IN p_Runway_Code VARCHAR(10), IN p_Runway_Length DECIMAL(6,2), IN p_Runway_Status VARCHAR(20), IN p_Airport_ID INT, IN p_Runway_ID INT)
BEGIN
    UPDATE Runway
    SET Runway_Code = p_Runway_Code, Runway_Length = p_Runway_Length, Runway_Status = p_Runway_Status, Airport_ID = p_Airport_ID
    WHERE Runway_ID = p_Runway_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 8.0.46.
--
/*!50003 DROP PROCEDURE IF EXISTS `Update_Terminal` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `Update_Terminal`(IN p_Terminal_Number VARCHAR(4), IN p_Terminal_Name VARCHAR(100), IN p_Terminal_Status VARCHAR(30), IN p_Airport_ID INT, IN p_Terminal_ID INT)
BEGIN
    UPDATE Terminal
    SET Terminal_Number = p_Terminal_Number, Terminal_Name = p_Terminal_Name, Terminal_Status = p_Terminal_Status, Airport_ID = p_Airport_ID
    WHERE Terminal_ID = p_Terminal_ID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `AF_DB2`
--

USE `AF_DB2`;

--
-- Final view structure for view `Aircraft_Details`
--

/*!50001 DROP VIEW IF EXISTS `Aircraft_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Aircraft_Details` AS SELECT `a`.`Aircraft_ID` AS `Aircraft_ID`,`a`.`Tail_Number` AS `Tail_Number`,`a`.`Model` AS `Model`,`a`.`Capacity` AS `Capacity`,`a`.`Airline_ID` AS `Airline_ID`,`al`.`Name` AS `Airline_Name` FROM (`Aircraft` `a` JOIN `Airline` `al` ON((`a`.`Airline_ID` = `al`.`Airline_ID`))) ORDER BY `a`.`Aircraft_ID` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Airport_Infrastructure`
--

/*!50001 DROP VIEW IF EXISTS `Airport_Infrastructure`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Airport_Infrastructure` AS SELECT `Ai`.`IATA_Code` AS `IATA_Code`,`Ai`.`Airport_Name` AS `Airport_Name`,`Ai`.`Airport_City` AS `Airport_City`,`T`.`Terminal_Number` AS `Terminal_Number`,`T`.`Terminal_Name` AS `Terminal_Name`,`T`.`Terminal_Status` AS `Terminal_Status`,`G`.`Gate_Number` AS `Gate_Number`,`G`.`Gate_Status` AS `Gate_Status`,`R`.`Runway_Code` AS `Runway_Code`,`R`.`Runway_Length` AS `Runway_Length`,`R`.`Runway_Status` AS `Runway_Status` FROM (((`Airport` `Ai` JOIN `Terminal` `T` ON((`Ai`.`Airport_ID` = `T`.`Airport_ID`))) JOIN `Gate` `G` ON((`T`.`Terminal_ID` = `G`.`Terminal_ID`))) JOIN `Runway` `R` ON((`Ai`.`Airport_ID` = `R`.`Airport_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Booking_Details`
--

/*!50001 DROP VIEW IF EXISTS `Booking_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Booking_Details` AS SELECT `b`.`Booking_ID` AS `Booking_ID`,concat(`p`.`First_Name`,' ',`p`.`Last_Name`) AS `Passenger_Name`,`p`.`Passport_Number` AS `Passport_Number`,`f`.`Flight_Number` AS `Flight_Number`,`b`.`Seat_Number` AS `Seat_Number`,`b`.`Class` AS `Class`,`b`.`Booking_Price` AS `Booking_Price`,`b`.`Booking_Status` AS `Booking_Status`,`py`.`Payment_Method` AS `Payment_Method`,`py`.`Payment_Status` AS `Payment_Status`,`py`.`Transaction_Reference` AS `Transaction_Reference`,`c`.`CheckIn_Status` AS `CheckIn_Status`,`c`.`Boarding_Status` AS `Boarding_Status`,`ba`.`Baggage_Type` AS `Baggage_Type`,`ba`.`Weight_KG` AS `Weight_KG`,`ba`.`Baggage_Status` AS `Baggage_Status` FROM (((((((`Booking` `b` LEFT JOIN `Passenger` `p` ON((`b`.`Passenger_ID` = `p`.`Passenger_ID`))) LEFT JOIN `Flight_Instance` `fi` ON((`b`.`Instance_ID` = `fi`.`Instance_ID`))) LEFT JOIN `Flight` `f` ON((`fi`.`Flight_ID` = `f`.`Flight_ID`))) LEFT JOIN `Payment` `py` ON((`b`.`Booking_ID` = `py`.`Booking_ID`))) LEFT JOIN `Check_In` `c` ON((`b`.`Booking_ID` = `c`.`Booking_ID`))) LEFT JOIN (SELECT `Baggage`.`Booking_ID` AS `Booking_ID`,MAX(`Baggage`.`Baggage_ID`) AS `First_Bag_ID` FROM `Baggage` GROUP BY `Baggage`.`Booking_ID`) `bm` ON((`b`.`Booking_ID` = `bm`.`Booking_ID`))) LEFT JOIN `Baggage` `ba` ON((`bm`.`First_Bag_ID` = `ba`.`Baggage_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Booking_Status_Details`
--

/*!50001 DROP VIEW IF EXISTS `Booking_Status_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Booking_Status_Details` AS SELECT `Bo`.`Booking_ID` AS `Booking_ID`,concat(`P`.`First_Name`,' ',`P`.`Last_Name`) AS `Passenger_Name`,`F`.`Flight_Number` AS `Flight_Number`,`Bo`.`Booking_Status` AS `Booking_Status`,`Py`.`Amount` AS `Amount`,`Py`.`Payment_Method` AS `Payment_Method`,`Py`.`Payment_Status` AS `Payment_Status`,`C`.`CheckIn_Status` AS `CheckIn_Status`,`C`.`Boarding_Status` AS `Boarding_Status`,`Ba`.`Baggage_Type` AS `Baggage_Type`,`Ba`.`Weight_KG` AS `Weight_KG`,`Ba`.`Baggage_Status` AS `Baggage_Status` FROM ((((((`Booking` `Bo` JOIN `Passenger` `P` ON((`Bo`.`Passenger_ID` = `P`.`Passenger_ID`))) JOIN `Payment` `Py` ON((`Bo`.`Booking_ID` = `Py`.`Booking_ID`))) JOIN `Check_In` `C` ON((`Bo`.`Booking_ID` = `C`.`Booking_ID`))) JOIN `Baggage` `Ba` ON((`Bo`.`Booking_ID` = `Ba`.`Booking_ID`))) JOIN `Flight_Instance` `Fi` ON((`Bo`.`Instance_ID` = `Fi`.`Instance_ID`))) JOIN `Flight` `F` ON((`Fi`.`Flight_ID` = `F`.`Flight_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Employee_Details`
--

/*!50001 DROP VIEW IF EXISTS `Employee_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Employee_Details` AS SELECT `e`.`Employee_ID` AS `Employee_ID`,`e`.`Employee_Name` AS `Employee_Name`,`e`.`Employee_Email` AS `Employee_Email`,`e`.`Contact_Number` AS `Contact_Number`,`e`.`Hire_Date` AS `Hire_Date`,`e`.`Employee_Status` AS `Employee_Status`,`e`.`Department_ID` AS `Department_ID`,`d`.`Department_Name` AS `Department_Name`,`e`.`Role_ID` AS `Role_ID`,`r`.`Role_Name` AS `Role_Name` FROM ((`Employee` `e` LEFT JOIN `Department` `d` ON((`e`.`Department_ID` = `d`.`Department_ID`))) LEFT JOIN `Role` `r` ON((`e`.`Role_ID` = `r`.`Role_ID`))) ORDER BY `e`.`Employee_ID` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Flight_Details`
--

/*!50001 DROP VIEW IF EXISTS `Flight_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Flight_Details` AS SELECT `f`.`Flight_ID` AS `Flight_ID`,`f`.`Flight_Number` AS `Flight_Number`,`a`.`Name` AS `Airline_Name`,`dep`.`Airport_Name` AS `Departure_Airport`,`arr`.`Airport_Name` AS `Arrival_Airport`,`f`.`Scheduled_Departure_Time` AS `Scheduled_Departure_Time`,`f`.`Scheduled_Arrival_Time` AS `Scheduled_Arrival_Time`,`f`.`Status` AS `Flight_Status` FROM (((`Flight` `f` JOIN `Airline` `a` ON((`f`.`Airline_ID` = `a`.`Airline_ID`))) JOIN `Airport` `dep` ON((`f`.`Departure_Airport_ID` = `dep`.`Airport_ID`))) JOIN `Airport` `arr` ON((`f`.`Arrival_Airport_ID` = `arr`.`Airport_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Flight_Operational_Details`
--

/*!50001 DROP VIEW IF EXISTS `Flight_Operational_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Flight_Operational_Details` AS SELECT `f`.`Flight_Number` AS `Flight_Number`,`fi`.`Instance_ID` AS `Instance_ID`,`ac`.`Tail_Number` AS `Tail_Number`,`ac`.`Model` AS `Aircraft_Model`,`g`.`Gate_Number` AS `Gate_Number`,`t`.`Terminal_Number` AS `Terminal_Number`,`ap`.`Airport_Name` AS `Airport`,`r`.`Runway_Code` AS `Runway_Code`,`fi`.`Scheduled_Departure` AS `Scheduled_Departure`,`fi`.`Actual_Departure` AS `Actual_Departure`,`fi`.`Scheduled_Arrival` AS `Scheduled_Arrival`,`fi`.`Actual_Arrival` AS `Actual_Arrival`,`fi`.`Flight_Instance_Status` AS `Instance_Status` FROM ((((((`Flight_Instance` `fi` LEFT JOIN `Flight` `f` ON((`fi`.`Flight_ID` = `f`.`Flight_ID`))) LEFT JOIN `Aircraft` `ac` ON((`fi`.`Aircraft_ID` = `ac`.`Aircraft_ID`))) LEFT JOIN `Gate` `g` ON((`fi`.`Gate_ID` = `g`.`Gate_ID`))) LEFT JOIN `Terminal` `t` ON((`g`.`Terminal_ID` = `t`.`Terminal_ID`))) LEFT JOIN `Airport` `ap` ON((`t`.`Airport_ID` = `ap`.`Airport_ID`))) LEFT JOIN `Runway` `r` ON((`fi`.`Runway_ID` = `r`.`Runway_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Gate_Details`
--

/*!50001 DROP VIEW IF EXISTS `Gate_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Gate_Details` AS SELECT `Gate`.`Gate_ID` AS `Gate_ID`,`Gate`.`Gate_Number` AS `Gate_Number`,`Gate`.`Gate_Status` AS `Gate_Status`,`t`.`Terminal_Name` AS `Terminal_Name`,`t`.`Terminal_Number` AS `Terminal_Number`,`a`.`Airport_Name` AS `Airport_Name` FROM ((`Gate` LEFT JOIN `Terminal` `t` ON((`Gate`.`Terminal_ID` = `t`.`Terminal_ID`))) LEFT JOIN `Airport` `a` ON((`t`.`Airport_ID` = `a`.`Airport_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Passenger_Booking_Details`
--

/*!50001 DROP VIEW IF EXISTS `Passenger_Booking_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Passenger_Booking_Details` AS SELECT `P`.`Passenger_ID` AS `Passenger_ID`,concat(`P`.`First_Name`,' ',`P`.`Last_Name`) AS `Passenger_Name`,`P`.`Passport_Number` AS `Passport_Number`,`B`.`Booking_ID` AS `Booking_ID`,`B`.`Booking_Date` AS `Booking_Date`,`B`.`Booking_Status` AS `Booking_Status`,`B`.`Seat_Number` AS `Seat_Number`,`B`.`Class` AS `Class`,`B`.`Booking_Price` AS `Booking_Price`,`F`.`Flight_Number` AS `Flight_Number`,`Fi`.`Instance_ID` AS `Instance_ID` FROM (((`Passenger` `P` JOIN `Booking` `B` ON((`P`.`Passenger_ID` = `B`.`Passenger_ID`))) JOIN `Flight_Instance` `Fi` ON((`B`.`Instance_ID` = `Fi`.`Instance_ID`))) JOIN `Flight` `F` ON((`Fi`.`Flight_ID` = `F`.`Flight_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Passenger_Manifest`
--

/*!50001 DROP VIEW IF EXISTS `Passenger_Manifest`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Passenger_Manifest` AS SELECT `p`.`Passenger_ID` AS `Passenger_ID`,concat(`p`.`First_Name`,' ',`p`.`Last_Name`) AS `Passenger_Name`,`p`.`Passport_Number` AS `Passport_Number`,`p`.`Nationality` AS `Nationality`,`p`.`Contact_Number` AS `Contact_Number`,`p`.`Email` AS `Email`,`f`.`Flight_ID` AS `Flight_ID`,`f`.`Flight_Number` AS `Flight_Number`,`al`.`Name` AS `Airline_Name`,`dep`.`Airport_ID` AS `From_Airport_ID`,`dep`.`Airport_Name` AS `From_Airport_Name`,`dep`.`IATA_Code` AS `From_IATA`,`dep`.`Airport_City` AS `From_City`,`arr`.`Airport_ID` AS `To_Airport_ID`,`arr`.`Airport_Name` AS `To_Airport_Name`,`arr`.`IATA_Code` AS `To_IATA`,`arr`.`Airport_City` AS `To_City`,`fi`.`Scheduled_Departure` AS `Scheduled_Departure`,`fi`.`Flight_Instance_Status` AS `Flight_Instance_Status`,`b`.`Booking_ID` AS `Booking_ID`,`b`.`Seat_Number` AS `Seat_Number`,`b`.`Class` AS `Class`,`b`.`Booking_Status` AS `Booking_Status`,`c`.`CheckIn_Status` AS `CheckIn_Status`,`c`.`Boarding_Status` AS `Boarding_Status` FROM (((((((`Booking` `b` JOIN `Passenger` `p` ON((`b`.`Passenger_ID` = `p`.`Passenger_ID`))) JOIN `Flight_Instance` `fi` ON((`fi`.`Instance_ID` = `b`.`Instance_ID`))) JOIN `Flight` `f` ON((`f`.`Flight_ID` = `fi`.`Flight_ID`))) JOIN `Airline` `al` ON((`al`.`Airline_ID` = `f`.`Airline_ID`))) JOIN `Airport` `dep` ON((`f`.`Departure_Airport_ID` = `dep`.`Airport_ID`))) JOIN `Airport` `arr` ON((`f`.`Arrival_Airport_ID` = `arr`.`Airport_ID`))) LEFT JOIN `Check_In` `c` ON((`b`.`Booking_ID` = `c`.`Booking_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Role_Details`
--

/*!50001 DROP VIEW IF EXISTS `Role_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Role_Details` AS SELECT `r`.`Role_ID` AS `Role_ID`,`r`.`Role_Name` AS `Role_Name`,`r`.`Department_ID` AS `Department_ID`,`d`.`Department_Name` AS `Department_Name` FROM (`Role` `r` JOIN `Department` `d` ON((`r`.`Department_ID` = `d`.`Department_ID`))) ORDER BY `r`.`Role_ID` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Runway_Details`
--

/*!50001 DROP VIEW IF EXISTS `Runway_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Runway_Details` AS SELECT `Runway`.`Runway_ID` AS `Runway_ID`,`Runway`.`Runway_Code` AS `Runway_Code`,`Runway`.`Runway_Length` AS `Runway_Length`,`Runway`.`Runway_Status` AS `Runway_Status`,`a`.`Airport_ID` AS `Airport_ID`,`a`.`Airport_Name` AS `Airport_Name` FROM (`Runway` JOIN `Airport` `a` ON((`Runway`.`Airport_ID` = `a`.`Airport_ID`))) ORDER BY `Runway`.`Runway_ID` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Terminal_Details`
--

/*!50001 DROP VIEW IF EXISTS `Terminal_Details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `Terminal_Details` AS SELECT `t`.`Terminal_ID` AS `Terminal_ID`,`t`.`Terminal_Number` AS `Terminal_Number`,`t`.`Terminal_Name` AS `Terminal_Name`,`t`.`Terminal_Status` AS `Terminal_Status`,`a`.`Airport_ID` AS `Airport_ID`,`a`.`Airport_Name` AS `Airport_Name` FROM (`Terminal` `t` JOIN `Airport` `a` ON((`t`.`Airport_ID` = `a`.`Airport_ID`))) ORDER BY `t`.`Terminal_ID` */;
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

-- Dump completed on 2026-10-28 15:19:36
