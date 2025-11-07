-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: thanaldb
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `auditlog_logentry`
--

DROP TABLE IF EXISTS `auditlog_logentry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditlog_logentry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `object_pk` varchar(255) NOT NULL,
  `object_id` bigint DEFAULT NULL,
  `object_repr` longtext NOT NULL,
  `action` smallint unsigned NOT NULL,
  `changes` json DEFAULT NULL,
  `timestamp` datetime(6) NOT NULL,
  `actor_id` bigint DEFAULT NULL,
  `content_type_id` int NOT NULL,
  `remote_addr` char(39) DEFAULT NULL,
  `additional_data` json DEFAULT NULL,
  `serialized_data` json DEFAULT NULL,
  `cid` varchar(255) DEFAULT NULL,
  `changes_text` longtext NOT NULL,
  `remote_port` int unsigned DEFAULT NULL,
  `actor_email` varchar(254) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `auditlog_logentry_actor_id_959271d2_fk_userapp_customuser_id` (`actor_id`),
  KEY `auditlog_logentry_content_type_id_75830218_fk_django_co` (`content_type_id`),
  KEY `auditlog_logentry_object_id_09c2eee8` (`object_id`),
  KEY `auditlog_logentry_object_pk_6e3219c0` (`object_pk`),
  KEY `auditlog_logentry_action_229afe39` (`action`),
  KEY `auditlog_logentry_timestamp_37867bb0` (`timestamp`),
  KEY `auditlog_logentry_cid_9f467263` (`cid`),
  CONSTRAINT `auditlog_logentry_actor_id_959271d2_fk_userapp_customuser_id` FOREIGN KEY (`actor_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `auditlog_logentry_content_type_id_75830218_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `auditlog_logentry_chk_2` CHECK ((`action` >= 0)),
  CONSTRAINT `auditlog_logentry_chk_3` CHECK ((`remote_port` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditlog_logentry`
--

