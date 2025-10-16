-- MySQL dump 10.13  Distrib 8.3.0, for Linux (x86_64)
--
-- Host: localhost    Database: library_db
-- ------------------------------------------------------
-- Server version	8.3.0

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
-- Current Database: `library_db`
--

/*!40000 DROP DATABASE IF EXISTS `library_db`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `library_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `library_db`;

--
-- Table structure for table `authors`
--

DROP TABLE IF EXISTS `authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authors` (
  `author_id` int NOT NULL AUTO_INCREMENT,
  `author_name` varchar(100) NOT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`author_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authors`
--

LOCK TABLES `authors` WRITE;
/*!40000 ALTER TABLE `authors` DISABLE KEYS */;
INSERT INTO `authors` (`author_id`, `author_name`, `nationality`) VALUES (1,'George Orwell','British'),(2,'J.K. Rowling','British'),(3,'Isaac Asimov','American'),(4,'Stephen Hawking','British'),(5,'Yuval Noah Harari','Israeli'),(6,'Agatha Christie','British'),(7,'Neil Gaiman','British'),(8,'Carl Sagan','American'),(9,'Malcolm Gladwell','Canadian'),(10,'Gillian Flynn','American');
/*!40000 ALTER TABLE `authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `book_authors`
--

DROP TABLE IF EXISTS `book_authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book_authors` (
  `book_id` int NOT NULL,
  `author_id` int NOT NULL,
  PRIMARY KEY (`book_id`,`author_id`),
  KEY `author_id` (`author_id`),
  CONSTRAINT `book_authors_ibfk_1` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`) ON DELETE CASCADE,
  CONSTRAINT `book_authors_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `authors` (`author_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book_authors`
--

LOCK TABLES `book_authors` WRITE;
/*!40000 ALTER TABLE `book_authors` DISABLE KEYS */;
INSERT INTO `book_authors` (`book_id`, `author_id`) VALUES (1,1),(11,1),(2,2),(12,2),(3,3),(13,3),(4,4),(5,5),(14,5),(6,6),(15,6),(7,7),(8,8),(9,9),(10,10);
/*!40000 ALTER TABLE `book_authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `book_id` int NOT NULL AUTO_INCREMENT,
  `isbn` varchar(20) NOT NULL,
  `title` varchar(200) NOT NULL,
  `publication_year` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `total_copies` int DEFAULT '1',
  `available_copies` int DEFAULT '1',
  PRIMARY KEY (`book_id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `books_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` (`book_id`, `isbn`, `title`, `publication_year`, `category_id`, `total_copies`, `available_copies`) VALUES (1,'978-0451524935','1984',1949,1,5,3),(2,'978-0439708180','Harry Potter and the Sorcerer\'s Stone',1997,6,8,5),(3,'978-0553293357','Foundation',1951,2,3,2),(4,'978-0553380163','A Brief History of Time',1988,2,4,4),(5,'978-0062316097','Sapiens: A Brief History of Humankind',2011,3,6,4),(6,'978-0062073556','Murder on the Orient Express',1934,7,4,3),(7,'978-0060853983','American Gods',2001,6,3,2),(8,'978-0345539434','Cosmos',1980,2,3,3),(9,'978-0316346627','Outliers: The Story of Success',2008,5,5,5),(10,'978-0307588371','Gone Girl',2012,7,7,4),(11,'978-0141036144','Animal Farm',1945,1,4,2),(12,'978-0439139601','Harry Potter and the Goblet of Fire',2000,6,6,3),(13,'978-0553803723','I, Robot',1950,2,3,3),(14,'978-0062316110','21 Lessons for the 21st Century',2018,3,4,4),(15,'978-0062073501','And Then There Were None',1939,7,5,4);
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `borrowings`
--

DROP TABLE IF EXISTS `borrowings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `borrowings` (
  `borrowing_id` int NOT NULL AUTO_INCREMENT,
  `member_id` int NOT NULL,
  `book_id` int NOT NULL,
  `borrow_date` date NOT NULL,
  `due_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `renewal_count` int DEFAULT '0',
  `fine_amount` decimal(8,2) DEFAULT '0.00',
  PRIMARY KEY (`borrowing_id`),
  KEY `member_id` (`member_id`),
  KEY `book_id` (`book_id`),
  CONSTRAINT `borrowings_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE,
  CONSTRAINT `borrowings_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `borrowings`
--

LOCK TABLES `borrowings` WRITE;
/*!40000 ALTER TABLE `borrowings` DISABLE KEYS */;
INSERT INTO `borrowings` (`borrowing_id`, `member_id`, `book_id`, `borrow_date`, `due_date`, `return_date`, `renewal_count`, `fine_amount`) VALUES (1,1,1,'2024-09-01','2024-09-22','2024-09-20',0,0.00),(2,2,2,'2024-09-05','2024-09-26','2024-09-25',0,0.00),(3,3,4,'2024-09-10','2024-10-01','2024-09-28',0,0.00),(4,4,5,'2024-09-15','2024-10-06','2024-10-08',0,2.00),(5,5,6,'2024-09-20','2024-10-11','2024-10-10',0,0.00),(6,1,11,'2024-10-01','2024-10-22',NULL,0,0.00),(7,2,12,'2024-10-05','2024-10-26',NULL,0,0.00),(8,6,7,'2024-10-08','2024-10-29',NULL,0,0.00),(9,7,3,'2024-10-10','2024-10-31',NULL,0,0.00),(10,8,10,'2024-09-15','2024-10-06',NULL,0,10.00),(11,9,1,'2024-09-20','2024-10-11',NULL,0,5.00),(12,2,2,'2024-09-25','2024-10-16',NULL,0,0.00),(13,5,10,'2024-09-28','2024-10-19','2024-10-15',0,0.00),(14,8,11,'2024-10-01','2024-10-22',NULL,0,0.00),(15,1,5,'2024-08-01','2024-08-22','2024-08-20',0,0.00),(16,1,8,'2024-08-25','2024-09-15','2024-09-14',0,0.00),(17,3,1,'2024-08-10','2024-08-31','2024-09-02',0,1.00),(18,3,11,'2024-09-05','2024-09-26','2024-09-24',0,0.00),(19,4,2,'2024-08-15','2024-09-05','2024-09-04',0,0.00),(20,6,15,'2024-09-01','2024-09-22','2024-09-21',0,0.00),(21,7,6,'2024-08-20','2024-09-10','2024-09-08',0,0.00);
/*!40000 ALTER TABLE `borrowings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `description` text,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` (`category_id`, `category_name`, `description`) VALUES (1,'Fiction','Fictional literature including novels and short stories'),(2,'Science','Scientific texts and research publications'),(3,'History','Historical texts and biographies'),(4,'Technology','Technology and computer science books'),(5,'Biography','Life stories and memoirs'),(6,'Fantasy','Fantasy and magical realism'),(7,'Mystery','Mystery and thriller novels');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `member_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `membership_type` enum('Student','Adult','Senior') NOT NULL,
  `join_date` date NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` (`member_id`, `first_name`, `last_name`, `email`, `membership_type`, `join_date`, `phone`) VALUES (1,'John','Smith','john.smith@email.com','Adult','2023-01-15','555-0101'),(2,'Emily','Johnson','emily.j@email.com','Student','2023-03-20','555-0102'),(3,'Michael','Williams','michael.w@email.com','Senior','2022-11-10','555-0103'),(4,'Sarah','Brown','sarah.b@email.com','Adult','2023-06-05','555-0104'),(5,'David','Jones','david.jones@email.com','Student','2024-01-12','555-0105'),(6,'Lisa','Garcia','lisa.g@email.com','Adult','2023-08-22','555-0106'),(7,'Robert','Martinez','robert.m@email.com','Senior','2022-05-30','555-0107'),(8,'Jennifer','Davis','jennifer.d@email.com','Student','2024-02-14','555-0108'),(9,'James','Rodriguez','james.r@email.com','Adult','2023-09-18','555-0109'),(10,'Maria','Wilson','maria.w@email.com','Student','2024-03-25','555-0110'),(11,'Admin','User','admin@library.com','Adult','2025-10-16','555-0000');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_books_full_info`
--

DROP TABLE IF EXISTS `vw_books_full_info`;
/*!50001 DROP VIEW IF EXISTS `vw_books_full_info`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_books_full_info` AS SELECT 
 1 AS `book_id`,
 1 AS `isbn`,
 1 AS `title`,
 1 AS `publication_year`,
 1 AS `category_name`,
 1 AS `authors`,
 1 AS `total_copies`,
 1 AS `available_copies`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_current_borrowings`
--

DROP TABLE IF EXISTS `vw_current_borrowings`;
/*!50001 DROP VIEW IF EXISTS `vw_current_borrowings`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_current_borrowings` AS SELECT 
 1 AS `borrowing_id`,
 1 AS `member_name`,
 1 AS `membership_type`,
 1 AS `book_title`,
 1 AS `isbn`,
 1 AS `borrow_date`,
 1 AS `due_date`,
 1 AS `days_overdue`,
 1 AS `fine_amount`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_member_statistics`
--

DROP TABLE IF EXISTS `vw_member_statistics`;
/*!50001 DROP VIEW IF EXISTS `vw_member_statistics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_member_statistics` AS SELECT 
 1 AS `member_id`,
 1 AS `member_name`,
 1 AS `membership_type`,
 1 AS `email`,
 1 AS `total_books_borrowed`,
 1 AS `currently_borrowed`,
 1 AS `total_fines`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'library_db'
--

--
-- Current Database: `library_db`
--

USE `library_db`;

--
-- Final view structure for view `vw_books_full_info`
--

/*!50001 DROP VIEW IF EXISTS `vw_books_full_info`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_books_full_info` AS select `b`.`book_id` AS `book_id`,`b`.`isbn` AS `isbn`,`b`.`title` AS `title`,`b`.`publication_year` AS `publication_year`,`c`.`category_name` AS `category_name`,group_concat(`a`.`author_name` separator ', ') AS `authors`,`b`.`total_copies` AS `total_copies`,`b`.`available_copies` AS `available_copies` from (((`books` `b` left join `categories` `c` on((`b`.`category_id` = `c`.`category_id`))) left join `book_authors` `ba` on((`b`.`book_id` = `ba`.`book_id`))) left join `authors` `a` on((`ba`.`author_id` = `a`.`author_id`))) group by `b`.`book_id`,`b`.`isbn`,`b`.`title`,`b`.`publication_year`,`c`.`category_name`,`b`.`total_copies`,`b`.`available_copies` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_current_borrowings`
--

/*!50001 DROP VIEW IF EXISTS `vw_current_borrowings`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_current_borrowings` AS select `br`.`borrowing_id` AS `borrowing_id`,concat(`m`.`first_name`,' ',`m`.`last_name`) AS `member_name`,`m`.`membership_type` AS `membership_type`,`b`.`title` AS `book_title`,`b`.`isbn` AS `isbn`,`br`.`borrow_date` AS `borrow_date`,`br`.`due_date` AS `due_date`,(to_days(curdate()) - to_days(`br`.`due_date`)) AS `days_overdue`,`br`.`fine_amount` AS `fine_amount` from ((`borrowings` `br` join `members` `m` on((`br`.`member_id` = `m`.`member_id`))) join `books` `b` on((`br`.`book_id` = `b`.`book_id`))) where (`br`.`return_date` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_member_statistics`
--

/*!50001 DROP VIEW IF EXISTS `vw_member_statistics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_member_statistics` AS select `m`.`member_id` AS `member_id`,concat(`m`.`first_name`,' ',`m`.`last_name`) AS `member_name`,`m`.`membership_type` AS `membership_type`,`m`.`email` AS `email`,count(`br`.`borrowing_id`) AS `total_books_borrowed`,count((case when (`br`.`return_date` is null) then 1 end)) AS `currently_borrowed`,sum(`br`.`fine_amount`) AS `total_fines` from (`members` `m` left join `borrowings` `br` on((`m`.`member_id` = `br`.`member_id`))) group by `m`.`member_id`,`m`.`first_name`,`m`.`last_name`,`m`.`membership_type`,`m`.`email` */;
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

-- Dump completed on 2025-10-16 21:57:13