LOCK TABLES `auditlog_logentry` WRITE;
/*!40000 ALTER TABLE `auditlog_logentry` DISABLE KEYS */;
INSERT INTO `auditlog_logentry` VALUES (1,'1',1,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"1\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"First Issue\"], \"date_paid\": [\"None\", \"2025-06-30 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:19:16.619309',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(2,'2',2,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"2\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"Second Issue \"], \"date_paid\": [\"None\", \"2025-07-03 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:19:30.918079',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(3,'2',2,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"2\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"Second Issue \", \"None\"], \"date_paid\": [\"2025-07-03 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 08:19:53.398119',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(4,'1',1,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"1\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"First Issue\", \"None\"], \"date_paid\": [\"2025-06-30 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 08:20:10.988733',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(5,'3',3,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"3\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"First Issue\"], \"date_paid\": [\"None\", \"2025-07-07 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:27:34.600916',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(6,'4',4,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"4\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"Second Issue \"], \"date_paid\": [\"None\", \"2025-07-03 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:28:01.920841',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(7,'3',3,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"3\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"First Issue\", \"None\"], \"date_paid\": [\"2025-07-07 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 08:28:18.850202',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(8,'4',4,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"4\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"Second Issue \", \"None\"], \"date_paid\": [\"2025-07-03 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 08:29:19.825075',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(9,'5',5,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"5\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"First Issue\"], \"date_paid\": [\"None\", \"2025-07-10 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:32:15.265227',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(10,'6',6,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"6\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"Second Issue \"], \"date_paid\": [\"None\", \"2025-07-03 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:32:28.397775',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(11,'5',5,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"5\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"First Issue\", \"None\"], \"date_paid\": [\"2025-07-10 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 08:36:28.967288',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(12,'6',6,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"6\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"Second Issue \", \"None\"], \"date_paid\": [\"2025-07-03 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 08:36:38.815201',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(13,'7',7,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"7\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"First Issue\"], \"date_paid\": [\"None\", \"2025-07-16 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:53:48.194857',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(14,'8',8,'Passbook ₹30 - TD10001',0,'{\"id\": [\"None\", \"8\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"Second Issue \"], \"date_paid\": [\"None\", \"2025-07-03 18:30:00\"], \"amount_paid\": [\"None\", \"30\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:54:22.364323',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(15,'7',7,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"7\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"First Issue\", \"None\"], \"date_paid\": [\"2025-07-16 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 08:54:37.656438',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(16,'10',10,'Passbook ₹20 - TD10001',0,'{\"id\": [\"None\", \"10\"], \"account\": [\"None\", \"1\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"hj\"], \"date_paid\": [\"None\", \"2025-07-04 08:59:19\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 08:59:31.833428',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(17,'8',8,'Passbook ₹30.00 - TD10001',2,'{\"id\": [\"8\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"Second Issue \", \"None\"], \"date_paid\": [\"2025-07-03 18:30:00\", \"None\"], \"amount_paid\": [\"30.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 09:00:01.581128',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(18,'10',10,'Passbook ₹20.00 - TD10001',2,'{\"id\": [\"10\", \"None\"], \"account\": [\"1\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"hj\", \"None\"], \"date_paid\": [\"2025-07-04 08:59:19\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 09:03:31.537391',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(19,'11',11,'Passbook ₹20 - TD10003',0,'{\"id\": [\"None\", \"11\"], \"account\": [\"None\", \"3\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"First Issue\"], \"date_paid\": [\"None\", \"2025-07-15 18:30:00\"], \"amount_paid\": [\"None\", \"20\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 09:19:05.017757',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(20,'12',12,'Passbook ₹30 - TD10003',0,'{\"id\": [\"None\", \"12\"], \"account\": [\"None\", \"3\"], \"paid_by\": [\"None\", \"1\"], \"remarks\": [\"None\", \"Second Issue \"], \"date_paid\": [\"None\", \"2025-07-03 18:30:00\"], \"amount_paid\": [\"None\", \"30\"], \"transactions\": [\"None\", \"transactions.Transaction.None\"]}','2025-07-04 09:19:18.099576',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(21,'11',11,'Passbook ₹20.00 - TD10003',2,'{\"id\": [\"11\", \"None\"], \"account\": [\"3\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"First Issue\", \"None\"], \"date_paid\": [\"2025-07-15 18:30:00\", \"None\"], \"amount_paid\": [\"20.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-04 09:19:25.166155',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL),(22,'12',12,'Passbook ₹30.00 - TD10003',2,'{\"id\": [\"12\", \"None\"], \"account\": [\"3\", \"None\"], \"paid_by\": [\"1\", \"None\"], \"remarks\": [\"Second Issue \", \"None\"], \"date_paid\": [\"2025-07-03 18:30:00\", \"None\"], \"amount_paid\": [\"30.00\", \"None\"], \"transactions\": [\"transactions.Transaction.None\", \"None\"]}','2025-07-07 03:51:35.179577',1,10,'127.0.0.1',NULL,NULL,NULL,'',NULL,NULL);
/*!40000 ALTER TABLE `auditlog_logentry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add content type',4,'add_contenttype'),(14,'Can change content type',4,'change_contenttype'),(15,'Can delete content type',4,'delete_contenttype'),(16,'Can view content type',4,'view_contenttype'),(17,'Can add session',5,'add_session'),(18,'Can change session',5,'change_session'),(19,'Can delete session',5,'delete_session'),(20,'Can view session',5,'view_session'),(21,'Can add user',6,'add_customuser'),(22,'Can change user',6,'change_customuser'),(23,'Can delete user',6,'delete_customuser'),(24,'Can view user',6,'view_customuser'),(25,'Can add activity log',7,'add_activitylog'),(26,'Can change activity log',7,'change_activitylog'),(27,'Can delete activity log',7,'delete_activitylog'),(28,'Can view activity log',7,'view_activitylog'),(29,'Can add account holder',8,'add_accountholder'),(30,'Can change account holder',8,'change_accountholder'),(31,'Can delete account holder',8,'delete_accountholder'),(32,'Can view account holder',8,'view_accountholder'),(33,'Can add membership fee payment',9,'add_membershipfeepayment'),(34,'Can change membership fee payment',9,'change_membershipfeepayment'),(35,'Can delete membership fee payment',9,'delete_membershipfeepayment'),(36,'Can view membership fee payment',9,'view_membershipfeepayment'),(37,'Can add passbook fee payment',10,'add_passbookfeepayment'),(38,'Can change passbook fee payment',10,'change_passbookfeepayment'),(39,'Can delete passbook fee payment',10,'delete_passbookfeepayment'),(40,'Can view passbook fee payment',10,'view_passbookfeepayment'),(41,'Can add account number tracker',11,'add_accountnumbertracker'),(42,'Can change account number tracker',11,'change_accountnumbertracker'),(43,'Can delete account number tracker',11,'delete_accountnumbertracker'),(44,'Can view account number tracker',11,'view_accountnumbertracker'),(45,'Can add deposit',12,'add_deposit'),(46,'Can change deposit',12,'change_deposit'),(47,'Can delete deposit',12,'delete_deposit'),(48,'Can view deposit',12,'view_deposit'),(49,'Can add withdrawal',13,'add_withdrawal'),(50,'Can change withdrawal',13,'change_withdrawal'),(51,'Can delete withdrawal',13,'delete_withdrawal'),(52,'Can view withdrawal',13,'view_withdrawal'),(53,'Can add transaction',14,'add_transaction'),(54,'Can change transaction',14,'change_transaction'),(55,'Can delete transaction',14,'delete_transaction'),(56,'Can view transaction',14,'view_transaction'),(57,'Can add cash holder',15,'add_cashholder'),(58,'Can change cash holder',15,'change_cashholder'),(59,'Can delete cash holder',15,'delete_cashholder'),(60,'Can view cash holder',15,'view_cashholder'),(61,'Can add cash flow',16,'add_cashflow'),(62,'Can change cash flow',16,'change_cashflow'),(63,'Can delete cash flow',16,'delete_cashflow'),(64,'Can view cash flow',16,'view_cashflow'),(65,'Can add expense',17,'add_expense'),(66,'Can change expense',17,'change_expense'),(67,'Can delete expense',17,'delete_expense'),(68,'Can view expense',17,'view_expense'),(69,'Can add daily cash status',18,'add_dailycashstatus'),(70,'Can change daily cash status',18,'change_dailycashstatus'),(71,'Can delete daily cash status',18,'delete_dailycashstatus'),(72,'Can view daily cash status',18,'view_dailycashstatus'),(73,'Can add bank balance',19,'add_bankbalance'),(74,'Can change bank balance',19,'change_bankbalance'),(75,'Can delete bank balance',19,'delete_bankbalance'),(76,'Can view bank balance',19,'view_bankbalance'),(77,'Can add loan application',20,'add_loanapplication'),(78,'Can change loan application',20,'change_loanapplication'),(79,'Can delete loan application',20,'delete_loanapplication'),(80,'Can view loan application',20,'view_loanapplication'),(81,'Can add loan schedule',21,'add_loanschedule'),(82,'Can change loan schedule',21,'change_loanschedule'),(83,'Can delete loan schedule',21,'delete_loanschedule'),(84,'Can view loan schedule',21,'view_loanschedule'),(85,'Can add loan repayment',22,'add_loanrepayment'),(86,'Can change loan repayment',22,'change_loanrepayment'),(87,'Can delete loan repayment',22,'delete_loanrepayment'),(88,'Can view loan repayment',22,'view_loanrepayment'),(89,'Can add loan security',23,'add_loansecurity'),(90,'Can change loan security',23,'change_loansecurity'),(91,'Can delete loan security',23,'delete_loansecurity'),(92,'Can view loan security',23,'view_loansecurity'),(93,'Can add gold security',24,'add_goldsecurity'),(94,'Can change gold security',24,'change_goldsecurity'),(95,'Can delete gold security',24,'delete_goldsecurity'),(96,'Can view gold security',24,'view_goldsecurity'),(97,'Can add vehicle security',25,'add_vehiclesecurity'),(98,'Can change vehicle security',25,'change_vehiclesecurity'),(99,'Can delete vehicle security',25,'delete_vehiclesecurity'),(100,'Can view vehicle security',25,'view_vehiclesecurity'),(101,'Can add property security',26,'add_propertysecurity'),(102,'Can change property security',26,'change_propertysecurity'),(103,'Can delete property security',26,'delete_propertysecurity'),(104,'Can view property security',26,'view_propertysecurity'),(105,'Can add other security',27,'add_othersecurity'),(106,'Can change other security',27,'change_othersecurity'),(107,'Can delete other security',27,'delete_othersecurity'),(108,'Can view other security',27,'view_othersecurity'),(109,'Can add loan repayment record',28,'add_loanrepaymentrecord'),(110,'Can change loan repayment record',28,'change_loanrepaymentrecord'),(111,'Can delete loan repayment record',28,'delete_loanrepaymentrecord'),(112,'Can view loan repayment record',28,'view_loanrepaymentrecord'),(113,'Can add document',29,'add_document'),(114,'Can change document',29,'change_document'),(115,'Can delete document',29,'delete_document'),(116,'Can view document',29,'view_document'),(117,'Can add document file',30,'add_documentfile'),(118,'Can change document file',30,'change_documentfile'),(119,'Can delete document file',30,'delete_documentfile'),(120,'Can view document file',30,'view_documentfile'),(121,'Can add log entry',31,'add_logentry'),(122,'Can change log entry',31,'change_logentry'),(123,'Can delete log entry',31,'delete_logentry'),(124,'Can view log entry',31,'view_logentry');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bankaccounts_accountholder`
--

DROP TABLE IF EXISTS `bankaccounts_accountholder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bankaccounts_accountholder` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `name_of_guardian` varchar(100) DEFAULT NULL,
  `guardian_relationship_with_applicant` varchar(50) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `mobile_number` varchar(15) NOT NULL,
  `aadhar_number` varchar(12) NOT NULL,
  `name_of_nominee` varchar(100) DEFAULT NULL,
  `nominee_relationship_with_applicant` varchar(50) DEFAULT NULL,
  `address` longtext NOT NULL,
  `aadhar_document` varchar(100) DEFAULT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `scheme` varchar(20) NOT NULL,
  `account_number` varchar(20) NOT NULL,
  `balance` decimal(10,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `loan` tinyint(1) NOT NULL,
  `membership_fee_paid` tinyint(1) DEFAULT NULL,
  `passbook_fee_paid` tinyint(1) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `deactivated_at` datetime(6) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `pdf_file` varchar(100) DEFAULT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `date_of_account_opening` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_number` (`account_number`),
  KEY `bankaccounts_account_created_by_id_7b60d516_fk_userapp_c` (`created_by_id`),
  CONSTRAINT `bankaccounts_account_created_by_id_7b60d516_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bankaccounts_accountholder`
--

LOCK TABLES `bankaccounts_accountholder` WRITE;
/*!40000 ALTER TABLE `bankaccounts_accountholder` DISABLE KEYS */;
INSERT INTO `bankaccounts_accountholder` VALUES (3,'jani','janisha M','',NULL,'','','','','','smart city\r\nKottakkal','','','thanal','TD10003',75766.00,'2025-07-04 09:06:34.615982',1,1,0,'active',1,NULL,1,'','9061497906','2025-07-04 09:06:34.615982'),(5,'janisha M','janisha M','',NULL,'','','','','','smart city\r\nKottakkal','','','thanal','TD10004',91700.00,'2025-07-07 04:28:10.625422',0,0,0,'active',1,NULL,1,'','8061497906','2025-07-07 04:28:10.625422'),(6,'janisha M','janisha M','',NULL,'','','','','','smart city\r\nKottakkal','','','suraksha','SD10001',0.00,'2025-07-09 05:33:47.373154',0,0,0,'active',1,NULL,1,'','9061497906','2025-07-09 05:33:47.368042'),(7,'janisha M','janisha M','',NULL,'','','','','','smart city\r\nKottakkal','','','suraksha','SD10002',100.00,'2025-07-09 05:34:27.064662',0,0,0,'active',1,NULL,1,'','9061497906','2025-07-09 05:34:27.064662');
/*!40000 ALTER TABLE `bankaccounts_accountholder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bankaccounts_accountnumbertracker`
--

DROP TABLE IF EXISTS `bankaccounts_accountnumbertracker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bankaccounts_accountnumbertracker` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `prefix` varchar(5) NOT NULL,
  `last_number` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `prefix` (`prefix`),
  CONSTRAINT `bankaccounts_accountnumbertracker_chk_1` CHECK ((`last_number` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bankaccounts_accountnumbertracker`
--

LOCK TABLES `bankaccounts_accountnumbertracker` WRITE;
/*!40000 ALTER TABLE `bankaccounts_accountnumbertracker` DISABLE KEYS */;
INSERT INTO `bankaccounts_accountnumbertracker` VALUES (1,'TD',10004),(2,'SD',10002);
/*!40000 ALTER TABLE `bankaccounts_accountnumbertracker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bankaccounts_membershipfeepayment`
--

DROP TABLE IF EXISTS `bankaccounts_membershipfeepayment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bankaccounts_membershipfeepayment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount_paid` decimal(10,2) DEFAULT NULL,
  `date_paid` datetime(6) DEFAULT NULL,
  `paid_by_id` bigint DEFAULT NULL,
  `account_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bankaccounts_members_paid_by_id_8c18b13d_fk_userapp_c` (`paid_by_id`),
  KEY `bankaccounts_members_account_id_33f766db_fk_bankaccou` (`account_id`),
  CONSTRAINT `bankaccounts_members_account_id_33f766db_fk_bankaccou` FOREIGN KEY (`account_id`) REFERENCES `bankaccounts_accountholder` (`id`),
  CONSTRAINT `bankaccounts_members_paid_by_id_8c18b13d_fk_userapp_c` FOREIGN KEY (`paid_by_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bankaccounts_membershipfeepayment`
--

LOCK TABLES `bankaccounts_membershipfeepayment` WRITE;
/*!40000 ALTER TABLE `bankaccounts_membershipfeepayment` DISABLE KEYS */;
INSERT INTO `bankaccounts_membershipfeepayment` VALUES (10,100.00,'2025-07-31 18:30:00.000000',1,3);
/*!40000 ALTER TABLE `bankaccounts_membershipfeepayment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bankaccounts_passbookfeepayment`
--

DROP TABLE IF EXISTS `bankaccounts_passbookfeepayment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bankaccounts_passbookfeepayment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount_paid` decimal(10,2) DEFAULT NULL,
  `date_paid` datetime(6) DEFAULT NULL,
  `remarks` longtext,
  `paid_by_id` bigint DEFAULT NULL,
  `account_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bankaccounts_passboo_paid_by_id_44448983_fk_userapp_c` (`paid_by_id`),
  KEY `bankaccounts_passboo_account_id_da0296f6_fk_bankaccou` (`account_id`),
  CONSTRAINT `bankaccounts_passboo_account_id_da0296f6_fk_bankaccou` FOREIGN KEY (`account_id`) REFERENCES `bankaccounts_accountholder` (`id`),
  CONSTRAINT `bankaccounts_passboo_paid_by_id_44448983_fk_userapp_c` FOREIGN KEY (`paid_by_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bankaccounts_passbookfeepayment`
--

LOCK TABLES `bankaccounts_passbookfeepayment` WRITE;
/*!40000 ALTER TABLE `bankaccounts_passbookfeepayment` DISABLE KEYS */;
/*!40000 ALTER TABLE `bankaccounts_passbookfeepayment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_userapp_customuser_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_userapp_customuser_id` FOREIGN KEY (`user_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-07-04 08:25:50.230015','1','Current Balance: ₹0',2,'[{\"changed\": {\"fields\": [\"Current balance\"]}}]',19,1),(2,'2025-07-04 08:29:10.301372','1','Current Balance: ₹20.00',2,'[{\"changed\": {\"fields\": [\"Current balance\"]}}]',19,1),(3,'2025-07-04 08:31:51.480442','1','Current Balance: ₹0.00',2,'[{\"changed\": {\"fields\": [\"Current balance\"]}}]',19,1),(4,'2025-07-04 08:59:31.833428','10','Passbook ₹20 - TD10001',1,'[{\"added\": {}}]',10,1),(5,'2025-07-04 09:00:01.571958','8','Passbook ₹30.00 - TD10001',3,'',10,1),(6,'2025-07-04 09:03:31.530386','10','Passbook ₹20.00 - TD10001',3,'',10,1),(7,'2025-07-04 09:03:57.196886','1','janisha - TD10001',3,'',8,1),(8,'2025-07-04 09:04:12.220775','1','Current Balance: ₹0.00',2,'[{\"changed\": {\"fields\": [\"Current balance\"]}}]',19,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(31,'auditlog','logentry'),(3,'auth','group'),(2,'auth','permission'),(8,'bankaccounts','accountholder'),(11,'bankaccounts','accountnumbertracker'),(9,'bankaccounts','membershipfeepayment'),(10,'bankaccounts','passbookfeepayment'),(4,'contenttypes','contenttype'),(24,'loan','goldsecurity'),(20,'loan','loanapplication'),(22,'loan','loanrepayment'),(28,'loan','loanrepaymentrecord'),(21,'loan','loanschedule'),(23,'loan','loansecurity'),(27,'loan','othersecurity'),(26,'loan','propertysecurity'),(25,'loan','vehiclesecurity'),(29,'omnidocs','document'),(30,'omnidocs','documentfile'),(5,'sessions','session'),(19,'transactions','bankbalance'),(16,'transactions','cashflow'),(15,'transactions','cashholder'),(18,'transactions','dailycashstatus'),(12,'transactions','deposit'),(17,'transactions','expense'),(14,'transactions','transaction'),(13,'transactions','withdrawal'),(7,'userapp','activitylog'),(6,'userapp','customuser');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-06-02 04:00:05.198483'),(2,'contenttypes','0002_remove_content_type_name','2025-06-02 04:00:05.261035'),(3,'auth','0001_initial','2025-06-02 04:00:05.460289'),(4,'auth','0002_alter_permission_name_max_length','2025-06-02 04:00:05.507175'),(5,'auth','0003_alter_user_email_max_length','2025-06-02 04:00:05.507175'),(6,'auth','0004_alter_user_username_opts','2025-06-02 04:00:05.507175'),(7,'auth','0005_alter_user_last_login_null','2025-06-02 04:00:05.522803'),(8,'auth','0006_require_contenttypes_0002','2025-06-02 04:00:05.522803'),(9,'auth','0007_alter_validators_add_error_messages','2025-06-02 04:00:05.522803'),(10,'auth','0008_alter_user_username_max_length','2025-06-02 04:00:05.522803'),(11,'auth','0009_alter_user_last_name_max_length','2025-06-02 04:00:05.538457'),(12,'auth','0010_alter_group_name_max_length','2025-06-02 04:00:05.538457'),(13,'auth','0011_update_proxy_permissions','2025-06-02 04:00:05.554075'),(14,'auth','0012_alter_user_first_name_max_length','2025-06-02 04:00:05.554075'),(15,'userapp','0001_initial','2025-06-02 04:00:05.794231'),(16,'admin','0001_initial','2025-06-02 04:00:05.897358'),(17,'admin','0002_logentry_remove_auto_add','2025-06-02 04:00:05.905417'),(18,'admin','0003_logentry_add_action_flag_choices','2025-06-02 04:00:05.913403'),(19,'bankaccounts','0001_initial','2025-06-02 04:00:05.979088'),(20,'bankaccounts','0002_initial','2025-06-02 04:00:06.160487'),(21,'bankaccounts','0003_accountnumbertracker','2025-06-02 04:00:06.176084'),(22,'bankaccounts','0004_surakshaaccountholder_status_and_more','2025-06-02 04:00:06.282573'),(23,'bankaccounts','0005_remove_surakshaaccountholder_status_and_more','2025-06-02 04:00:06.408964'),(24,'bankaccounts','0006_surakshaaccountholder_deactivated_at_and_more','2025-06-02 04:00:06.464419'),(25,'loan','0001_initial','2025-06-02 04:00:06.526933'),(26,'loan','0002_initial','2025-06-02 04:00:06.857497'),(27,'loan','0003_goldsecurity_othersecurity_propertysecurity_and_more','2025-06-02 04:00:07.091996'),(28,'loan','0004_goldsecurity_created_at_goldsecurity_created_by_and_more','2025-06-02 04:00:08.275943'),(29,'loan','0005_loansecurity_loan_security_id','2025-06-02 04:00:08.322809'),(30,'loan','0006_alter_goldsecurity_loan_security_and_more','2025-06-02 04:00:08.707187'),(31,'loan','0007_alter_loanrepayment_receipt_number','2025-06-02 04:00:08.731538'),(32,'loan','0008_alter_loanrepayment_receipt_number','2025-06-02 04:00:08.762931'),(33,'loan','0009_loanrepaymentrecord','2025-06-02 04:00:08.872311'),(34,'loan','0010_loanrepaymentrecord_schedule_and_more','2025-06-02 04:00:09.216052'),(35,'omnidocs','0001_initial','2025-06-02 04:00:09.372317'),(36,'sessions','0001_initial','2025-06-02 04:00:09.403553'),(37,'transactions','0001_initial','2025-06-02 04:00:09.512922'),(38,'transactions','0002_initial','2025-06-02 04:00:10.077922'),(39,'transactions','0003_alter_transaction_transaction_type','2025-06-02 04:00:10.093494'),(40,'transactions','0004_alter_transaction_transaction_type','2025-06-02 04:00:10.109210'),(41,'bankaccounts','0007_rename_nominee_name_thanalaccountholder_name_of_nominee_and_more','2025-06-02 05:36:52.676525'),(42,'bankaccounts','0008_rename_relationship_with_applicant_accountholder_guardian_relationship_with_applicant_and_more','2025-06-02 05:58:40.080788'),(43,'bankaccounts','0009_remove_membershipfeepayment_account_number_and_more','2025-06-02 07:01:48.747225'),(44,'transactions','0005_remove_deposit_account_number_and_more','2025-06-02 09:03:16.550568'),(45,'bankaccounts','0010_alter_accountholder_aadhar_number','2025-06-02 11:21:17.849123'),(46,'loan','0011_remove_loanapplication_account_number_and_more','2025-06-03 04:26:51.417066'),(47,'loan','0012_remove_loansecurity_account_content_type_and_more','2025-06-03 04:28:35.495270'),(48,'omnidocs','0002_remove_document_suraksha_remove_document_thanl_and_more','2025-06-03 12:48:17.705026'),(49,'bankaccounts','0011_accountholder_pdf_file','2025-06-04 08:05:52.003962'),(50,'transactions','0006_bankbalance','2025-06-06 06:03:57.459062'),(51,'omnidocs','0003_alter_documentfile_file','2025-06-10 06:06:14.960741'),(52,'loan','0013_remove_loansecurity_custodian_goldsecurity_custodian_and_more','2025-06-10 07:43:33.855255'),(53,'omnidocs','0004_document_remarks','2025-06-10 09:20:18.499476'),(54,'bankaccounts','0012_remove_thanalaccountholder_created_by_and_more','2025-06-13 05:51:58.010858'),(55,'transactions','0007_deposit_is_loan_disbursement_and_more','2025-06-13 05:51:58.167012'),(56,'userapp','0002_activitylog','2025-06-13 07:03:45.904831'),(57,'auditlog','0001_initial','2025-06-13 10:14:15.186399'),(58,'auditlog','0002_auto_support_long_primary_keys','2025-06-13 10:14:15.347824'),(59,'auditlog','0003_logentry_remote_addr','2025-06-13 10:14:15.437789'),(60,'auditlog','0004_logentry_detailed_object_repr','2025-06-13 10:14:15.522951'),(61,'auditlog','0005_logentry_additional_data_verbose_name','2025-06-13 10:14:15.538734'),(62,'auditlog','0006_object_pk_index','2025-06-13 10:14:15.678421'),(63,'auditlog','0007_object_pk_type','2025-06-13 10:14:15.694050'),(64,'auditlog','0008_action_index','2025-06-13 10:14:15.725300'),(65,'auditlog','0009_alter_logentry_additional_data','2025-06-13 10:14:15.740925'),(66,'auditlog','0010_alter_logentry_timestamp','2025-06-13 10:14:15.772174'),(67,'auditlog','0011_logentry_serialized_data','2025-06-13 10:14:15.865923'),(68,'auditlog','0012_add_logentry_action_access','2025-06-13 10:14:15.881551'),(69,'auditlog','0013_alter_logentry_timestamp','2025-06-13 10:14:15.897173'),(70,'auditlog','0014_logentry_cid','2025-06-13 10:14:15.991041'),(71,'auditlog','0015_alter_logentry_changes','2025-06-13 10:14:16.194176'),(72,'auditlog','0016_logentry_remote_port','2025-06-13 10:14:16.303436'),(73,'auditlog','0017_add_actor_email','2025-06-13 10:14:16.365920'),(74,'loan','0014_alter_loanschedule_status','2025-06-17 05:20:09.014836'),(75,'bankaccounts','0013_alter_accountnumbertracker_last_number','2025-06-25 04:39:29.607457'),(76,'bankaccounts','0014_accountholder_contact_number','2025-06-25 04:49:57.619699'),(77,'bankaccounts','0015_accountholder_date_of_account_opening','2025-06-25 05:19:04.917581'),(78,'bankaccounts','0016_alter_accountholder_date_of_birth','2025-06-25 05:50:58.203645'),(79,'bankaccounts','0017_alter_membershipfeepayment_date_paid_and_more','2025-06-25 07:47:45.984211'),(80,'transactions','0008_alter_deposit_date_alter_withdrawal_date','2025-06-25 09:11:38.776898'),(81,'transactions','0009_alter_transaction_timestamp','2025-06-25 09:24:15.085056'),(82,'transactions','0010_alter_expense_date','2025-06-25 10:00:45.899607'),(83,'loan','0015_alter_loanapplication_created_at','2025-06-26 03:49:03.076546'),(84,'loan','0016_alter_loanrepayment_repayment_date','2025-06-26 04:04:38.489243'),(85,'loan','0017_alter_loanrepaymentrecord_timestamp','2025-06-26 04:06:52.243238'),(86,'bankaccounts','0018_alter_accountholder_date_of_account_opening','2025-06-27 04:05:31.622174'),(87,'bankaccounts','0019_alter_accountholder_date_of_account_opening','2025-06-27 04:32:31.472774'),(88,'userapp','0003_activitylog_action_type_activitylog_description','2025-07-03 05:03:43.037791'),(89,'transactions','0011_transaction_passbook_fee_payment','2025-07-04 03:44:11.227326');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('26o909rkgi9ovejml8zw3cinwc5e4aqy','.eJxVjEEOwiAQAP_C2ZCCC4hH776BLLtbqRqalPZk_LuS9KDXmcm8VMJtLWlrsqSJ1VkZdfhlGekhtQu-Y73Nmua6LlPWPdG7bfo6szwve_s3KNhK33rI2cs4AHOkQcCIsMNgvUBkCdkDR6Q4nlx23zIcSSB4suyMjdGo9wcG0Th1:1uYzer:UuC2TpZmp7ZrGDdT53RHcGtw_iu4FKRdX7dyZgnREwQ','2025-07-22 04:10:17.063709');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_goldsecurity`
--

DROP TABLE IF EXISTS `loan_goldsecurity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_goldsecurity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `item_type` varchar(50) DEFAULT NULL,
  `custom_item_name` varchar(100) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `total_weight` decimal(6,2) DEFAULT NULL,
  `loan_security_id` bigint NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `custodian` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loan_goldsecurity_created_by_id_d67dfc4c_fk_userapp_c` (`created_by_id`),
  KEY `loan_goldsecurity_loan_security_id_4a206778` (`loan_security_id`),
  CONSTRAINT `loan_goldsecurity_created_by_id_d67dfc4c_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `loan_goldsecurity_loan_security_id_4a206778_fk_loan_loan` FOREIGN KEY (`loan_security_id`) REFERENCES `loan_loansecurity` (`id`),
  CONSTRAINT `loan_goldsecurity_chk_1` CHECK ((`quantity` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_goldsecurity`
--

LOCK TABLES `loan_goldsecurity` WRITE;
/*!40000 ALTER TABLE `loan_goldsecurity` DISABLE KEYS */;
/*!40000 ALTER TABLE `loan_goldsecurity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_loanapplication`
--

DROP TABLE IF EXISTS `loan_loanapplication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_loanapplication` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `loan_id` varchar(10) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `scheme` varchar(10) NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `security_type` varchar(50) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `tenure` int unsigned DEFAULT NULL,
  `emi` decimal(10,2) DEFAULT NULL,
  `balance` decimal(10,2) DEFAULT NULL,
  `security_details` longtext,
  `account_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loan_id` (`loan_id`),
  KEY `loan_loanapplication_account_id_1df4958d_fk_bankaccou` (`account_id`),
  CONSTRAINT `loan_loanapplication_account_id_1df4958d_fk_bankaccou` FOREIGN KEY (`account_id`) REFERENCES `bankaccounts_accountholder` (`id`),
  CONSTRAINT `loan_loanapplication_chk_1` CHECK ((`tenure` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_loanapplication`
--

LOCK TABLES `loan_loanapplication` WRITE;
/*!40000 ALTER TABLE `loan_loanapplication` DISABLE KEYS */;
INSERT INTO `loan_loanapplication` VALUES (1,'LITD00001','jani','thanal',10000.00,'other','2025-07-06 18:30:00.000000','approved',10,1000.00,8000.00,NULL,3),(2,'LITD00002','jani','thanal',10000.00,'vehicle','2025-07-06 18:30:00.000000','pending',NULL,NULL,0.00,NULL,3);
/*!40000 ALTER TABLE `loan_loanapplication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_loanrepayment`
--

DROP TABLE IF EXISTS `loan_loanrepayment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_loanrepayment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `repayment_date` date DEFAULT NULL,
  `amount_paid` decimal(10,2) NOT NULL,
  `receipt_number` varchar(50) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `loan_id` bigint NOT NULL,
  `schedule_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loan_loanrepayment_receipt_number_4ff95165_uniq` (`receipt_number`),
  KEY `loan_loanrepayment_created_by_id_d59ad48a_fk_userapp_c` (`created_by_id`),
  KEY `loan_loanrepayment_loan_id_26143b75_fk_loan_loanapplication_id` (`loan_id`),
  KEY `loan_loanrepayment_schedule_id_c2106ada_fk_loan_loanschedule_id` (`schedule_id`),
  CONSTRAINT `loan_loanrepayment_created_by_id_d59ad48a_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `loan_loanrepayment_loan_id_26143b75_fk_loan_loanapplication_id` FOREIGN KEY (`loan_id`) REFERENCES `loan_loanapplication` (`id`),
  CONSTRAINT `loan_loanrepayment_schedule_id_c2106ada_fk_loan_loanschedule_id` FOREIGN KEY (`schedule_id`) REFERENCES `loan_loanschedule` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_loanrepayment`
--

LOCK TABLES `loan_loanrepayment` WRITE;
/*!40000 ALTER TABLE `loan_loanrepayment` DISABLE KEYS */;
INSERT INTO `loan_loanrepayment` VALUES (1,'2025-07-07',1000.00,'LR-752C08C247',1,1,1),(2,'2025-07-07',1000.00,'LR-C5F3D970D1',1,1,2);
/*!40000 ALTER TABLE `loan_loanrepayment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_loanrepaymentrecord`
--

DROP TABLE IF EXISTS `loan_loanrepaymentrecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_loanrepaymentrecord` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `total_amount_paid` decimal(10,2) DEFAULT NULL,
  `receipt_number` varchar(100) DEFAULT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `loan_id` bigint DEFAULT NULL,
  `schedule_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `receipt_number` (`receipt_number`),
  KEY `loan_loanrepaymentre_created_by_id_75d425ac_fk_userapp_c` (`created_by_id`),
  KEY `loan_loanrepaymentre_schedule_id_cb4affcf_fk_loan_loan` (`schedule_id`),
  KEY `loan_loanrepaymentre_loan_id_6882d198_fk_loan_loan` (`loan_id`),
  CONSTRAINT `loan_loanrepaymentre_created_by_id_75d425ac_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `loan_loanrepaymentre_loan_id_6882d198_fk_loan_loan` FOREIGN KEY (`loan_id`) REFERENCES `loan_loanapplication` (`id`),
  CONSTRAINT `loan_loanrepaymentre_schedule_id_cb4affcf_fk_loan_loan` FOREIGN KEY (`schedule_id`) REFERENCES `loan_loanschedule` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_loanrepaymentrecord`
--

LOCK TABLES `loan_loanrepaymentrecord` WRITE;
/*!40000 ALTER TABLE `loan_loanrepaymentrecord` DISABLE KEYS */;
INSERT INTO `loan_loanrepaymentrecord` VALUES (1,2000.00,'LR-5EF6B399CF','2025-07-06 18:30:00.000000',1,1,NULL);
/*!40000 ALTER TABLE `loan_loanrepaymentrecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_loanschedule`
--

DROP TABLE IF EXISTS `loan_loanschedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_loanschedule` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `due_date` date NOT NULL,
  `amount_due` decimal(10,2) NOT NULL,
  `status` varchar(60) NOT NULL,
  `loan_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `loan_loanschedule_loan_id_d2052766_fk_loan_loanapplication_id` (`loan_id`),
  CONSTRAINT `loan_loanschedule_loan_id_d2052766_fk_loan_loanapplication_id` FOREIGN KEY (`loan_id`) REFERENCES `loan_loanapplication` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_loanschedule`
--

LOCK TABLES `loan_loanschedule` WRITE;
/*!40000 ALTER TABLE `loan_loanschedule` DISABLE KEYS */;
INSERT INTO `loan_loanschedule` VALUES (1,'2025-08-07',1000.00,'paid',1),(2,'2025-09-07',1000.00,'paid',1),(3,'2025-10-07',1000.00,'pending',1),(4,'2025-11-07',1000.00,'pending',1),(5,'2025-12-07',1000.00,'pending',1),(6,'2026-01-07',1000.00,'pending',1),(7,'2026-02-07',1000.00,'pending',1),(8,'2026-03-07',1000.00,'pending',1),(9,'2026-04-07',1000.00,'pending',1),(10,'2026-05-07',1000.00,'pending',1);
/*!40000 ALTER TABLE `loan_loanschedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_loansecurity`
--

DROP TABLE IF EXISTS `loan_loansecurity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_loansecurity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `security_type` varchar(50) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `admin_id` bigint DEFAULT NULL,
  `loan_id` bigint NOT NULL,
  `loan_security_id` varchar(20) DEFAULT NULL,
  `account_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loan_security_id` (`loan_security_id`),
  KEY `loan_loansecurity_admin_id_c3310032_fk_userapp_customuser_id` (`admin_id`),
  KEY `loan_loansecurity_loan_id_0ef2bf5d_fk_loan_loanapplication_id` (`loan_id`),
  KEY `loan_loansecurity_account_id_d66509fc_fk_bankaccou` (`account_id`),
  CONSTRAINT `loan_loansecurity_account_id_d66509fc_fk_bankaccou` FOREIGN KEY (`account_id`) REFERENCES `bankaccounts_accountholder` (`id`),
  CONSTRAINT `loan_loansecurity_admin_id_c3310032_fk_userapp_customuser_id` FOREIGN KEY (`admin_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `loan_loansecurity_loan_id_0ef2bf5d_fk_loan_loanapplication_id` FOREIGN KEY (`loan_id`) REFERENCES `loan_loanapplication` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_loansecurity`
--

LOCK TABLES `loan_loansecurity` WRITE;
/*!40000 ALTER TABLE `loan_loansecurity` DISABLE KEYS */;
INSERT INTO `loan_loansecurity` VALUES (1,'other','2025-07-07 04:16:43.311860',1,1,'SEC-B6281',3),(2,'vehicle','2025-07-07 04:25:31.096874',1,2,'SEC-0CC72',3);
/*!40000 ALTER TABLE `loan_loansecurity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_othersecurity`
--

DROP TABLE IF EXISTS `loan_othersecurity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_othersecurity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` longtext,
  `loan_security_id` bigint DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `custodian` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loan_othersecurity_created_by_id_5ea0337a_fk_userapp_c` (`created_by_id`),
  KEY `loan_othersecurity_loan_security_id_6bc76ff1` (`loan_security_id`),
  CONSTRAINT `loan_othersecurity_created_by_id_5ea0337a_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `loan_othersecurity_loan_security_id_6bc76ff1_fk_loan_loan` FOREIGN KEY (`loan_security_id`) REFERENCES `loan_loansecurity` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_othersecurity`
--

LOCK TABLES `loan_othersecurity` WRITE;
/*!40000 ALTER TABLE `loan_othersecurity` DISABLE KEYS */;
INSERT INTO `loan_othersecurity` VALUES (1,'SILVER',1,'2025-07-07 04:16:50.926363',1,'Admin Office');
/*!40000 ALTER TABLE `loan_othersecurity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_propertysecurity`
--

DROP TABLE IF EXISTS `loan_propertysecurity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_propertysecurity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `document_name` varchar(100) DEFAULT NULL,
  `document_number` varchar(100) DEFAULT NULL,
  `land_details` longtext,
  `loan_security_id` bigint DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `custodian` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loan_propertysecurit_created_by_id_b48413a3_fk_userapp_c` (`created_by_id`),
  KEY `loan_propertysecurity_loan_security_id_4006a345` (`loan_security_id`),
  CONSTRAINT `loan_propertysecurit_created_by_id_b48413a3_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `loan_propertysecurit_loan_security_id_4006a345_fk_loan_loan` FOREIGN KEY (`loan_security_id`) REFERENCES `loan_loansecurity` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_propertysecurity`
--

LOCK TABLES `loan_propertysecurity` WRITE;
/*!40000 ALTER TABLE `loan_propertysecurity` DISABLE KEYS */;
/*!40000 ALTER TABLE `loan_propertysecurity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_vehiclesecurity`
--

DROP TABLE IF EXISTS `loan_vehiclesecurity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_vehiclesecurity` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rc_number` varchar(100) DEFAULT NULL,
  `registration_number` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `manufacture_year` int unsigned DEFAULT NULL,
  `loan_security_id` bigint DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `custodian` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loan_vehiclesecurity_created_by_id_f08c1871_fk_userapp_c` (`created_by_id`),
  KEY `loan_vehiclesecurity_loan_security_id_16169c4d` (`loan_security_id`),
  CONSTRAINT `loan_vehiclesecurity_created_by_id_f08c1871_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `loan_vehiclesecurity_loan_security_id_16169c4d_fk_loan_loan` FOREIGN KEY (`loan_security_id`) REFERENCES `loan_loansecurity` (`id`),
  CONSTRAINT `loan_vehiclesecurity_chk_1` CHECK ((`manufacture_year` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_vehiclesecurity`
--

LOCK TABLES `loan_vehiclesecurity` WRITE;
/*!40000 ALTER TABLE `loan_vehiclesecurity` DISABLE KEYS */;
INSERT INTO `loan_vehiclesecurity` VALUES (1,'kji9','juu89','hyk89',67,2,'2025-07-07 04:25:42.427020',1,'ds');
/*!40000 ALTER TABLE `loan_vehiclesecurity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `omnidocs_document`
--

DROP TABLE IF EXISTS `omnidocs_document`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `omnidocs_document` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date_added` date NOT NULL,
  `document_type` varchar(20) NOT NULL,
  `reference_number` varchar(50) NOT NULL,
  `account_number` varchar(30) DEFAULT NULL,
  `account_id` bigint DEFAULT NULL,
  `remarks` longtext,
  PRIMARY KEY (`id`),
  KEY `omnidocs_document_account_id_3073e568_fk_bankaccou` (`account_id`),
  CONSTRAINT `omnidocs_document_account_id_3073e568_fk_bankaccou` FOREIGN KEY (`account_id`) REFERENCES `bankaccounts_accountholder` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `omnidocs_document`
--

LOCK TABLES `omnidocs_document` WRITE;
/*!40000 ALTER TABLE `omnidocs_document` DISABLE KEYS */;
/*!40000 ALTER TABLE `omnidocs_document` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `omnidocs_documentfile`
--

DROP TABLE IF EXISTS `omnidocs_documentfile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `omnidocs_documentfile` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `file` varchar(100) NOT NULL,
  `document_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `omnidocs_documentfil_document_id_ad57ff89_fk_omnidocs_` (`document_id`),
  CONSTRAINT `omnidocs_documentfil_document_id_ad57ff89_fk_omnidocs_` FOREIGN KEY (`document_id`) REFERENCES `omnidocs_document` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `omnidocs_documentfile`
--

LOCK TABLES `omnidocs_documentfile` WRITE;
/*!40000 ALTER TABLE `omnidocs_documentfile` DISABLE KEYS */;
/*!40000 ALTER TABLE `omnidocs_documentfile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_bankbalance`
--

DROP TABLE IF EXISTS `transactions_bankbalance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_bankbalance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `current_balance` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_bankbalance`
--

LOCK TABLES `transactions_bankbalance` WRITE;
/*!40000 ALTER TABLE `transactions_bankbalance` DISABLE KEYS */;
INSERT INTO `transactions_bankbalance` VALUES (1,159666.00);
/*!40000 ALTER TABLE `transactions_bankbalance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_cashflow`
--

DROP TABLE IF EXISTS `transactions_cashflow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_cashflow` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `transaction_type` varchar(3) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `description` longtext,
  `opening_balance` decimal(12,2) NOT NULL,
  `closing_balance` decimal(12,2) NOT NULL,
  `performed_by_id` bigint DEFAULT NULL,
  `cash_holder_id` bigint NOT NULL,
  `transaction_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transaction_id` (`transaction_id`),
  KEY `transactions_cashflo_performed_by_id_b8109e93_fk_userapp_c` (`performed_by_id`),
  KEY `transactions_cashflo_cash_holder_id_6925b5ea_fk_transacti` (`cash_holder_id`),
  CONSTRAINT `transactions_cashflo_cash_holder_id_6925b5ea_fk_transacti` FOREIGN KEY (`cash_holder_id`) REFERENCES `transactions_cashholder` (`id`),
  CONSTRAINT `transactions_cashflo_performed_by_id_b8109e93_fk_userapp_c` FOREIGN KEY (`performed_by_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `transactions_cashflo_transaction_id_4e70ae71_fk_transacti` FOREIGN KEY (`transaction_id`) REFERENCES `transactions_transaction` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_cashflow`
--

LOCK TABLES `transactions_cashflow` WRITE;
/*!40000 ALTER TABLE `transactions_cashflow` DISABLE KEYS */;
/*!40000 ALTER TABLE `transactions_cashflow` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_cashholder`
--

DROP TABLE IF EXISTS `transactions_cashholder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_cashholder` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_cashholder`
--

LOCK TABLES `transactions_cashholder` WRITE;
/*!40000 ALTER TABLE `transactions_cashholder` DISABLE KEYS */;
/*!40000 ALTER TABLE `transactions_cashholder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_dailycashstatus`
--

DROP TABLE IF EXISTS `transactions_dailycashstatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_dailycashstatus` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `opening_balance` decimal(12,2) NOT NULL,
  `closing_balance` decimal(12,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_dailycashstatus`
--

LOCK TABLES `transactions_dailycashstatus` WRITE;
/*!40000 ALTER TABLE `transactions_dailycashstatus` DISABLE KEYS */;
/*!40000 ALTER TABLE `transactions_dailycashstatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_deposit`
--

DROP TABLE IF EXISTS `transactions_deposit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_deposit` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `deposit_recipt_number` varchar(50) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `account_id` bigint DEFAULT NULL,
  `is_loan_disbursement` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transactions_deposit_created_by_id_04c2073e_fk_userapp_c` (`created_by_id`),
  KEY `transactions_deposit_account_id_2c73e4cc_fk_bankaccou` (`account_id`),
  CONSTRAINT `transactions_deposit_account_id_2c73e4cc_fk_bankaccou` FOREIGN KEY (`account_id`) REFERENCES `bankaccounts_accountholder` (`id`),
  CONSTRAINT `transactions_deposit_created_by_id_04c2073e_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_deposit`
--

LOCK TABLES `transactions_deposit` WRITE;
/*!40000 ALTER TABLE `transactions_deposit` DISABLE KEYS */;
INSERT INTO `transactions_deposit` VALUES (12,10000.00,'2025-07-06 18:30:00.000000','LN0001F86DCE',1,3,1),(13,100.00,'2025-07-08 18:30:00.000000','TRAN-FAAB57EB',1,5,0),(14,500.00,'2025-07-08 18:30:00.000000','TRAN-9AB0C9A0',1,3,0),(15,100.00,'2025-07-08 18:30:00.000000','TRAN-17CD110D',1,3,0),(16,500.00,'2025-07-08 18:30:00.000000','TRAN-5A9F16B4',1,5,0),(17,100.00,'2025-07-08 18:30:00.000000','TRAN-7903D29C',1,3,0),(18,10.00,'2025-07-08 18:30:00.000000','TRAN-E3664E27',1,3,0),(19,100.00,'2025-07-08 18:30:00.000000','TRAN-A5586242',1,3,0),(20,500.00,'2025-07-08 18:30:00.000000','TRAN-C88AEAC1',1,3,0),(21,500.00,'2025-07-02 18:30:00.000000','TRAN-EA5AFCBD',1,3,0),(22,10000.00,'2025-07-01 18:30:00.000000','TRAN-AB3D1A82',1,3,0),(23,1000.00,'2025-06-30 18:30:00.000000','TRAN-7CBBBE2E',1,3,0),(24,10000.00,'2025-07-01 18:30:00.000000','TRAN-1332C7F2',1,3,0),(25,500.00,'2025-07-08 18:30:00.000000','TRAN-9DABEC1C',1,3,0),(26,500.00,'2025-07-08 18:30:00.000000','TRAN-F1152069',1,3,0),(27,500.00,'2025-07-02 18:30:00.000000','TRAN-9BDE78F7',1,3,0),(28,500.00,'2025-07-02 18:30:00.000000','TRAN-F7B7D1BC',1,3,0),(29,10.00,'2025-07-02 18:30:00.000000','TRAN-45D7F421',1,3,0),(30,500.00,'2025-07-01 18:30:00.000000','TRAN-31CFF1F4',1,3,0),(31,500.00,'2025-07-03 18:30:00.000000','TRAN-9F2575DB',1,3,0),(32,100.00,'2025-07-02 18:30:00.000000','TRAN-364813AD',1,7,0),(33,100.00,'2025-06-30 18:30:00.000000','TRAN-052F3901',1,3,0),(34,500.00,'2025-06-30 18:30:00.000000','TRAN-D4B92233',1,3,0),(35,100.00,'2025-06-30 18:30:00.000000','TRAN-B2B890B4',1,3,0),(36,500.00,'2025-06-30 18:30:00.000000','TRAN-159C641D',1,3,0),(37,100.00,'2025-06-30 18:30:00.000000','TRAN-B667FDF3',1,3,0),(38,10.00,'2025-07-01 18:30:00.000000','TRAN-1E1E9101',1,3,0),(39,1000.00,'2025-07-01 18:30:00.000000','TRAN-42E1435D',1,3,0),(40,1000.00,'2025-07-01 18:30:00.000000','TRAN-46600C32',1,3,0),(41,2.00,'2025-07-03 18:30:00.000000','TRAN-71B40101',1,3,0),(42,2.00,'2025-06-30 18:30:00.000000','TRAN-35C4FA05',1,3,0),(43,10000.00,'2025-07-03 18:30:00.000000','TRAN-49198662',1,3,0),(44,500.00,'2025-06-30 18:30:00.000000','TRAN-C7E2120B',1,3,0),(45,500.00,'2025-06-30 18:30:00.000000','TRAN-F9120628',1,3,0),(46,500.00,'2025-07-01 18:30:00.000000','TRAN-6AD20A28',1,3,0),(47,1000.00,'2025-07-01 18:30:00.000000','TRAN-DD1A5E79',1,3,0),(48,1000.00,'2025-06-30 18:30:00.000000','TRAN-A7D29EF2',1,3,0),(49,1000.00,'2025-07-03 18:30:00.000000','TRAN-8C8E7215',1,5,0),(50,10000.00,'2025-06-30 18:30:00.000000','TRAN-0509E465',1,5,0),(51,1000.00,'2025-07-01 18:30:00.000000','TRAN-23353367',1,3,0),(52,1000.00,'2025-06-30 18:30:00.000000','TRAN-02500BC1',1,3,0),(53,500.00,'2025-07-01 18:30:00.000000','TRAN-01C8000E',1,3,0),(54,100.00,'2025-07-03 18:30:00.000000','TRAN-799457DA',1,3,0),(55,100.00,'2025-07-08 18:30:00.000000','TRAN-9E7DF590',1,5,0),(56,10000.00,'2025-06-30 18:30:00.000000','TRAN-8C0FF488',1,3,0),(57,500.00,'2025-06-29 18:30:00.000000','TRAN-55D00050',1,3,0),(58,11111.00,'2025-07-08 18:30:00.000000','TRAN-B1DBE4F4',1,3,0),(59,123.00,'2025-07-08 18:30:00.000000','TRAN-38F34E4B',1,3,0),(60,900.00,'2024-12-31 18:30:00.000000','TRAN-8763016B',1,3,0),(61,90000.00,'2025-07-08 18:30:00.000000','TRAN-8383446F',1,5,0),(62,100.00,'2025-07-08 18:30:00.000000','TRAN-64387CA6',1,5,0);
/*!40000 ALTER TABLE `transactions_deposit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_expense`
--

DROP TABLE IF EXISTS `transactions_expense`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_expense` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `expense_category` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` longtext NOT NULL,
  `account_number` varchar(50) DEFAULT NULL,
  `account_holder` varchar(100) DEFAULT NULL,
  `reference` varchar(50) NOT NULL,
  `type` varchar(20) NOT NULL,
  `created_by_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reference` (`reference`),
  KEY `transactions_expense_created_by_id_2a100616_fk_userapp_c` (`created_by_id`),
  CONSTRAINT `transactions_expense_created_by_id_2a100616_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_expense`
--

LOCK TABLES `transactions_expense` WRITE;
/*!40000 ALTER TABLE `transactions_expense` DISABLE KEYS */;
/*!40000 ALTER TABLE `transactions_expense` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_transaction`
--

DROP TABLE IF EXISTS `transactions_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_transaction` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_number` varchar(20) NOT NULL,
  `transaction_type` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `transaction_number` varchar(100) DEFAULT NULL,
  `description` longtext,
  `loan_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `is_loan_disbursement` tinyint(1) DEFAULT NULL,
  `passbook_fee_payment_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transaction_number` (`transaction_number`),
  KEY `transactions_transac_loan_id_43524a34_fk_loan_loan` (`loan_id`),
  KEY `transactions_transac_user_id_b9ecc248_fk_userapp_c` (`user_id`),
  KEY `transactions_transac_passbook_fee_payment_17b33b9a_fk_bankaccou` (`passbook_fee_payment_id`),
  CONSTRAINT `transactions_transac_loan_id_43524a34_fk_loan_loan` FOREIGN KEY (`loan_id`) REFERENCES `loan_loanapplication` (`id`),
  CONSTRAINT `transactions_transac_passbook_fee_payment_17b33b9a_fk_bankaccou` FOREIGN KEY (`passbook_fee_payment_id`) REFERENCES `bankaccounts_passbookfeepayment` (`id`),
  CONSTRAINT `transactions_transac_user_id_b9ecc248_fk_userapp_c` FOREIGN KEY (`user_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_transaction`
--

LOCK TABLES `transactions_transaction` WRITE;
/*!40000 ALTER TABLE `transactions_transaction` DISABLE KEYS */;
INSERT INTO `transactions_transaction` VALUES (40,'TD10003','deposit',10000.00,'2025-07-06 18:30:00.000000','LN0001F86DCE','Income',NULL,1,1,NULL),(41,'TD10003','loan_repayment',2000.00,'2025-07-06 18:30:00.000000','LR-5EF6B399CF','Income',1,1,0,NULL),(42,'TD10003','membership_fee',100.00,'2025-07-31 18:30:00.000000','MEM44CF5DB3A8','Income',NULL,1,0,NULL),(43,'TD10004','deposit',100.00,'2025-07-08 18:30:00.000000','TRAN-FAAB57EB','Income',NULL,1,0,NULL),(44,'TD10003','deposit',500.00,'2025-07-08 18:30:00.000000','TRAN-9AB0C9A0','Income',NULL,1,0,NULL),(45,'TD10003','deposit',100.00,'2025-07-08 18:30:00.000000','TRAN-17CD110D','Income',NULL,1,0,NULL),(46,'TD10004','deposit',500.00,'2025-07-08 18:30:00.000000','TRAN-5A9F16B4','Income',NULL,1,0,NULL),(47,'TD10003','deposit',100.00,'2025-07-08 18:30:00.000000','TRAN-7903D29C','Income',NULL,1,0,NULL),(48,'TD10003','deposit',10.00,'2025-07-08 18:30:00.000000','TRAN-E3664E27','Income',NULL,1,0,NULL),(49,'TD10003','deposit',100.00,'2025-07-08 18:30:00.000000','TRAN-A5586242','Income',NULL,1,0,NULL),(50,'TD10003','deposit',500.00,'2025-07-08 18:30:00.000000','TRAN-C88AEAC1','Income',NULL,1,0,NULL),(51,'TD10003','deposit',500.00,'2025-07-02 18:30:00.000000','TRAN-EA5AFCBD','Income',NULL,1,0,NULL),(52,'TD10003','deposit',10000.00,'2025-07-01 18:30:00.000000','TRAN-AB3D1A82','Income',NULL,1,0,NULL),(53,'TD10003','deposit',1000.00,'2025-06-30 18:30:00.000000','TRAN-7CBBBE2E','Income',NULL,1,0,NULL),(54,'TD10003','deposit',10000.00,'2025-07-01 18:30:00.000000','TRAN-1332C7F2','Income',NULL,1,0,NULL),(55,'TD10003','deposit',500.00,'2025-07-08 18:30:00.000000','TRAN-9DABEC1C','Income',NULL,1,0,NULL),(56,'TD10003','deposit',500.00,'2025-07-08 18:30:00.000000','TRAN-F1152069','Income',NULL,1,0,NULL),(57,'TD10003','deposit',500.00,'2025-07-02 18:30:00.000000','TRAN-9BDE78F7','Income',NULL,1,0,NULL),(58,'TD10003','withdrawal',100.00,'2025-07-08 18:30:00.000000','TRAN-24A054A1','Expense',NULL,1,0,NULL),(59,'TD10004','withdrawal',100.00,'2025-07-02 18:30:00.000000','TRAN-5F323CF6','Expense',NULL,1,0,NULL),(60,'TD10003','deposit',500.00,'2025-07-02 18:30:00.000000','TRAN-F7B7D1BC','Income',NULL,1,0,NULL),(61,'TD10003','deposit',10.00,'2025-07-02 18:30:00.000000','TRAN-45D7F421','Income',NULL,1,0,NULL),(62,'TD10003','deposit',500.00,'2025-07-01 18:30:00.000000','TRAN-31CFF1F4','Income',NULL,1,0,NULL),(63,'TD10003','deposit',500.00,'2025-07-03 18:30:00.000000','TRAN-9F2575DB','Income',NULL,1,0,NULL),(64,'SD10002','deposit',100.00,'2025-07-02 18:30:00.000000','TRAN-364813AD','Income',NULL,1,0,NULL),(65,'TD10003','deposit',100.00,'2025-06-30 18:30:00.000000','TRAN-052F3901','Income',NULL,1,0,NULL),(66,'TD10003','deposit',500.00,'2025-06-30 18:30:00.000000','TRAN-D4B92233','Income',NULL,1,0,NULL),(67,'TD10003','deposit',100.00,'2025-06-30 18:30:00.000000','TRAN-B2B890B4','Income',NULL,1,0,NULL),(68,'TD10003','deposit',500.00,'2025-06-30 18:30:00.000000','TRAN-159C641D','Income',NULL,1,0,NULL),(69,'TD10003','deposit',100.00,'2025-06-30 18:30:00.000000','TRAN-B667FDF3','Income',NULL,1,0,NULL),(70,'TD10003','deposit',10.00,'2025-07-01 18:30:00.000000','TRAN-1E1E9101','Income',NULL,1,0,NULL),(71,'TD10003','deposit',1000.00,'2025-07-01 18:30:00.000000','TRAN-42E1435D','Income',NULL,1,0,NULL),(72,'TD10003','deposit',1000.00,'2025-07-01 18:30:00.000000','TRAN-46600C32','Income',NULL,1,0,NULL),(73,'TD10003','deposit',2.00,'2025-07-03 18:30:00.000000','TRAN-71B40101','Income',NULL,1,0,NULL),(74,'TD10003','deposit',2.00,'2025-06-30 18:30:00.000000','TRAN-35C4FA05','Income',NULL,1,0,NULL),(75,'TD10003','deposit',10000.00,'2025-07-03 18:30:00.000000','TRAN-49198662','Income',NULL,1,0,NULL),(76,'TD10003','deposit',500.00,'2025-06-30 18:30:00.000000','TRAN-C7E2120B','Income',NULL,1,0,NULL),(77,'TD10003','deposit',500.00,'2025-06-30 18:30:00.000000','TRAN-F9120628','Income',NULL,1,0,NULL),(78,'TD10003','deposit',500.00,'2025-07-01 18:30:00.000000','TRAN-6AD20A28','Income',NULL,1,0,NULL),(79,'TD10003','deposit',1000.00,'2025-07-01 18:30:00.000000','TRAN-DD1A5E79','Income',NULL,1,0,NULL),(80,'TD10003','deposit',1000.00,'2025-06-30 18:30:00.000000','TRAN-A7D29EF2','Income',NULL,1,0,NULL),(81,'TD10004','deposit',1000.00,'2025-07-03 18:30:00.000000','TRAN-8C8E7215','Income',NULL,1,0,NULL),(82,'TD10004','deposit',10000.00,'2025-06-30 18:30:00.000000','TRAN-0509E465','Income',NULL,1,0,NULL),(83,'TD10003','deposit',1000.00,'2025-07-01 18:30:00.000000','TRAN-23353367','Income',NULL,1,0,NULL),(84,'TD10003','deposit',1000.00,'2025-06-30 18:30:00.000000','TRAN-02500BC1','Income',NULL,1,0,NULL),(85,'TD10003','withdrawal',1000.00,'2025-06-30 18:30:00.000000','TRAN-C72D9AC3','Expense',NULL,1,0,NULL),(86,'TD10003','withdrawal',2.00,'2025-06-30 18:30:00.000000','TRAN-1AC497C0','Expense',NULL,1,0,NULL),(87,'TD10003','withdrawal',1000.00,'2025-07-01 18:30:00.000000','TRAN-250B6764','Expense',NULL,1,0,NULL),(88,'TD10003','deposit',500.00,'2025-07-01 18:30:00.000000','TRAN-01C8000E','Income',NULL,1,0,NULL),(89,'TD10003','deposit',100.00,'2025-07-03 18:30:00.000000','TRAN-799457DA','Income',NULL,1,0,NULL),(90,'TD10004','deposit',100.00,'2025-07-08 18:30:00.000000','TRAN-9E7DF590','Income',NULL,1,0,NULL),(91,'TD10003','deposit',10000.00,'2025-06-30 18:30:00.000000','TRAN-8C0FF488','Income',NULL,1,0,NULL),(92,'TD10003','deposit',500.00,'2025-06-29 18:30:00.000000','TRAN-55D00050','Income',NULL,1,0,NULL),(93,'TD10003','deposit',11111.00,'2025-07-08 18:30:00.000000','TRAN-B1DBE4F4','Income',NULL,1,0,NULL),(94,'TD10003','deposit',123.00,'2025-07-08 18:30:00.000000','TRAN-38F34E4B','Income',NULL,1,0,NULL),(95,'TD10003','deposit',900.00,'2024-12-31 18:30:00.000000','TRAN-8763016B','Income',NULL,1,0,NULL),(96,'TD10004','deposit',90000.00,'2025-07-08 18:30:00.000000','TRAN-8383446F','Income',NULL,1,0,NULL),(97,'TD10004','deposit',100.00,'2025-07-08 18:30:00.000000','TRAN-64387CA6','Income',NULL,1,0,NULL),(98,'TD10004','withdrawal',10000.00,'2025-07-08 18:30:00.000000','TRAN-983C114B','Expense',NULL,1,0,NULL);
/*!40000 ALTER TABLE `transactions_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions_withdrawal`
--

DROP TABLE IF EXISTS `transactions_withdrawal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions_withdrawal` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `withdrawal_recipt_number` varchar(20) DEFAULT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `account_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transactions_withdra_created_by_id_30546d1b_fk_userapp_c` (`created_by_id`),
  KEY `transactions_withdra_account_id_4579b4f8_fk_bankaccou` (`account_id`),
  CONSTRAINT `transactions_withdra_account_id_4579b4f8_fk_bankaccou` FOREIGN KEY (`account_id`) REFERENCES `bankaccounts_accountholder` (`id`),
  CONSTRAINT `transactions_withdra_created_by_id_30546d1b_fk_userapp_c` FOREIGN KEY (`created_by_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions_withdrawal`
--

LOCK TABLES `transactions_withdrawal` WRITE;
/*!40000 ALTER TABLE `transactions_withdrawal` DISABLE KEYS */;
INSERT INTO `transactions_withdrawal` VALUES (4,100.00,'2025-07-08 18:30:00.000000','TRAN-24A054A1',1,3),(5,100.00,'2025-07-02 18:30:00.000000','TRAN-5F323CF6',1,5),(6,1000.00,'2025-06-30 18:30:00.000000','TRAN-C72D9AC3',1,3),(7,2.00,'2025-06-30 18:30:00.000000','TRAN-1AC497C0',1,3),(8,1000.00,'2025-07-01 18:30:00.000000','TRAN-250B6764',1,3),(9,10000.00,'2025-07-08 18:30:00.000000','TRAN-983C114B',1,5);
/*!40000 ALTER TABLE `transactions_withdrawal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userapp_activitylog`
--

DROP TABLE IF EXISTS `userapp_activitylog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userapp_activitylog` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` longtext NOT NULL,
  `model_name` varchar(100) DEFAULT NULL,
  `object_id` varchar(100) DEFAULT NULL,
  `ip_address` char(39) DEFAULT NULL,
  `timestamp` datetime(6) NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `description` longtext,
  PRIMARY KEY (`id`),
  KEY `userapp_activitylog_user_id_5041bdc8_fk_userapp_customuser_id` (`user_id`),
  CONSTRAINT `userapp_activitylog_user_id_5041bdc8_fk_userapp_customuser_id` FOREIGN KEY (`user_id`) REFERENCES `userapp_customuser` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=856 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userapp_activitylog`
--

LOCK TABLES `userapp_activitylog` WRITE;
/*!40000 ALTER TABLE `userapp_activitylog` DISABLE KEYS */;
INSERT INTO `userapp_activitylog` VALUES (1,'User logged in',NULL,NULL,'127.0.0.1','2025-07-04 08:15:17.111498',1,'OTHER',NULL),(2,'Visited /change-password/',NULL,NULL,'127.0.0.1','2025-07-04 08:15:17.144222',1,'OTHER',NULL),(3,'Visited /change-password/',NULL,NULL,'127.0.0.1','2025-07-04 08:15:38.179905',1,'OTHER',NULL),(4,'User logged in',NULL,NULL,'127.0.0.1','2025-07-04 08:15:51.275979',1,'OTHER',NULL),(5,'Visited /dashboard/',NULL,NULL,'127.0.0.1','2025-07-04 08:15:51.299067',1,'OTHER',NULL),(6,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:17:28.213541',1,'OTHER',NULL),(7,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:17:30.439588',1,'OTHER',NULL),(8,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:17:38.589410',1,'OTHER',NULL),(9,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:17:41.164171',1,'OTHER',NULL),(10,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:18:14.016809',1,'OTHER',NULL),(11,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:18:19.049990',1,'OTHER',NULL),(12,'Visited /bankaccounts/membership_fee/1',NULL,NULL,'127.0.0.1','2025-07-04 08:18:24.380630',1,'OTHER',NULL),(13,'Visited /bankaccounts/membership_fee/1',NULL,NULL,'127.0.0.1','2025-07-04 08:18:32.925503',1,'OTHER',NULL),(14,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:18:32.963645',1,'OTHER',NULL),(15,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:18:39.838593',1,'OTHER',NULL),(16,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:18:44.325818',1,'OTHER',NULL),(17,'Visited /transactions/delete_transaction/1/',NULL,NULL,'127.0.0.1','2025-07-04 08:18:51.919311',1,'OTHER',NULL),(18,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:18:51.959421',1,'OTHER',NULL),(19,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:18:54.791842',1,'OTHER',NULL),(20,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:18:59.348785',1,'OTHER',NULL),(21,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:19:06.651541',1,'OTHER',NULL),(22,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:19:16.603005',1,'OTHER',NULL),(23,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:19:16.659869',1,'OTHER',NULL),(24,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:19:20.489377',1,'OTHER',NULL),(25,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:19:29.284744',1,'OTHER',NULL),(26,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:19:30.914377',1,'OTHER',NULL),(27,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:19:30.934115',1,'OTHER',NULL),(28,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:19:39.716541',1,'OTHER',NULL),(29,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:19:43.311478',1,'OTHER',NULL),(30,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:19:46.788161',1,'OTHER',NULL),(31,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:19:48.737024',1,'OTHER',NULL),(32,'Visited /transactions/delete_transaction/3/',NULL,NULL,'127.0.0.1','2025-07-04 08:19:53.388311',1,'OTHER',NULL),(33,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:19:53.425870',1,'OTHER',NULL),(34,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:19:56.264570',1,'OTHER',NULL),(35,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:20:03.225217',1,'OTHER',NULL),(36,'Visited /transactions/delete_transaction/2/',NULL,NULL,'127.0.0.1','2025-07-04 08:20:10.970023',1,'OTHER',NULL),(37,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:20:11.013869',1,'OTHER',NULL),(38,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:20:13.234323',1,'OTHER',NULL),(39,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:20:15.255317',1,'OTHER',NULL),(40,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:25:24.011808',1,'OTHER',NULL),(41,'Visited /admin/bankaccounts/accountholder/5/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:34.614190',1,'OTHER',NULL),(42,'Visited /admin/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:34.649365',1,'OTHER',NULL),(43,'Visited /admin/transactions/bankbalance/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:39.203243',1,'OTHER',NULL),(44,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:39.285589',1,'OTHER',NULL),(45,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:41.320647',1,'OTHER',NULL),(46,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:41.371465',1,'OTHER',NULL),(47,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:50.222324',1,'OTHER',NULL),(48,'Visited /admin/transactions/bankbalance/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:50.243582',1,'OTHER',NULL),(49,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:25:50.288428',1,'OTHER',NULL),(50,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:25:54.934001',1,'OTHER',NULL),(51,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:26:09.263578',1,'OTHER',NULL),(52,'Visited /bankaccounts/membership_fee/1',NULL,NULL,'127.0.0.1','2025-07-04 08:26:12.099049',1,'OTHER',NULL),(53,'Visited /bankaccounts/membership_fee/1',NULL,NULL,'127.0.0.1','2025-07-04 08:26:20.582498',1,'OTHER',NULL),(54,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:26:20.614970',1,'OTHER',NULL),(55,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:26:29.333730',1,'OTHER',NULL),(56,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:26:34.900916',1,'OTHER',NULL),(57,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:26:41.153005',1,'OTHER',NULL),(58,'Visited /transactions/delete_transaction/4/',NULL,NULL,'127.0.0.1','2025-07-04 08:26:45.891404',1,'OTHER',NULL),(59,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:26:45.918974',1,'OTHER',NULL),(60,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:26:55.634376',1,'OTHER',NULL),(61,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:27:00.879450',1,'OTHER',NULL),(62,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:27:12.120950',1,'OTHER',NULL),(63,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:27:19.488049',1,'OTHER',NULL),(64,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:27:24.934349',1,'OTHER',NULL),(65,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:27:34.583907',1,'OTHER',NULL),(66,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:27:34.633849',1,'OTHER',NULL),(67,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:27:40.281220',1,'OTHER',NULL),(68,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:27:43.605512',1,'OTHER',NULL),(69,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:27:50.945557',1,'OTHER',NULL),(70,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:27:59.931489',1,'OTHER',NULL),(71,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:28:01.904748',1,'OTHER',NULL),(72,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:28:01.933262',1,'OTHER',NULL),(73,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:28:07.965150',1,'OTHER',NULL),(74,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:28:11.194431',1,'OTHER',NULL),(75,'Visited /transactions/delete_transaction/5/',NULL,NULL,'127.0.0.1','2025-07-04 08:28:18.837188',1,'OTHER',NULL),(76,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:28:18.865117',1,'OTHER',NULL),(77,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:28:22.229412',1,'OTHER',NULL),(78,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:29:05.657822',1,'OTHER',NULL),(79,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:29:05.786876',1,'OTHER',NULL),(80,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:29:10.293588',1,'OTHER',NULL),(81,'Visited /admin/transactions/bankbalance/',NULL,NULL,'127.0.0.1','2025-07-04 08:29:10.309493',1,'OTHER',NULL),(82,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:29:10.367207',1,'OTHER',NULL),(83,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:29:12.895729',1,'OTHER',NULL),(84,'Visited /transactions/delete_transaction/6/',NULL,NULL,'127.0.0.1','2025-07-04 08:29:19.805299',1,'OTHER',NULL),(85,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:29:19.840746',1,'OTHER',NULL),(86,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:29:23.900835',1,'OTHER',NULL),(87,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:31:47.999140',1,'OTHER',NULL),(88,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:31:48.116677',1,'OTHER',NULL),(89,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:31:51.480442',1,'OTHER',NULL),(90,'Visited /admin/transactions/bankbalance/',NULL,NULL,'127.0.0.1','2025-07-04 08:31:51.499796',1,'OTHER',NULL),(91,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:31:51.554509',1,'OTHER',NULL),(92,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:31:56.103686',1,'OTHER',NULL),(93,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:31:59.944095',1,'OTHER',NULL),(94,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:32:02.947126',1,'OTHER',NULL),(95,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:32:06.613849',1,'OTHER',NULL),(96,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:32:15.253014',1,'OTHER',NULL),(97,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:32:15.300454',1,'OTHER',NULL),(98,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:32:18.853125',1,'OTHER',NULL),(99,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:32:26.734201',1,'OTHER',NULL),(100,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:32:28.383808',1,'OTHER',NULL),(101,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:32:28.413439',1,'OTHER',NULL),(102,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:32:37.348338',1,'OTHER',NULL),(103,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:32:42.266412',1,'OTHER',NULL),(104,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:32:44.033090',1,'OTHER',NULL),(105,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:36:21.253736',1,'OTHER',NULL),(106,'Visited /transactions/delete_transaction/7/',NULL,NULL,'127.0.0.1','2025-07-04 08:36:28.956308',1,'OTHER',NULL),(107,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:36:28.987092',1,'OTHER',NULL),(108,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:36:32.213955',1,'OTHER',NULL),(109,'Visited /transactions/delete_transaction/8/',NULL,NULL,'127.0.0.1','2025-07-04 08:36:38.798828',1,'OTHER',NULL),(110,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:36:38.830506',1,'OTHER',NULL),(111,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:36:41.790380',1,'OTHER',NULL),(112,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:36:52.981801',1,'OTHER',NULL),(113,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:36:57.373837',1,'OTHER',NULL),(114,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:01.519922',1,'OTHER',NULL),(115,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:07.784359',1,'OTHER',NULL),(116,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:37:13.532012',1,'OTHER',NULL),(117,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:37:18.222848',1,'OTHER',NULL),(118,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:37:20.581714',1,'OTHER',NULL),(119,'Visited /transactions/delete_transaction/9/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:30.631501',1,'OTHER',NULL),(120,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:37:30.650970',1,'OTHER',NULL),(121,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:37:34.063707',1,'OTHER',NULL),(122,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:37.219788',1,'OTHER',NULL),(123,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:41.383946',1,'OTHER',NULL),(124,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:46.489527',1,'OTHER',NULL),(125,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:51.549319',1,'OTHER',NULL),(126,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:37:57.048516',1,'OTHER',NULL),(127,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:38:00.821958',1,'OTHER',NULL),(128,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:38:04.947218',1,'OTHER',NULL),(129,'Visited /transactions/delete_transaction/10/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:11.631993',1,'OTHER',NULL),(130,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:38:11.660291',1,'OTHER',NULL),(131,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:38:14.894783',1,'OTHER',NULL),(132,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:20.130421',1,'OTHER',NULL),(133,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:23.476427',1,'OTHER',NULL),(134,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:37.930547',1,'OTHER',NULL),(135,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:43.136347',1,'OTHER',NULL),(136,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:48.359333',1,'OTHER',NULL),(137,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:52.810412',1,'OTHER',NULL),(138,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:38:54.246535',1,'OTHER',NULL),(139,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:38:58.157080',1,'OTHER',NULL),(140,'Visited /transactions/delete_transaction/11/',NULL,NULL,'127.0.0.1','2025-07-04 08:39:07.059597',1,'OTHER',NULL),(141,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:39:07.085350',1,'OTHER',NULL),(142,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:39:11.987020',1,'OTHER',NULL),(143,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:39:18.068222',1,'OTHER',NULL),(144,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:39:26.247687',1,'OTHER',NULL),(145,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:39:29.829202',1,'OTHER',NULL),(146,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:39:34.833999',1,'OTHER',NULL),(147,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:39:39.714572',1,'OTHER',NULL),(148,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:39:44.984296',1,'OTHER',NULL),(149,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:39:50.430353',1,'OTHER',NULL),(150,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:39:57.055029',1,'OTHER',NULL),(151,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:40:02.262483',1,'OTHER',NULL),(152,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:40:06.952959',1,'OTHER',NULL),(153,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:40:11.614726',1,'OTHER',NULL),(154,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:40:16.228248',1,'OTHER',NULL),(155,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:40:21.952147',1,'OTHER',NULL),(156,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:40:23.547967',1,'OTHER',NULL),(157,'Visited /transactions/delete_transaction/12/',NULL,NULL,'127.0.0.1','2025-07-04 08:40:33.370142',1,'OTHER',NULL),(158,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:40:33.387721',1,'OTHER',NULL),(159,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:40:36.654928',1,'OTHER',NULL),(160,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:40:40.380784',1,'OTHER',NULL),(161,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:40:43.797870',1,'OTHER',NULL),(162,'Visited /transactions/delete_transaction/13/',NULL,NULL,'127.0.0.1','2025-07-04 08:40:57.070977',1,'OTHER',NULL),(163,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:40:57.098213',1,'OTHER',NULL),(164,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:03.199546',1,'OTHER',NULL),(165,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:41:08.279989',1,'OTHER',NULL),(166,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:12.896873',1,'OTHER',NULL),(167,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:16.693036',1,'OTHER',NULL),(168,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:21.373293',1,'OTHER',NULL),(169,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:24.930358',1,'OTHER',NULL),(170,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:41:28.235434',1,'OTHER',NULL),(171,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:31.876734',1,'OTHER',NULL),(172,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:35.592113',1,'OTHER',NULL),(173,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:40.819223',1,'OTHER',NULL),(174,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:44.255408',1,'OTHER',NULL),(175,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:41:52.240058',1,'OTHER',NULL),(176,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:41:53.771023',1,'OTHER',NULL),(177,'Visited /transactions/delete_transaction/14/',NULL,NULL,'127.0.0.1','2025-07-04 08:41:59.166169',1,'OTHER',NULL),(178,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:41:59.198567',1,'OTHER',NULL),(179,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:43:30.269941',1,'OTHER',NULL),(180,'Visited /transactions/delete_transaction/15/',NULL,NULL,'127.0.0.1','2025-07-04 08:43:34.804602',1,'OTHER',NULL),(181,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:43:34.831725',1,'OTHER',NULL),(182,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:51:49.296574',1,'OTHER',NULL),(183,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:51:56.483953',1,'OTHER',NULL),(184,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:51:59.075254',1,'OTHER',NULL),(185,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:02.483578',1,'OTHER',NULL),(186,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:05.174338',1,'OTHER',NULL),(187,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:12.485212',1,'OTHER',NULL),(188,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:16.284497',1,'OTHER',NULL),(189,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:21.732468',1,'OTHER',NULL),(190,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:27.172846',1,'OTHER',NULL),(191,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:28.703329',1,'OTHER',NULL),(192,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:52:36.797664',1,'OTHER',NULL),(193,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:52:39.154514',1,'OTHER',NULL),(194,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:52:43.739520',1,'OTHER',NULL),(195,'Visited /transactions/delete_transaction/16/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:51.286043',1,'OTHER',NULL),(196,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:52:51.315628',1,'OTHER',NULL),(197,'Visited /transactions/delete_transaction/17/',NULL,NULL,'127.0.0.1','2025-07-04 08:52:56.309307',1,'OTHER',NULL),(198,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:52:56.336681',1,'OTHER',NULL),(199,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:52:59.380942',1,'OTHER',NULL),(200,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:53:03.674451',1,'OTHER',NULL),(201,'Visited /bankaccounts/membership_fee/1',NULL,NULL,'127.0.0.1','2025-07-04 08:53:06.847921',1,'OTHER',NULL),(202,'Visited /bankaccounts/membership_fee/1',NULL,NULL,'127.0.0.1','2025-07-04 08:53:12.981054',1,'OTHER',NULL),(203,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:53:13.014156',1,'OTHER',NULL),(204,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:53:19.223370',1,'OTHER',NULL),(205,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:53:22.883891',1,'OTHER',NULL),(206,'Visited /transactions/delete_transaction/18/',NULL,NULL,'127.0.0.1','2025-07-04 08:53:28.464738',1,'OTHER',NULL),(207,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:53:28.502995',1,'OTHER',NULL),(208,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:53:32.434173',1,'OTHER',NULL),(209,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:53:35.350978',1,'OTHER',NULL),(210,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:53:40.121653',1,'OTHER',NULL),(211,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:53:48.179866',1,'OTHER',NULL),(212,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:53:48.214093',1,'OTHER',NULL),(213,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:53:51.014192',1,'OTHER',NULL),(214,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:53:56.164921',1,'OTHER',NULL),(215,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:54:06.567404',1,'OTHER',NULL),(216,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:54:20.905132',1,'OTHER',NULL),(217,'Visited /bankaccounts/passbook_fee/TD10001',NULL,NULL,'127.0.0.1','2025-07-04 08:54:22.355656',1,'OTHER',NULL),(218,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 08:54:22.382071',1,'OTHER',NULL),(219,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:54:26.338012',1,'OTHER',NULL),(220,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:54:31.906206',1,'OTHER',NULL),(221,'Visited /transactions/delete_transaction/19/',NULL,NULL,'127.0.0.1','2025-07-04 08:54:37.646973',1,'OTHER',NULL),(222,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:54:37.678566',1,'OTHER',NULL),(223,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 08:54:41.301990',1,'OTHER',NULL),(224,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 08:54:45.384727',1,'OTHER',NULL),(225,'Visited /admin/transactions/bankbalance/',NULL,NULL,'127.0.0.1','2025-07-04 08:58:52.930095',1,'OTHER',NULL),(226,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:58:53.108932',1,'OTHER',NULL),(227,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:58:57.664531',1,'OTHER',NULL),(228,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:58:57.719908',1,'OTHER',NULL),(229,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:02.142928',1,'OTHER',NULL),(230,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:02.196102',1,'OTHER',NULL),(231,'Visited /admin/bankaccounts/membershipfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:04.849929',1,'OTHER',NULL),(232,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:04.897726',1,'OTHER',NULL),(233,'Visited /admin/bankaccounts/passbookfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:06.846930',1,'OTHER',NULL),(234,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:06.887596',1,'OTHER',NULL),(235,'Visited /admin/bankaccounts/passbookfeepayment/add/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:09.269433',1,'OTHER',NULL),(236,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:09.325220',1,'OTHER',NULL),(237,'Visited /admin/bankaccounts/passbookfeepayment/add/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:25.030511',1,'OTHER',NULL),(238,'Visited /admin/bankaccounts/passbookfeepayment/add/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:27.830208',1,'OTHER',NULL),(239,'Visited /admin/bankaccounts/passbookfeepayment/add/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:31.824246',1,'OTHER',NULL),(240,'Visited /admin/bankaccounts/passbookfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:31.851976',1,'OTHER',NULL),(241,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:31.905204',1,'OTHER',NULL),(242,'Visited /admin/bankaccounts/passbookfeepayment/8/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:36.147311',1,'OTHER',NULL),(243,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:36.195826',1,'OTHER',NULL),(244,'Visited /admin/bankaccounts/passbookfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:42.055896',1,'OTHER',NULL),(245,'Visited /admin/bankaccounts/passbookfeepayment/8/change/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:57.173029',1,'OTHER',NULL),(246,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:57.219704',1,'OTHER',NULL),(247,'Visited /admin/bankaccounts/passbookfeepayment/8/delete/',NULL,NULL,'127.0.0.1','2025-07-04 08:59:59.303958',1,'OTHER',NULL),(248,'Visited /admin/bankaccounts/passbookfeepayment/8/delete/',NULL,NULL,'127.0.0.1','2025-07-04 09:00:01.567194',1,'OTHER',NULL),(249,'Visited /admin/bankaccounts/passbookfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 09:00:01.588627',1,'OTHER',NULL),(250,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:00:01.643150',1,'OTHER',NULL),(251,'Visited /admin/bankaccounts/passbookfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 09:00:05.291405',1,'OTHER',NULL),(252,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:00:05.333416',1,'OTHER',NULL),(253,'Visited /admin/bankaccounts/passbookfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 09:00:09.084677',1,'OTHER',NULL),(254,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:00:09.125712',1,'OTHER',NULL),(255,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:03:08.450000',1,'OTHER',NULL),(256,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:03:12.363957',1,'OTHER',NULL),(257,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:18.814581',1,'OTHER',NULL),(258,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:21.246321',1,'OTHER',NULL),(259,'Visited /admin/bankaccounts/passbookfeepayment/10/change/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:26.018755',1,'OTHER',NULL),(260,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:26.069555',1,'OTHER',NULL),(261,'Visited /admin/bankaccounts/passbookfeepayment/10/delete/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:29.290227',1,'OTHER',NULL),(262,'Visited /admin/bankaccounts/passbookfeepayment/10/delete/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:31.515261',1,'OTHER',NULL),(263,'Visited /admin/bankaccounts/passbookfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:31.548936',1,'OTHER',NULL),(264,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:31.592917',1,'OTHER',NULL),(265,'Visited /admin/bankaccounts/accountholder/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:33.883258',1,'OTHER',NULL),(266,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:33.924051',1,'OTHER',NULL),(267,'Visited /admin/bankaccounts/accountholder/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:35.664938',1,'OTHER',NULL),(268,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:35.732807',1,'OTHER',NULL),(269,'Visited /admin/bankaccounts/accountholder/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:41.850590',1,'OTHER',NULL),(270,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:41.908236',1,'OTHER',NULL),(271,'Visited /admin/bankaccounts/accountholder/1/delete/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:55.166525',1,'OTHER',NULL),(272,'Visited /admin/bankaccounts/accountholder/1/delete/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:57.172544',1,'OTHER',NULL),(273,'Visited /admin/bankaccounts/accountholder/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:57.205325',1,'OTHER',NULL),(274,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:57.253694',1,'OTHER',NULL),(275,'Visited /admin/bankaccounts/accountholder/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:59.171457',1,'OTHER',NULL),(276,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:03:59.216540',1,'OTHER',NULL),(277,'Visited /admin/transactions/bankbalance/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:06.504493',1,'OTHER',NULL),(278,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:06.559048',1,'OTHER',NULL),(279,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:08.289592',1,'OTHER',NULL),(280,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:08.331490',1,'OTHER',NULL),(281,'Visited /admin/transactions/bankbalance/1/change/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:12.210525',1,'OTHER',NULL),(282,'Visited /admin/transactions/bankbalance/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:12.232279',1,'OTHER',NULL),(283,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:12.292371',1,'OTHER',NULL),(284,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:14.591453',1,'OTHER',NULL),(285,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:24.800723',1,'OTHER',NULL),(286,'Visited /admin/bankaccounts/accountholder/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:28.382574',1,'OTHER',NULL),(287,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:28.430076',1,'OTHER',NULL),(288,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:31.128455',1,'OTHER',NULL),(289,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:33.222768',1,'OTHER',NULL),(290,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:40.443488',1,'OTHER',NULL),(291,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:44.418334',1,'OTHER',NULL),(292,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:04:46.238263',1,'OTHER',NULL),(293,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:05:40.185005',1,'OTHER',NULL),(294,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:05:45.565172',1,'OTHER',NULL),(295,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:05:47.810199',1,'OTHER',NULL),(296,'Visited /bankaccounts/membership_fee/2',NULL,NULL,'127.0.0.1','2025-07-04 09:05:59.192653',1,'OTHER',NULL),(297,'Visited /bankaccounts/membership_fee/2',NULL,NULL,'127.0.0.1','2025-07-04 09:06:12.021795',1,'OTHER',NULL),(298,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:06:12.051040',1,'OTHER',NULL),(299,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:06:23.021672',1,'OTHER',NULL),(300,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:06:34.608079',1,'OTHER',NULL),(301,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:06:38.163786',1,'OTHER',NULL),(302,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:06:40.372733',1,'OTHER',NULL),(303,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-04 09:06:43.435009',1,'OTHER',NULL),(304,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-04 09:06:52.371075',1,'OTHER',NULL),(305,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:06:52.402008',1,'OTHER',NULL),(306,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:06:56.361505',1,'OTHER',NULL),(307,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:07:01.182122',1,'OTHER',NULL),(308,'Visited /transactions/delete_transaction/22/',NULL,NULL,'127.0.0.1','2025-07-04 09:07:05.620989',1,'OTHER',NULL),(309,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:07:05.651061',1,'OTHER',NULL),(310,'Visited /admin/bankaccounts/accountholder/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:23.514789',1,'OTHER',NULL),(311,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:23.567124',1,'OTHER',NULL),(312,'Visited /admin/bankaccounts/membershipfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:28.716738',1,'OTHER',NULL),(313,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:28.763239',1,'OTHER',NULL),(314,'Visited /admin/bankaccounts/membershipfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:32.164065',1,'OTHER',NULL),(315,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:32.211601',1,'OTHER',NULL),(316,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:37.630199',1,'OTHER',NULL),(317,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-04 09:08:40.980234',1,'OTHER',NULL),(318,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-04 09:08:47.237101',1,'OTHER',NULL),(319,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:08:47.264583',1,'OTHER',NULL),(320,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:08:54.590925',1,'OTHER',NULL),(321,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:08:59.291992',1,'OTHER',NULL),(322,'Visited /transactions/delete_transaction/23/',NULL,NULL,'127.0.0.1','2025-07-04 09:09:05.638144',1,'OTHER',NULL),(323,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:09:05.680597',1,'OTHER',NULL),(324,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:09:13.097018',1,'OTHER',NULL),(325,'Visited /admin/bankaccounts/membershipfeepayment/',NULL,NULL,'127.0.0.1','2025-07-04 09:09:21.567567',1,'OTHER',NULL),(326,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:09:21.601038',1,'OTHER',NULL),(327,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:13:24.320339',1,'OTHER',NULL),(328,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-04 09:13:30.010995',1,'OTHER',NULL),(329,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-04 09:13:37.115750',1,'OTHER',NULL),(330,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:13:37.149898',1,'OTHER',NULL),(331,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:13:44.830225',1,'OTHER',NULL),(332,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:13:48.590429',1,'OTHER',NULL),(333,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:18:00.780861',1,'OTHER',NULL),(334,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:18:00.950989',1,'OTHER',NULL),(335,'Visited /transactions/delete_transaction/21/',NULL,NULL,'127.0.0.1','2025-07-04 09:18:06.101486',1,'OTHER',NULL),(336,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:18:06.133181',1,'OTHER',NULL),(337,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:18:10.229645',1,'OTHER',NULL),(338,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:18:13.109808',1,'OTHER',NULL),(339,'Visited /bankaccounts/membership_fee/2',NULL,NULL,'127.0.0.1','2025-07-04 09:18:19.076187',1,'OTHER',NULL),(340,'Visited /bankaccounts/membership_fee/2',NULL,NULL,'127.0.0.1','2025-07-04 09:18:26.655339',1,'OTHER',NULL),(341,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:18:26.682410',1,'OTHER',NULL),(342,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:18:29.947759',1,'OTHER',NULL),(343,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:18:33.172664',1,'OTHER',NULL),(344,'Visited /transactions/delete_transaction/24/',NULL,NULL,'127.0.0.1','2025-07-04 09:18:36.777683',1,'OTHER',NULL),(345,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:18:36.807047',1,'OTHER',NULL),(346,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:18:39.936862',1,'OTHER',NULL),(347,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:18:49.830292',1,'OTHER',NULL),(348,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:18:51.165232',1,'OTHER',NULL),(349,'Visited /bankaccounts/passbook_fee/TD10003',NULL,NULL,'127.0.0.1','2025-07-04 09:18:56.003709',1,'OTHER',NULL),(350,'Visited /bankaccounts/passbook_fee/TD10003',NULL,NULL,'127.0.0.1','2025-07-04 09:19:05.000142',1,'OTHER',NULL),(351,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:19:05.044605',1,'OTHER',NULL),(352,'Visited /bankaccounts/passbook_fee/TD10003',NULL,NULL,'127.0.0.1','2025-07-04 09:19:09.067283',1,'OTHER',NULL),(353,'Visited /bankaccounts/passbook_fee/TD10003',NULL,NULL,'127.0.0.1','2025-07-04 09:19:16.538185',1,'OTHER',NULL),(354,'Visited /bankaccounts/passbook_fee/TD10003',NULL,NULL,'127.0.0.1','2025-07-04 09:19:18.089182',1,'OTHER',NULL),(355,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:19:18.130174',1,'OTHER',NULL),(356,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:19:20.322201',1,'OTHER',NULL),(357,'Visited /transactions/delete_transaction/26/',NULL,NULL,'127.0.0.1','2025-07-04 09:19:25.153006',1,'OTHER',NULL),(358,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:19:25.181792',1,'OTHER',NULL),(359,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:19:30.885919',1,'OTHER',NULL),(360,'Visited /transactions/delete_transaction/25/',NULL,NULL,'127.0.0.1','2025-07-04 09:19:37.416057',1,'OTHER',NULL),(361,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:19:37.448189',1,'OTHER',NULL),(362,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:19:39.201179',1,'OTHER',NULL),(363,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:19:43.328234',1,'OTHER',NULL),(364,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:19:51.234723',1,'OTHER',NULL),(365,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 09:19:57.282799',1,'OTHER',NULL),(366,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 09:20:01.349182',1,'OTHER',NULL),(367,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 09:20:08.164138',1,'OTHER',NULL),(368,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:20:13.347054',1,'OTHER',NULL),(369,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:20:17.923500',1,'OTHER',NULL),(370,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:20:23.030472',1,'OTHER',NULL),(371,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:20:25.251366',1,'OTHER',NULL),(372,'Visited /transactions/delete_transaction/28/',NULL,NULL,'127.0.0.1','2025-07-04 09:20:45.254520',1,'OTHER',NULL),(373,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:20:45.284827',1,'OTHER',NULL),(374,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:20:47.326901',1,'OTHER',NULL),(375,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:20:49.730680',1,'OTHER',NULL),(376,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:20:53.241495',1,'OTHER',NULL),(377,'Visited /admin/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:02.720040',1,'OTHER',NULL),(378,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:02.817991',1,'OTHER',NULL),(379,'Visited /admin/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:04.656600',1,'OTHER',NULL),(380,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:04.707500',1,'OTHER',NULL),(381,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:11.151912',1,'OTHER',NULL),(382,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:14.770631',1,'OTHER',NULL),(383,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:18.461245',1,'OTHER',NULL),(384,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:25.368887',1,'OTHER',NULL),(385,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:21:29.469965',1,'OTHER',NULL),(386,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:21:33.966155',1,'OTHER',NULL),(387,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:21:35.388747',1,'OTHER',NULL),(388,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:42.841254',1,'OTHER',NULL),(389,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:45.998164',1,'OTHER',NULL),(390,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:51.184189',1,'OTHER',NULL),(391,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:21:56.909137',1,'OTHER',NULL),(392,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:22:00.475593',1,'OTHER',NULL),(393,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:22:04.713186',1,'OTHER',NULL),(394,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:22:13.067211',1,'OTHER',NULL),(395,'Visited /transactions/delete_transaction/30/',NULL,NULL,'127.0.0.1','2025-07-04 09:22:22.664017',1,'OTHER',NULL),(396,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:22:22.689335',1,'OTHER',NULL),(397,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:22:24.514936',1,'OTHER',NULL),(398,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:22:27.387547',1,'OTHER',NULL),(399,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 09:22:31.354160',1,'OTHER',NULL),(400,'Visited /admin/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-04 09:22:38.135457',1,'OTHER',NULL),(401,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:22:38.172885',1,'OTHER',NULL),(402,'Visited /admin/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-04 09:22:39.817704',1,'OTHER',NULL),(403,'Visited /admin/jsi18n/',NULL,NULL,'127.0.0.1','2025-07-04 09:22:39.855277',1,'OTHER',NULL),(404,'Visited /transactions/expense_tracking',NULL,NULL,'127.0.0.1','2025-07-04 09:49:23.853776',1,'OTHER',NULL),(405,'Visited /transactions/expense_tracking',NULL,NULL,'127.0.0.1','2025-07-04 09:55:18.903929',1,'OTHER',NULL),(406,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:55:24.372986',1,'OTHER',NULL),(407,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:55:28.911012',1,'OTHER',NULL),(408,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:55:41.344686',1,'OTHER',NULL),(409,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:55:54.887909',1,'OTHER',NULL),(410,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:55:54.922150',1,'OTHER',NULL),(411,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:56:14.627500',1,'OTHER',NULL),(412,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:56:14.665039',1,'OTHER',NULL),(413,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:56:30.078358',1,'OTHER',NULL),(414,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:56:30.122864',1,'OTHER',NULL),(415,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:56:44.782371',1,'OTHER',NULL),(416,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:56:44.810477',1,'OTHER',NULL),(417,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:57:00.955938',1,'OTHER',NULL),(418,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:57:00.983568',1,'OTHER',NULL),(419,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:57:18.655515',1,'OTHER',NULL),(420,'Visited /transactions/add_expense',NULL,NULL,'127.0.0.1','2025-07-04 09:57:18.672774',1,'OTHER',NULL),(421,'Visited /transactions/expense_tracking',NULL,NULL,'127.0.0.1','2025-07-04 09:57:20.783190',1,'OTHER',NULL),(422,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:57:27.746379',1,'OTHER',NULL),(423,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:57:49.859431',1,'OTHER',NULL),(424,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:57:51.994299',1,'OTHER',NULL),(425,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:58:10.106670',1,'OTHER',NULL),(426,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:58:13.526535',1,'OTHER',NULL),(427,'Visited /transactions/delete_transaction/36/',NULL,NULL,'127.0.0.1','2025-07-04 09:58:18.077108',1,'OTHER',NULL),(428,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:58:18.117205',1,'OTHER',NULL),(429,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:58:20.527749',1,'OTHER',NULL),(430,'Visited /transactions/expense_tracking',NULL,NULL,'127.0.0.1','2025-07-04 09:58:25.215322',1,'OTHER',NULL),(431,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:58:30.775521',1,'OTHER',NULL),(432,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:58:41.988937',1,'OTHER',NULL),(433,'Visited /transactions/delete_transaction/35/',NULL,NULL,'127.0.0.1','2025-07-04 09:58:47.038613',1,'OTHER',NULL),(434,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:58:47.071749',1,'OTHER',NULL),(435,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:58:49.610423',1,'OTHER',NULL),(436,'Visited /transactions/expense_tracking',NULL,NULL,'127.0.0.1','2025-07-04 09:58:55.891087',1,'OTHER',NULL),(437,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:59:04.836781',1,'OTHER',NULL),(438,'Visited /transactions/delete_transaction/34/',NULL,NULL,'127.0.0.1','2025-07-04 09:59:09.987753',1,'OTHER',NULL),(439,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:59:10.018153',1,'OTHER',NULL),(440,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:59:12.937759',1,'OTHER',NULL),(441,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:59:15.446437',1,'OTHER',NULL),(442,'Visited /transactions/delete_transaction/33/',NULL,NULL,'127.0.0.1','2025-07-04 09:59:20.077508',1,'OTHER',NULL),(443,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:59:20.105001',1,'OTHER',NULL),(444,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:59:23.259173',1,'OTHER',NULL),(445,'Visited /transactions/expense_tracking',NULL,NULL,'127.0.0.1','2025-07-04 09:59:26.296758',1,'OTHER',NULL),(446,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:59:30.443534',1,'OTHER',NULL),(447,'Visited /transactions/delete_transaction/32/',NULL,NULL,'127.0.0.1','2025-07-04 09:59:35.437137',1,'OTHER',NULL),(448,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:59:35.456963',1,'OTHER',NULL),(449,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:59:38.195198',1,'OTHER',NULL),(450,'Visited /transactions/delete_transaction/31/',NULL,NULL,'127.0.0.1','2025-07-04 09:59:52.343305',1,'OTHER',NULL),(451,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 09:59:52.362926',1,'OTHER',NULL),(452,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 09:59:56.487569',1,'OTHER',NULL),(453,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 10:01:53.107272',1,'OTHER',NULL),(454,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-04 10:02:01.465418',1,'OTHER',NULL),(455,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 10:02:20.224559',1,'OTHER',NULL),(456,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-04 10:03:51.670200',1,'OTHER',NULL),(457,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-04 10:03:55.991853',1,'OTHER',NULL),(458,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 10:04:01.334288',1,'OTHER',NULL),(459,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-04 10:04:03.471697',1,'OTHER',NULL),(460,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-04 10:04:10.138414',1,'OTHER',NULL),(461,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-04 10:04:18.509707',1,'OTHER',NULL),(462,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-04 10:04:22.638401',1,'OTHER',NULL),(463,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-04 10:04:22.863207',1,'OTHER',NULL),(464,'Visited /',NULL,NULL,'127.0.0.1','2025-07-07 03:34:18.851136',1,'OTHER',NULL),(465,'Visited /',NULL,NULL,'127.0.0.1','2025-07-07 03:34:28.325199',1,'OTHER',NULL),(466,'User logged in',NULL,NULL,'127.0.0.1','2025-07-07 03:34:29.046914',1,'OTHER',NULL),(467,'Visited /dashboard/',NULL,NULL,'127.0.0.1','2025-07-07 03:34:29.147070',1,'OTHER',NULL),(468,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:36:30.042097',1,'OTHER',NULL),(469,'Visited /bankaccounts/delete_account/TD10003/',NULL,NULL,'127.0.0.1','2025-07-07 03:36:35.606013',1,'OTHER',NULL),(470,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:36:35.624176',1,'OTHER',NULL),(471,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:39:05.386640',1,'OTHER',NULL),(472,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:39:16.571574',1,'OTHER',NULL),(473,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:39:16.606686',1,'OTHER',NULL),(474,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:48:05.088915',1,'OTHER',NULL),(475,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:48:10.614429',1,'OTHER',NULL),(476,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:48:11.421375',1,'OTHER',NULL),(477,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:48:11.981051',1,'OTHER',NULL),(478,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:48:15.944666',1,'OTHER',NULL),(479,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:48:19.610845',1,'OTHER',NULL),(480,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:49:12.722672',1,'OTHER',NULL),(481,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:49:20.070017',1,'OTHER',NULL),(482,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:49:48.650507',1,'OTHER',NULL),(483,'Visited /bankaccounts/check-account-number-for-add/',NULL,NULL,'127.0.0.1','2025-07-07 03:49:52.822060',1,'OTHER',NULL),(484,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:49:53.061526',1,'OTHER',NULL),(485,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:49:55.067318',1,'OTHER',NULL),(486,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 03:50:35.030197',1,'OTHER',NULL),(487,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-07 03:50:38.811280',1,'OTHER',NULL),(488,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 03:50:41.248961',1,'OTHER',NULL),(489,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:50:44.579957',1,'OTHER',NULL),(490,'Visited /bankaccounts/delete_account/TD10002/',NULL,NULL,'127.0.0.1','2025-07-07 03:50:48.077676',1,'OTHER',NULL),(491,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:50:48.188975',1,'OTHER',NULL),(492,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 03:50:56.800022',1,'OTHER',NULL),(493,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:00.339271',1,'OTHER',NULL),(494,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 03:51:02.335697',1,'OTHER',NULL),(495,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:09.707809',1,'OTHER',NULL),(496,'Visited /bankaccounts/delete_account/TD10003/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:13.609375',1,'OTHER',NULL),(497,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:13.700084',1,'OTHER',NULL),(498,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-07 03:51:18.926128',1,'OTHER',NULL),(499,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-07 03:51:25.219561',1,'OTHER',NULL),(500,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:25.275522',1,'OTHER',NULL),(501,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 03:51:29.387003',1,'OTHER',NULL),(502,'Visited /transactions/delete_transaction/27/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:35.120588',1,'OTHER',NULL),(503,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 03:51:35.250580',1,'OTHER',NULL),(504,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:38.696566',1,'OTHER',NULL),(505,'Visited /bankaccounts/delete_account/TD10003/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:44.054227',1,'OTHER',NULL),(506,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:44.140233',1,'OTHER',NULL),(507,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:54.098952',1,'OTHER',NULL),(508,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-07 03:51:58.214720',1,'OTHER',NULL),(509,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:02.749848',1,'OTHER',NULL),(510,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 03:52:10.065736',1,'OTHER',NULL),(511,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:13.624719',1,'OTHER',NULL),(512,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 03:52:16.115253',1,'OTHER',NULL),(513,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:22.761799',1,'OTHER',NULL),(514,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:24.066851',1,'OTHER',NULL),(515,'Visited /bankaccounts/delete_account/TD10003/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:27.938012',1,'OTHER',NULL),(516,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:27.986431',1,'OTHER',NULL),(517,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:32.488023',1,'OTHER',NULL),(518,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:36.698302',1,'OTHER',NULL),(519,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:41.168423',1,'OTHER',NULL),(520,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 03:52:48.241963',1,'OTHER',NULL),(521,'Visited /transactions/delete_transaction/37/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:53.098093',1,'OTHER',NULL),(522,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 03:52:53.200200',1,'OTHER',NULL),(523,'Visited /transactions/delete_transaction/38/',NULL,NULL,'127.0.0.1','2025-07-07 03:52:57.036222',1,'OTHER',NULL),(524,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 03:52:57.133222',1,'OTHER',NULL),(525,'Visited /transactions/delete_transaction/29/',NULL,NULL,'127.0.0.1','2025-07-07 03:53:00.408726',1,'OTHER',NULL),(526,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 03:53:00.493768',1,'OTHER',NULL),(527,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:53:04.753246',1,'OTHER',NULL),(528,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:53:06.094325',1,'OTHER',NULL),(529,'Visited /bankaccounts/delete_account/TD10003/',NULL,NULL,'127.0.0.1','2025-07-07 03:53:12.009895',1,'OTHER',NULL),(530,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 03:53:12.038942',1,'OTHER',NULL),(531,'Visited /activity-logs/',NULL,NULL,'127.0.0.1','2025-07-07 04:01:00.974498',1,'OTHER',NULL),(532,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:01:17.830962',1,'OTHER',NULL),(533,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 04:01:52.747070',1,'OTHER',NULL),(534,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-07 04:01:56.184154',1,'OTHER',NULL),(535,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 04:01:58.281641',1,'OTHER',NULL),(536,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-07 04:02:03.927880',1,'OTHER',NULL),(537,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-07 04:02:08.507388',1,'OTHER',NULL),(538,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 04:16:11.525187',1,'OTHER',NULL),(539,'Visited /transactions/delete_transaction/39/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:16.328424',1,'OTHER',NULL),(540,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 04:16:16.399061',1,'OTHER',NULL),(541,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:21.048007',1,'OTHER',NULL),(542,'Visited /loan/loan_check_eligibility/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:27.344186',1,'OTHER',NULL),(543,'Visited /loan/loan_check_eligibility/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:30.926410',1,'OTHER',NULL),(544,'Visited /loan/loan_issuance/TD10003',NULL,NULL,'127.0.0.1','2025-07-07 04:16:32.922632',1,'OTHER',NULL),(545,'Visited /loan/loan_issuance/TD10003',NULL,NULL,'127.0.0.1','2025-07-07 04:16:43.275905',1,'OTHER',NULL),(546,'Visited /loan/add-security/SEC-B6281/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:43.327840',1,'OTHER',NULL),(547,'Visited /loan/other-security/add/SEC-B6281/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:43.342372',1,'OTHER',NULL),(548,'Visited /loan/other-security/add/SEC-B6281/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:50.926363',1,'OTHER',NULL),(549,'Visited /loan/loan_applications/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:50.943593',1,'OTHER',NULL),(550,'Visited /loan/loan/LITD00001/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:54.919060',1,'OTHER',NULL),(551,'Visited /loan/loan/LITD00001/update/',NULL,NULL,'127.0.0.1','2025-07-07 04:16:58.399735',1,'OTHER',NULL),(552,'Visited /loan/view_schedule_for_one_loan/LITD00001/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:03.253844',1,'OTHER',NULL),(553,'Visited /loan/loan_repayments/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:13.092262',1,'OTHER',NULL),(554,'Visited /loan/make_loan_repayment/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:15.448608',1,'OTHER',NULL),(555,'Visited /loan/ajax/get-loan-details/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:18.763797',1,'OTHER',NULL),(556,'Visited /loan/make_loan_repayment/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:26.529147',1,'OTHER',NULL),(557,'Visited /loan/make_loan_repayment/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:26.659406',1,'OTHER',NULL),(558,'Visited /loan/loan_applications/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:35.887572',1,'OTHER',NULL),(559,'Visited /loan/loan_applications/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:38.175613',1,'OTHER',NULL),(560,'Visited /loan/loan/LITD00001/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:50.044131',1,'OTHER',NULL),(561,'Visited /loan/view_schedule_for_one_loan/LITD00001/',NULL,NULL,'127.0.0.1','2025-07-07 04:17:51.761189',1,'OTHER',NULL),(562,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 04:17:56.379717',1,'OTHER',NULL),(563,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 04:18:00.301361',1,'OTHER',NULL),(564,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 04:23:30.792655',1,'OTHER',NULL),(565,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:23:36.777045',1,'OTHER',NULL),(566,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-07 04:23:38.847053',1,'OTHER',NULL),(567,'Visited /bankaccounts/membership_fee/3',NULL,NULL,'127.0.0.1','2025-07-07 04:23:47.102553',1,'OTHER',NULL),(568,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:23:47.209864',1,'OTHER',NULL),(569,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 04:23:53.512011',1,'OTHER',NULL),(570,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-07 04:23:55.127609',1,'OTHER',NULL),(571,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:01.805644',1,'OTHER',NULL),(572,'Visited /loan/loan_check_eligibility/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:08.779072',1,'OTHER',NULL),(573,'Visited /loan/loan_check_eligibility/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:13.149464',1,'OTHER',NULL),(574,'Visited /loan/loan_check_eligibility/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:20.004455',1,'OTHER',NULL),(575,'Visited /loan/loan_issuance/TD10003',NULL,NULL,'127.0.0.1','2025-07-07 04:25:22.127066',1,'OTHER',NULL),(576,'Visited /loan/loan_issuance/TD10003',NULL,NULL,'127.0.0.1','2025-07-07 04:25:31.094390',1,'OTHER',NULL),(577,'Visited /loan/add-security/SEC-0CC72/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:31.111863',1,'OTHER',NULL),(578,'Visited /loan/vehicle-security/add/SEC-0CC72/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:31.126366',1,'OTHER',NULL),(579,'Visited /loan/vehicle-security/add/SEC-0CC72/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:42.420922',1,'OTHER',NULL),(580,'Visited /loan/loan_applications/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:42.442875',1,'OTHER',NULL),(581,'Visited /loan/loan/LITD00002/',NULL,NULL,'127.0.0.1','2025-07-07 04:25:48.025742',1,'OTHER',NULL),(582,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:42.608952',1,'OTHER',NULL),(583,'Visited /bankaccounts/edit_account/TD10003/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:45.389374',1,'OTHER',NULL),(584,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:48.249042',1,'OTHER',NULL),(585,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:48.699684',1,'OTHER',NULL),(586,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:49.643804',1,'OTHER',NULL),(587,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:49.983279',1,'OTHER',NULL),(588,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:50.480357',1,'OTHER',NULL),(589,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:51.331103',1,'OTHER',NULL),(590,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:51.840897',1,'OTHER',NULL),(591,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:52.219113',1,'OTHER',NULL),(592,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:52.849864',1,'OTHER',NULL),(593,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:55.212230',1,'OTHER',NULL),(594,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:55.433087',1,'OTHER',NULL),(595,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:27:58.096937',1,'OTHER',NULL),(596,'Visited /bankaccounts/add_thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:10.608725',1,'OTHER',NULL),(597,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:14.179324',1,'OTHER',NULL),(598,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:18.056495',1,'OTHER',NULL),(599,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:20.265072',1,'OTHER',NULL),(600,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:20.521658',1,'OTHER',NULL),(601,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:22.148209',1,'OTHER',NULL),(602,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:23.119588',1,'OTHER',NULL),(603,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:28:44.722527',1,'OTHER',NULL),(604,'Visited /',NULL,NULL,'127.0.0.1','2025-07-07 04:33:10.690248',1,'OTHER',NULL),(605,'Visited /',NULL,NULL,'127.0.0.1','2025-07-07 04:33:10.826750',1,'OTHER',NULL),(606,'Visited /',NULL,NULL,'127.0.0.1','2025-07-07 04:33:20.893531',1,'OTHER',NULL),(607,'User logged in',NULL,NULL,'127.0.0.1','2025-07-07 04:33:21.575867',1,'OTHER',NULL),(608,'Visited /dashboard/',NULL,NULL,'127.0.0.1','2025-07-07 04:33:21.612593',1,'OTHER',NULL),(609,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-07 04:35:38.442247',1,'OTHER',NULL),(610,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 04:35:40.812291',1,'OTHER',NULL),(611,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:35:43.731148',1,'OTHER',NULL),(612,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:35:44.297911',1,'OTHER',NULL),(613,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:35:44.998413',1,'OTHER',NULL),(614,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:35:47.844315',1,'OTHER',NULL),(615,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:35:56.426063',1,'OTHER',NULL),(616,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 04:55:57.072868',1,'OTHER',NULL),(617,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:01.594190',1,'OTHER',NULL),(618,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:02.080721',1,'OTHER',NULL),(619,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:02.110874',1,'OTHER',NULL),(620,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:02.133483',1,'OTHER',NULL),(621,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:02.158501',1,'OTHER',NULL),(622,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:15.563480',1,'OTHER',NULL),(623,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:17.626961',1,'OTHER',NULL),(624,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:18.777647',1,'OTHER',NULL),(625,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:56:21.639227',1,'OTHER',NULL),(626,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 04:57:15.980247',1,'OTHER',NULL),(627,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 04:59:33.189567',1,'OTHER',NULL),(628,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 04:59:46.866342',1,'OTHER',NULL),(629,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 05:02:16.325260',1,'OTHER',NULL),(630,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 05:03:58.240122',1,'OTHER',NULL),(631,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 05:04:01.447809',1,'OTHER',NULL),(632,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 05:04:02.147239',1,'OTHER',NULL),(633,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 05:04:05.730251',1,'OTHER',NULL),(634,'Visited /bankaccounts/check-account-number/',NULL,NULL,'127.0.0.1','2025-07-07 05:04:08.139735',1,'OTHER',NULL),(635,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 05:06:58.534068',1,'OTHER',NULL),(636,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 05:08:17.927065',1,'OTHER',NULL),(637,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 05:11:09.607605',1,'OTHER',NULL),(638,'Visited /bankaccounts/edit_account/TD10004/',NULL,NULL,'127.0.0.1','2025-07-07 05:12:21.875386',1,'OTHER',NULL),(639,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-07 07:05:08.288597',1,'OTHER',NULL),(640,'Visited /transactions/cash_status',NULL,NULL,'127.0.0.1','2025-07-07 07:05:51.250881',1,'OTHER',NULL),(641,'Visited /',NULL,NULL,'127.0.0.1','2025-07-08 04:10:02.511223',1,'OTHER',NULL),(642,'Visited /',NULL,NULL,'127.0.0.1','2025-07-08 04:10:16.365277',1,'OTHER',NULL),(643,'User logged in',NULL,NULL,'127.0.0.1','2025-07-08 04:10:17.046589',1,'OTHER',NULL),(644,'Visited /dashboard/',NULL,NULL,'127.0.0.1','2025-07-08 04:10:17.086868',1,'OTHER',NULL),(645,'Visited /dashboard/',NULL,NULL,'127.0.0.1','2025-07-08 04:11:07.665043',1,'OTHER',NULL),(646,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-08 04:12:59.749724',1,'OTHER',NULL),(647,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-09 03:41:42.840721',1,'OTHER',NULL),(648,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 03:41:47.342319',1,'OTHER',NULL),(649,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 03:41:51.417820',1,'OTHER',NULL),(650,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 03:41:58.042189',1,'OTHER',NULL),(651,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-09 03:46:37.842612',1,'OTHER',NULL),(652,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 03:46:41.851536',1,'OTHER',NULL),(653,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-09 03:46:44.126802',1,'OTHER',NULL),(654,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-09 03:47:02.442424',1,'OTHER',NULL),(655,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 03:47:16.213455',1,'OTHER',NULL),(656,'Visited /transactions/transaction_statements',NULL,NULL,'127.0.0.1','2025-07-09 03:47:18.125589',1,'OTHER',NULL),(657,'Visited /transactions/expense_tracking',NULL,NULL,'127.0.0.1','2025-07-09 03:50:19.175178',1,'OTHER',NULL),(658,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-09 04:47:47.350514',1,'OTHER',NULL),(659,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:47:53.211667',1,'OTHER',NULL),(660,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 04:47:57.117451',1,'OTHER',NULL),(661,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:48:02.685906',1,'OTHER',NULL),(662,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:50:29.488182',1,'OTHER',NULL),(663,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-09 04:50:40.129799',1,'OTHER',NULL),(664,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:50:45.476104',1,'OTHER',NULL),(665,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 04:50:49.542291',1,'OTHER',NULL),(666,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:50:54.792762',1,'OTHER',NULL),(667,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:53:45.402958',1,'OTHER',NULL),(668,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-09 04:53:49.744721',1,'OTHER',NULL),(669,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:53:55.161330',1,'OTHER',NULL),(670,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 04:53:59.619290',1,'OTHER',NULL),(671,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:54:04.451302',1,'OTHER',NULL),(672,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 04:54:52.384421',1,'OTHER',NULL),(673,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:54:56.652173',1,'OTHER',NULL),(674,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:58:31.500689',1,'OTHER',NULL),(675,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 04:58:36.910847',1,'OTHER',NULL),(676,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 04:58:44.118392',1,'OTHER',NULL),(677,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:00:10.225038',1,'OTHER',NULL),(678,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:00:14.738567',1,'OTHER',NULL),(679,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:00:19.551994',1,'OTHER',NULL),(680,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:00:47.268789',1,'OTHER',NULL),(681,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:00:51.919391',1,'OTHER',NULL),(682,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:00:56.942676',1,'OTHER',NULL),(683,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:01:29.577351',1,'OTHER',NULL),(684,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:01:34.684430',1,'OTHER',NULL),(685,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:01:40.520391',1,'OTHER',NULL),(686,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:03:32.499742',1,'OTHER',NULL),(687,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:03:37.791419',1,'OTHER',NULL),(688,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:03:44.221390',1,'OTHER',NULL),(689,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:04:25.551537',1,'OTHER',NULL),(690,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:04:31.321774',1,'OTHER',NULL),(691,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:04:37.743607',1,'OTHER',NULL),(692,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:04:44.932789',1,'OTHER',NULL),(693,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:05:58.618355',1,'OTHER',NULL),(694,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:06:03.468938',1,'OTHER',NULL),(695,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:06:09.383842',1,'OTHER',NULL),(696,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:06:48.374451',1,'OTHER',NULL),(697,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:06:52.858101',1,'OTHER',NULL),(698,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:06:59.290172',1,'OTHER',NULL),(699,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:07:55.281405',1,'OTHER',NULL),(700,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:07:59.855734',1,'OTHER',NULL),(701,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:08:04.836722',1,'OTHER',NULL),(702,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:08:34.999737',1,'OTHER',NULL),(703,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:08:40.253563',1,'OTHER',NULL),(704,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 05:11:07.850577',1,'OTHER',NULL),(705,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 05:11:09.324549',1,'OTHER',NULL),(706,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 05:11:11.322893',1,'OTHER',NULL),(707,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:11:16.500650',1,'OTHER',NULL),(708,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 05:11:23.560412',1,'OTHER',NULL),(709,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 05:14:42.784410',1,'OTHER',NULL),(710,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:14:50.163635',1,'OTHER',NULL),(711,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 05:14:55.152324',1,'OTHER',NULL),(712,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:22:45.772268',1,'OTHER',NULL),(713,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:26:44.167053',1,'OTHER',NULL),(714,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:26:49.703928',1,'OTHER',NULL),(715,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:26:54.776901',1,'OTHER',NULL),(716,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:30:44.950624',1,'OTHER',NULL),(717,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:30:49.322078',1,'OTHER',NULL),(718,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:30:55.369454',1,'OTHER',NULL),(719,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:31:53.111080',1,'OTHER',NULL),(720,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:31:57.371432',1,'OTHER',NULL),(721,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:32:02.634168',1,'OTHER',NULL),(722,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:33:07.885120',1,'OTHER',NULL),(723,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:33:12.102431',1,'OTHER',NULL),(724,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:33:18.035091',1,'OTHER',NULL),(725,'Visited /bankaccounts/accounts/suraksha/',NULL,NULL,'127.0.0.1','2025-07-09 05:33:38.351512',1,'OTHER',NULL),(726,'Visited /bankaccounts/add_suraksha/',NULL,NULL,'127.0.0.1','2025-07-09 05:33:40.540550',1,'OTHER',NULL),(727,'Visited /bankaccounts/add_suraksha/',NULL,NULL,'127.0.0.1','2025-07-09 05:33:47.300947',1,'OTHER',NULL),(728,'Visited /bankaccounts/add_suraksha/',NULL,NULL,'127.0.0.1','2025-07-09 05:34:27.050604',1,'OTHER',NULL),(729,'Visited /bankaccounts/accounts/suraksha/',NULL,NULL,'127.0.0.1','2025-07-09 05:36:52.721543',1,'OTHER',NULL),(730,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:36:58.102505',1,'OTHER',NULL),(731,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:37:03.217829',1,'OTHER',NULL),(732,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:37:08.490549',1,'OTHER',NULL),(733,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:39:33.807825',1,'OTHER',NULL),(734,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:40:09.962650',1,'OTHER',NULL),(735,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:47:13.889631',1,'OTHER',NULL),(736,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:47:14.251458',1,'OTHER',NULL),(737,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:47:19.702235',1,'OTHER',NULL),(738,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:47:21.960806',1,'OTHER',NULL),(739,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:47:29.738229',1,'OTHER',NULL),(740,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:48:32.183931',1,'OTHER',NULL),(741,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:48:38.917016',1,'OTHER',NULL),(742,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:48:43.971637',1,'OTHER',NULL),(743,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:49:33.011944',1,'OTHER',NULL),(744,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:49:37.642208',1,'OTHER',NULL),(745,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:49:43.241770',1,'OTHER',NULL),(746,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:54:34.683065',1,'OTHER',NULL),(747,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:54:40.870779',1,'OTHER',NULL),(748,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:54:45.867288',1,'OTHER',NULL),(749,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:55:38.760809',1,'OTHER',NULL),(750,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:55:43.301169',1,'OTHER',NULL),(751,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:55:48.273569',1,'OTHER',NULL),(752,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:57:13.366885',1,'OTHER',NULL),(753,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 05:57:18.350783',1,'OTHER',NULL),(754,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 05:57:23.301971',1,'OTHER',NULL),(755,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:00:18.896378',1,'OTHER',NULL),(756,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:00:25.805544',1,'OTHER',NULL),(757,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:00:33.231189',1,'OTHER',NULL),(758,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:02:49.250327',1,'OTHER',NULL),(759,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:02:55.635499',1,'OTHER',NULL),(760,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:03:03.012600',1,'OTHER',NULL),(761,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:03:43.835771',1,'OTHER',NULL),(762,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:03:48.838127',1,'OTHER',NULL),(763,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:03:53.806163',1,'OTHER',NULL),(764,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:04:16.385577',1,'OTHER',NULL),(765,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:04:22.958798',1,'OTHER',NULL),(766,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:04:28.734894',1,'OTHER',NULL),(767,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:05:13.551315',1,'OTHER',NULL),(768,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:05:18.656659',1,'OTHER',NULL),(769,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:05:24.101008',1,'OTHER',NULL),(770,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:06:01.919765',1,'OTHER',NULL),(771,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:06:07.109203',1,'OTHER',NULL),(772,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:06:14.168567',1,'OTHER',NULL),(773,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:08:57.275611',1,'OTHER',NULL),(774,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:09:02.058197',1,'OTHER',NULL),(775,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:09:07.775921',1,'OTHER',NULL),(776,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:11:48.064255',1,'OTHER',NULL),(777,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:11:53.740703',1,'OTHER',NULL),(778,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:11:59.080232',1,'OTHER',NULL),(779,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:13:21.025330',1,'OTHER',NULL),(780,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:13:25.602882',1,'OTHER',NULL),(781,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:13:30.671313',1,'OTHER',NULL),(782,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:13:37.952244',1,'OTHER',NULL),(783,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:16:45.033247',1,'OTHER',NULL),(784,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:16:49.799980',1,'OTHER',NULL),(785,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:16:55.036517',1,'OTHER',NULL),(786,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:17:21.728145',1,'OTHER',NULL),(787,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:17:22.052972',1,'OTHER',NULL),(788,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:17:29.425342',1,'OTHER',NULL),(789,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:17:34.725190',1,'OTHER',NULL),(790,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:18:45.034282',1,'OTHER',NULL),(791,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:18:49.682434',1,'OTHER',NULL),(792,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:18:55.118970',1,'OTHER',NULL),(793,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:19:53.058170',1,'OTHER',NULL),(794,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:19:57.982482',1,'OTHER',NULL),(795,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:20:03.369020',1,'OTHER',NULL),(796,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:22:16.200269',1,'OTHER',NULL),(797,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:22:22.047842',1,'OTHER',NULL),(798,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:22:27.068565',1,'OTHER',NULL),(799,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:23:31.799199',1,'OTHER',NULL),(800,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 06:23:33.517010',1,'OTHER',NULL),(801,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:23:37.473906',1,'OTHER',NULL),(802,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 06:23:43.736182',1,'OTHER',NULL),(803,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:24:25.191907',1,'OTHER',NULL),(804,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 06:24:30.800588',1,'OTHER',NULL),(805,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 06:25:23.067297',1,'OTHER',NULL),(806,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:25:27.673974',1,'OTHER',NULL),(807,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 06:25:33.026473',1,'OTHER',NULL),(808,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:27:04.102184',1,'OTHER',NULL),(809,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:27:05.603527',1,'OTHER',NULL),(810,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:27:11.791161',1,'OTHER',NULL),(811,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:27:17.567748',1,'OTHER',NULL),(812,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:27:24.651511',1,'OTHER',NULL),(813,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:27:26.885637',1,'OTHER',NULL),(814,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:30:44.376345',1,'OTHER',NULL),(815,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:30:48.690385',1,'OTHER',NULL),(816,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:30:53.807844',1,'OTHER',NULL),(817,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:30:58.989266',1,'OTHER',NULL),(818,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:31:01.084864',1,'OTHER',NULL),(819,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:31:46.146995',1,'OTHER',NULL),(820,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:31:50.377094',1,'OTHER',NULL),(821,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:31:57.823665',1,'OTHER',NULL),(822,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:33:08.773185',1,'OTHER',NULL),(823,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:33:31.739078',1,'OTHER',NULL),(824,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:33:37.254715',1,'OTHER',NULL),(825,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:34:20.568523',1,'OTHER',NULL),(826,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:34:26.453875',1,'OTHER',NULL),(827,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:34:29.734487',1,'OTHER',NULL),(828,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:34:54.905416',1,'OTHER',NULL),(829,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:34:58.566766',1,'OTHER',NULL),(830,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:35:02.523081',1,'OTHER',NULL),(831,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:35:08.933985',1,'OTHER',NULL),(832,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:35:12.207159',1,'OTHER',NULL),(833,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:35:20.443377',1,'OTHER',NULL),(834,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-09 06:35:22.888032',1,'OTHER',NULL),(835,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:35:27.395757',1,'OTHER',NULL),(836,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:35:31.163216',1,'OTHER',NULL),(837,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:35:36.486748',1,'OTHER',NULL),(838,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:35:41.160013',1,'OTHER',NULL),(839,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:35:42.835567',1,'OTHER',NULL),(840,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:36:18.728284',1,'OTHER',NULL),(841,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:36:23.117784',1,'OTHER',NULL),(842,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:36:38.006641',1,'OTHER',NULL),(843,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:36:44.650747',1,'OTHER',NULL),(844,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:36:48.087234',1,'OTHER',NULL),(845,'Visited /transactions/day-book',NULL,NULL,'127.0.0.1','2025-07-09 06:36:51.481324',1,'OTHER',NULL),(846,'Visited /bankaccounts/accounts/thanal/',NULL,NULL,'127.0.0.1','2025-07-09 06:38:28.861526',1,'OTHER',NULL),(847,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:38:32.265695',1,'OTHER',NULL),(848,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:38:36.375930',1,'OTHER',NULL),(849,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:38:40.558146',1,'OTHER',NULL),(850,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:39:17.417764',1,'OTHER',NULL),(851,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:39:22.285525',1,'OTHER',NULL),(852,'Visited /transactions/transactions/deposit/',NULL,NULL,'127.0.0.1','2025-07-09 06:39:25.072120',1,'OTHER',NULL),(853,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 06:40:40.310401',1,'OTHER',NULL),(854,'Visited /transactions/get-account-details/',NULL,NULL,'127.0.0.1','2025-07-09 06:40:44.365794',1,'OTHER',NULL),(855,'Visited /transactions/transactions/withdrawal/',NULL,NULL,'127.0.0.1','2025-07-09 06:40:47.269760',1,'OTHER',NULL);
/*!40000 ALTER TABLE `userapp_activitylog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userapp_customuser`
--

DROP TABLE IF EXISTS `userapp_customuser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userapp_customuser` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `first_name` varchar(20) DEFAULT NULL,
  `last_name` varchar(20) DEFAULT NULL,
  `first_login` tinyint(1) NOT NULL,
  `failed_attempts` int NOT NULL,
  `is_locked` tinyint(1) NOT NULL,
  `wapp_number` varchar(20) DEFAULT NULL,
  `account_number` varchar(20) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `last_logout` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userapp_customuser`
--

LOCK TABLES `userapp_customuser` WRITE;
/*!40000 ALTER TABLE `userapp_customuser` DISABLE KEYS */;
INSERT INTO `userapp_customuser` VALUES (1,'pbkdf2_sha256$1000000$rnuNIc5gTygaFSDgAWqKml$VheF9j3iUAvDisbPwG9Cwu13PJXqH5bVpbx1LjukZC4=','2025-07-08 04:10:17.047904',1,'admin','',1,1,'2025-07-04 08:15:00.217486',NULL,NULL,0,0,0,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `userapp_customuser` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userapp_customuser_groups`
--

DROP TABLE IF EXISTS `userapp_customuser_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userapp_customuser_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `customuser_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `userapp_customuser_groups_customuser_id_group_id_13c89c28_uniq` (`customuser_id`,`group_id`),
  KEY `userapp_customuser_groups_group_id_0417b3a6_fk_auth_group_id` (`group_id`),
  CONSTRAINT `userapp_customuser_g_customuser_id_2fc9d437_fk_userapp_c` FOREIGN KEY (`customuser_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `userapp_customuser_groups_group_id_0417b3a6_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userapp_customuser_groups`
--

LOCK TABLES `userapp_customuser_groups` WRITE;
/*!40000 ALTER TABLE `userapp_customuser_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `userapp_customuser_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userapp_customuser_user_permissions`
--

DROP TABLE IF EXISTS `userapp_customuser_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userapp_customuser_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `customuser_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `userapp_customuser_user__customuser_id_permission_6d84f95c_uniq` (`customuser_id`,`permission_id`),
  KEY `userapp_customuser_u_permission_id_0b061baa_fk_auth_perm` (`permission_id`),
  CONSTRAINT `userapp_customuser_u_customuser_id_b62268a4_fk_userapp_c` FOREIGN KEY (`customuser_id`) REFERENCES `userapp_customuser` (`id`),
  CONSTRAINT `userapp_customuser_u_permission_id_0b061baa_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userapp_customuser_user_permissions`
--

LOCK TABLES `userapp_customuser_user_permissions` WRITE;
/*!40000 ALTER TABLE `userapp_customuser_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `userapp_customuser_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-09 13:02:48
