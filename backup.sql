/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.2.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: ai_security_db
-- ------------------------------------------------------
-- Server version	12.2.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `accounts_feedback`
--

DROP TABLE IF EXISTS `accounts_feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_feedback` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_feedback`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `accounts_feedback` WRITE;
/*!40000 ALTER TABLE `accounts_feedback` DISABLE KEYS */;
INSERT INTO `accounts_feedback` VALUES
(1,'shelly1','1234@gmail.com','1234','2026-06-03 10:34:31.330131');
/*!40000 ALTER TABLE `accounts_feedback` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ai_query_log`
--

DROP TABLE IF EXISTS `ai_query_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_query_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `query_type` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `category` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_query_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ai_query_log` WRITE;
/*!40000 ALTER TABLE `ai_query_log` DISABLE KEYS */;
INSERT INTO `ai_query_log` VALUES
(1,'shelly1','什麼是SQL Injection','2026-06-07 18:20:52.608725','AI資安顧問'),
(2,'shelly1','SQL Injection有哪些風險？','2026-06-07 18:28:33.192217','AI資安顧問'),
(3,'shelly1','什麼是SQL Injection','2026-06-07 18:33:58.056289','AI資安顧問'),
(4,'shelly1','ISO27001是什麼','2026-06-07 18:34:06.066777','AI資安顧問'),
(5,'shelly1','ISO27001是什麼？','2026-06-07 19:31:38.389792','AI資安顧問'),
(6,'shelly1','SQL Injection有哪些風險？','2026-06-07 19:31:41.518820','AI資安顧問'),
(7,'shelly1','如何通過ISO27001稽核？','2026-06-07 19:31:45.535879','AI資安顧問'),
(8,'shelly1','OWASP Top 10有哪些？','2026-06-07 19:31:48.744214','AI資安顧問'),
(9,'shelly1','SQL Injection','2026-06-07 19:32:25.295020','攻擊手法'),
(10,'shelly1','PDPA分析','2026-06-07 19:50:55.129371','法規標準'),
(11,'shelly1','ISO27001分析','2026-06-07 19:52:12.401484','ISO27001'),
(12,'shelly1','GDPR分析','2026-06-07 20:05:53.842221','法規標準'),
(13,'shelly1','NIST分析','2026-06-07 20:06:04.671304','法規標準'),
(14,'shelly1','PDPA分析','2026-06-07 20:06:12.141469','法規標準'),
(15,'shelly1','IDS分析','2026-06-07 20:06:38.707924','資安術語'),
(16,'shelly1','IPS分析','2026-06-07 20:12:25.563079','資安術語'),
(17,'shelly1','IPS分析','2026-06-07 20:12:25.563934','資安術語'),
(18,'shelly1','IPS分析','2026-06-07 20:14:52.813711','資安術語'),
(19,'shelly1','IPS分析','2026-06-07 20:14:52.814929','資安術語'),
(20,'shelly1','IPS分析','2026-06-07 20:17:40.285818','資安術語'),
(21,'shelly1','IPS分析','2026-06-07 20:17:40.286700','資安術語'),
(22,'shelly1','WAF分析','2026-06-07 20:23:09.623130','資安術語'),
(23,'shelly1','WAF分析','2026-06-07 20:23:41.024797','資安術語'),
(24,'shelly1','ISO27001是什麼？','2026-06-08 10:09:13.374039','AI資安顧問'),
(25,'shelly1','ISO27001是什麼？','2026-06-08 10:09:26.978852','AI資安顧問'),
(26,'shelly1','ISO27001是什麼？','2026-06-08 10:17:19.861621','AI資安顧問'),
(27,'shelly1','SQL Injection有哪些風險？','2026-06-08 10:17:24.944111','AI資安顧問'),
(28,'shelly1','ISO27001是什麼？','2026-06-08 10:36:01.163921','AI資安顧問'),
(29,'shelly1','ISO27001是什麼？','2026-06-08 10:36:16.147369','AI資安顧問'),
(30,'shelly1','ISO27001是什麼？','2026-06-08 10:47:06.038034','AI資安顧問'),
(31,'shelly1','SQL Injection有哪些風險？','2026-06-08 10:47:15.273652','AI資安顧問'),
(32,'shelly1','ISO27001是什麼？','2026-06-08 11:26:59.754153','AI資安顧問'),
(33,'shelly1','ISO27001是什麼？','2026-06-08 11:29:44.942552','AI資安顧問');
/*!40000 ALTER TABLE `ai_query_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',3,'add_permission'),
(6,'Can change permission',3,'change_permission'),
(7,'Can delete permission',3,'delete_permission'),
(8,'Can view permission',3,'view_permission'),
(9,'Can add group',2,'add_group'),
(10,'Can change group',2,'change_group'),
(11,'Can delete group',2,'delete_group'),
(12,'Can view group',2,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add login log',7,'add_loginlog'),
(26,'Can change login log',7,'change_loginlog'),
(27,'Can delete login log',7,'delete_loginlog'),
(28,'Can view login log',7,'view_loginlog'),
(29,'Can add feedback',8,'add_feedback'),
(30,'Can change feedback',8,'change_feedback'),
(31,'Can delete feedback',8,'delete_feedback'),
(32,'Can view feedback',8,'view_feedback'),
(33,'Can add ai query log',9,'add_aiquerylog'),
(34,'Can change ai query log',9,'change_aiquerylog'),
(35,'Can delete ai query log',9,'delete_aiquerylog'),
(36,'Can view ai query log',9,'view_aiquerylog'),
(37,'Can add chat session',11,'add_chatsession'),
(38,'Can change chat session',11,'change_chatsession'),
(39,'Can delete chat session',11,'delete_chatsession'),
(40,'Can view chat session',11,'view_chatsession'),
(41,'Can add chat message',10,'add_chatmessage'),
(42,'Can change chat message',10,'change_chatmessage'),
(43,'Can delete chat message',10,'delete_chatmessage'),
(44,'Can view chat message',10,'view_chatmessage');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES
(1,'pbkdf2_sha256$1200000$xZuPTwBpkS8uN4S69oQovw$pzZJ+z88bQVpwYc/PGdECGf8DXF6PcHXrfoji3NhEug=','2026-06-08 11:00:55.123035',1,'pig','','','D1124241017@gm.lhu.edu.tw',1,1,'2026-05-26 18:15:38.839497'),
(2,'pbkdf2_sha256$1200000$yrUk2um7Jyfyt6auJbtNBT$3pp0P27PYmZy3Gg+1mWCEH1GjoQhilkW7vCsxjH1erw=','2026-05-26 19:35:43.101804',0,'shelly','','','',0,1,'2026-05-26 19:35:35.717459'),
(3,'pbkdf2_sha256$1200000$97JQnyh5io02ekgsMjhzIK$726ipAfdbS29iIxkjECQHUPIead7MEXQR7gGmjJms14=','2026-06-08 11:01:54.477863',0,'shelly1','','','',0,1,'2026-05-26 19:37:53.462784');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `chat_message`
--

DROP TABLE IF EXISTS `chat_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_message` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role` varchar(20) NOT NULL,
  `content` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `session_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `chat_message_session_id_9abc6edf_fk_chat_session_id` (`session_id`),
  CONSTRAINT `chat_message_session_id_9abc6edf_fk_chat_session_id` FOREIGN KEY (`session_id`) REFERENCES `chat_session` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_message`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `chat_message` WRITE;
/*!40000 ALTER TABLE `chat_message` DISABLE KEYS */;
INSERT INTO `chat_message` VALUES
(13,'user','ISO27001是什麼？','2026-06-08 10:47:07.487361',15),
(14,'assistant','ISO 27001 是一個國際標準，定義了資訊安全管理系統（Information Security Management System, ISMS）的要求。它是一個框架，幫助組織建立、實施、維護和持續改進其資訊安全管理能力。\n\nISO 27001 由國際標準化組織（International Organization for Standardization, ISO）和國際電工委員會（International Electrotechnical Commission, IEC）共同制定。該標準的目的是提供一個通用的框架，幫助組織保護其資訊資產免受各種威脅和風險。\n\nISO 27001 的主要內容包括：\n\n1. 資訊安全政策：定義組織的資訊安全目標和政策。\n2. 組織和管理：建立資訊安全管理系統的組織結構和管理程序。\n3. 資訊安全風險管理：識別、評估和處理資訊安全風險。\n4. 資訊安全控制措施：實施控制措施以保護資訊資產。\n5. 監督和評價：定期評估和改進資訊安全管理系統。\n\nISO 27001 已經經過多次更新，包括 2005 年和 2013 年的版本。新的版本中，控制措施的數量和內容都有所變化。\n\n如果您有任何其他問題或需要進一步的解釋，請不要猶豫地問我。','2026-06-08 10:47:07.488299',15),
(15,'user','SQL Injection有哪些風險？','2026-06-08 10:47:17.661676',14),
(16,'assistant','SQL Injection是一種常見的網路安全威脅，可能導致許多風險。以下是SQL Injection的一些風險：\n\n1. **資料泄露**：SQL Injection攻擊可以讓攻擊者存取敏感的資料，例如使用者帳號、密碼、信用卡號碼等。\n2. **資料修改**：攻擊者可以通過SQL Injection修改資料庫中的資料，導致資料不正確或損壞。\n3. **資料刪除**：攻擊者可以刪除資料庫中的資料，導致資料丟失。\n4. **系統崩潰**：SQL Injection攻擊可以導致系統崩潰或產生錯誤，影響系統的正常運作。\n5. **授權繞過**：攻擊者可以通過SQL Injection繞過授權機制，存取未經授權的資料或功能。\n6. **代碼執行**：攻擊者可以通過SQL Injection執行任意代碼，導致系統受到攻擊。\n7. **網路滲透**：SQL Injection攻擊可以讓攻擊者滲透到系統中，進一步攻擊其他系統或資料。\n8. **商業機密泄露**：攻擊者可以通過SQL Injection存取商業機密，例如客戶資料、商業策略等。\n\n為了減少SQL Injection的風險，組織應該實施以下措施：\n\n1. **輸入驗證**：驗證用戶輸入的資料，確保資料符合預期格式。\n2. **參數化查詢**：使用參數化查詢來防止SQL Injection。\n3. **資料庫權限控制**：控制資料庫的權限，限制使用者的存取權限。\n4. **定期更新和維護**：定期更新和維護系統和資料庫，確保最新的安全補丁和更新。\n5. **監控和報警**：監控系統和資料庫的活動，報警當發現可疑活動。\n\n通過實施這些措施，組織可以減少SQL Injection的風險，保護系統和資料庫的安全。','2026-06-08 10:47:17.662466',14);
/*!40000 ALTER TABLE `chat_message` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `chat_session`
--

DROP TABLE IF EXISTS `chat_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_session` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `title` varchar(200) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_session`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `chat_session` WRITE;
/*!40000 ALTER TABLE `chat_session` DISABLE KEYS */;
INSERT INTO `chat_session` VALUES
(14,'shelly1','SQL Injection有哪','2026-06-08 10:46:53.564956'),
(15,'shelly1','ISO27001是什麼？','2026-06-08 10:46:59.569003'),
(16,'shelly1','新聊天','2026-06-08 10:48:47.187629'),
(17,'shelly1','新聊天','2026-06-08 10:48:48.371260'),
(18,'shelly1','新聊天','2026-06-08 10:48:49.212209'),
(54,'shelly1','新聊天','2026-06-08 11:30:17.521210'),
(56,'shelly1','新聊天','2026-06-08 11:34:06.863457'),
(57,'shelly1','新聊天','2026-06-08 11:34:08.381735'),
(62,'shelly1','新聊天','2026-06-08 11:37:09.876047'),
(63,'shelly1','新聊天','2026-06-08 11:37:10.234358'),
(64,'shelly1','新聊天','2026-06-08 11:37:10.710643'),
(65,'shelly1','新聊天','2026-06-08 11:37:11.058922'),
(66,'shelly1','新聊天','2026-06-08 11:37:11.391884'),
(67,'shelly1','新聊天','2026-06-08 11:37:11.555645'),
(68,'shelly1','新聊天','2026-06-08 11:37:11.712271'),
(69,'shelly1','新聊天','2026-06-08 11:37:12.042118'),
(70,'shelly1','新聊天','2026-06-08 11:37:12.421456'),
(71,'shelly1','新聊天','2026-06-08 11:37:12.601069'),
(72,'shelly1','新聊天','2026-06-08 11:37:12.789914');
/*!40000 ALTER TABLE `chat_session` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(9,'accounts','aiquerylog'),
(10,'accounts','chatmessage'),
(11,'accounts','chatsession'),
(8,'accounts','feedback'),
(7,'accounts','loginlog'),
(1,'admin','logentry'),
(2,'auth','group'),
(3,'auth','permission'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-05-26 18:10:31.989849'),
(2,'auth','0001_initial','2026-05-26 18:10:32.132211'),
(3,'admin','0001_initial','2026-05-26 18:10:32.163342'),
(4,'admin','0002_logentry_remove_auto_add','2026-05-26 18:10:32.168434'),
(5,'admin','0003_logentry_add_action_flag_choices','2026-05-26 18:10:32.172408'),
(6,'contenttypes','0002_remove_content_type_name','2026-05-26 18:10:32.197740'),
(7,'auth','0002_alter_permission_name_max_length','2026-05-26 18:10:32.213936'),
(8,'auth','0003_alter_user_email_max_length','2026-05-26 18:10:32.224373'),
(9,'auth','0004_alter_user_username_opts','2026-05-26 18:10:32.229485'),
(10,'auth','0005_alter_user_last_login_null','2026-05-26 18:10:32.243765'),
(11,'auth','0006_require_contenttypes_0002','2026-05-26 18:10:32.245079'),
(12,'auth','0007_alter_validators_add_error_messages','2026-05-26 18:10:32.249290'),
(13,'auth','0008_alter_user_username_max_length','2026-05-26 18:10:32.261249'),
(14,'auth','0009_alter_user_last_name_max_length','2026-05-26 18:10:32.272569'),
(15,'auth','0010_alter_group_name_max_length','2026-05-26 18:10:32.283421'),
(16,'auth','0011_update_proxy_permissions','2026-05-26 18:10:32.288107'),
(17,'auth','0012_alter_user_first_name_max_length','2026-05-26 18:10:32.298657'),
(18,'sessions','0001_initial','2026-05-26 18:10:32.321514'),
(19,'accounts','0001_initial','2026-06-01 07:40:20.679298'),
(20,'accounts','0002_feedback','2026-06-03 10:05:02.776639'),
(21,'accounts','0003_aiquerylog','2026-06-07 18:11:17.842343'),
(22,'accounts','0004_aiquerylog_category','2026-06-07 19:18:21.728183'),
(23,'accounts','0005_chatsession_chatmessage','2026-06-08 09:52:17.840491');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES
('3glfxww8qftsbcr34p12gf4epr5b3olg','.eJxVjMsOgjAQAP9lz6Yphb44evcbmm1316IGEgon478bEg56nZnMGxLuW0174zVNBCP0cPllGcuT50PQA-f7osoyb-uU1ZGo0zZ1W4hf17P9G1RsFUbQEiyj5eCtK-yzaNK9C0OJXYyitZhCxYjnzIOOtnMRPRkxPUqm4B18vvCHOEs:1wUKfu:6YDGaqJ_MWQ-X44oD5ggR_rHDE5M3LHsAE0sC56slX4','2026-06-16 08:40:38.764581'),
('4k4zpvq8fn67i3gxlvcegsk29kh7sjy8','.eJxVjMsOgjAQAP9lz6Yphb44evcbmm1316IGEgon478bEg56nZnMGxLuW0174zVNBCP0cPllGcuT50PQA-f7osoyb-uU1ZGo0zZ1W4hf17P9G1RsFUbQEiyj5eCtK-yzaNK9C0OJXYyitZhCxYjnzIOOtnMRPRkxPUqm4B18vvCHOEs:1wTm6S:RfLvOH5o7McT1-s2mQfgLQZgjxNZ4pCDXL28A4jUKfE','2026-06-14 19:45:44.612278'),
('5edlyjgikbavkg354w5dhm1oplimi5bu','.eJzdPWuP20hyf0WYL5ssduf46gcN5MOcvRs48MZ71iIJEAV7TbI51t1Ymujhg3O4_x5UVTdZzSYpajyzOeTLwJbI7up6P1t_vfnVnE8ffz0f7eHXbXPz6ia_-Y5_Vpn6z3YHXzR_Mrv7_W29350O2-oWHrl13x5vf9o39uH37tlggY_m-PHm1U1Rplpm1jY6N1Yplde6NrK2ZZY2icpsJTOjVWtyWRWpzE2myzyRqaiFanSmAapP9ng09_Z48-o__3pz2D_Ym1c3sEX_1c2rm825sHWyOZe2qjdnKbN2_Yd3q7e7P9n6tN3vbv72XfeuOR63x5PZnYIFgsc357ZNNHy0Ocva6s1ZpFLgpyWtDvslyeasTGY3Z2FzvTnrUlebs5K62JxVU2Wbs25suzmLSpe4gt6cZZu0m7NsUourAax5ovxbtHJZ2gbeMtnmXCapgb8F7KIy7VdWpin9W7rNOwhllRSbc9EWDUCYNSH8MrHp5ixTgAHeXdERC2vzzVlpQB0BJdrSbs46QQCLGpbJjdqcdV2rzVmKEg5kTYWbSACnNpuzyBu5OcsslQCCtfBkDggTBRw6TdtwhTxJss1uswtwv-pQKFW9OSsBbxFihLSA8qQysFoNCBCIEpNUADOiti6zzVkqJFQl6VwAm8oTj0jZtta_K7Nchih0SGVwOpzUCeAkbYuQRCIHIhfWihDZhW2rRcgmFGpBB8rTMTQTUEK1QARdAFmqBDhDCjxWnnWfixy2LYAgiGDgodJzKv-WA-6QIQCqgJjTpEtDIsffKgG8q9M296uJtgRerwExqlHwTGXgb5HI8ESeNWAPkCpR6qwjRFIAFgxyNxKaZFEkwAaxfCipKk-UUgNkpZLdarrUIBN1kU2zhLB5vjlrKYAJCw0wVLX0VCQsE4RSlfUoDIxF6a2XY9SAOWvgJ05p0iL8RLHO4LvQW4UF-EPeTQ1Q6I_frN5_WH2TfvNP36R_JJIRwxE5-CtSJbCpBoaOWZwzd6yFila1noGmpI8TmpPArWCTBkgPrOKIztDuBOwyofGEpIMKqyUwLAifrGS2GioyLm2ONoJsBKi2wiK9C9DJgRLJQSZIYjj2ZW5A8Ymq6bGf3q6-_dZjhxhF5HUOjyn8N-hiqWARbWQGz-KrDhuEByVBp8ncOPYY0VTEF3yba7nSGROynQvBRemXoTTEBiQjHJRGAP9URTkFXH_6y89OH4T4pWgb5EENyi1JUZWBGhdFokHNpAkcBNSmM-06r70CcJyVSgUrVN1B8hFiMt8hBogEp0wywGBu2AGfvgZyWOlBdRaK6eB-5dV6_e53v7xbrzZnkZnEywpfis5VOAKhZheE6AiCXvszMs2-wc-ok6QjGbcjTuoSVB4paLgp5cFt6ITp5oxJJxN0MlGVxpNbkjCJKvGEVo0BUauU6k-29I1ltoTeijE0z7AkixIVIt895hdujUXt1R_tR0-XGpkZvQXn12awh7AtPFmpxOOcBG1Ux5lQxznZv0a9kivFkcvJyg8mKlt6itKxpc0AiUbKfjW0Kgx9MTEC5z7JFCGLxxtRrDIINcgFEIVFrVyCMGoDOkQCKto2ba-OXr4mQhEGPCSdgjxNRSgc8SR5ZQLcSHo6UKKZKj1ByGPTBhQkrLb-wzv4L9h4WTf9drPxhgODSaKjHr5F7Bl7DypXmfcepMrA3jclaimtvcLw9BS6c36HDumkK81VJikVnbRNGDNwUz6gMDfl_MiyriHYUDkz3DHuQy3m6TBgiQADE079nLLvNmMeErn5Aw-JwoK0N--yC2i0QTyj1Q1Md3DmCuJ4WSTNV59ZZEDpUspiLGChOFXmTeaZdT7mG_FYmQX3pscD79dXOgeu0o0dWHkeBYkmA4BalXz9mWchHt-0g1VkGASh3sxB0LUxxZg8iRZWKFXbDsI5hwXwq0nllElRebkMvYFEJp0tKxTGHjaIcZm1xJhFqibxKlImNYbbdepFyimPJ2KNxR5TgM1rlREsoAYj54U0SeAzaJc-ATURuKNWWILx62W-W2p6O2kw1kEoX0xv7mQs544hWfxPkdCYH_gMOm_J1lPuI8cI9yemrFO48tA6jUeR0qYQFbepGB4ClwwNBpKmKWArKwqfDNMGjvuE6JEb7J43xqOl2CJcHTOlSj5HtORsx8Jwd3HEGTskPHrgoTJf81q0BBm7KKzI_54CJpL1wsJfl4guYa_43UC_z0c4ZIi1briWX_jGJWEOjBzFU7IF4AW-axvQFqYpZpiTUswsMlJZgRYIQoRAjU_FF300wahz8VkPMBd3bQQyG6QFY4BjuzMekZDGkRo9n6KB4yWwh8zRqLZgVB1FhVZoKWQodfNqh3iOSMjTsdzz45AFJ5RwQiKeCw-E7Ey6yIFTZWYBR2RlsoxyC2mIHRcGd6sNNCnf0uVsC8pJQe53_ng-eobtrz0SCQ05FCMoRg3E17ysMt-u36_yNMHwjmiel2jFITHuOAgLRy63hQGcyMWS6PT_UyVtxG-o4ZlhHSzOd3JYRQbMNVJ3GyuGNS_mRqXLKjO86hK4oEIVXY2EKY35ItxUkEvsRdRyVUtWqXyak8ADT60xFyGMDesThIcg_GfWnELLLnR7cUqTFpn3TkUGYRbhIkgfMP6lTFfvlS2j9BLfuKfEkL60J99nJNhfEtpjKoCeIfzPl3uz25AvOS8-x4mW8HzMbzxVMF_n5OtQRouMHk9r5LeDQKEBHnPFqFTl3pMYJDD1f6zXXjU-CypmSv__Yj6bdX3YPp4uNgBce5KJMhk6-ZDN_b-okl0TAVwbMQSxaJetHiPeHEFizdTLy_IA7NqA7WVhRzlYGMQsC2H481fAvtgOFrfX1GauruXwyCQQZNAvojVwzqYF64P8NeLQM6vRyxnkx96u3__u7Q-vV5lKkvRVlmQZiJYukFkryZ2TOQHUGZjNgUD1yGPCxYMqL2jfru5u9W2nyQNvpl_GPdaJ2oTTg4-lGV-OOdtMRVDGknJ1ZQIND0gM_z7bhxW2SJFR-ayywGw2TRw6sc9IVmAMnDP-REU2GS3hjoTHMpHoIKCLH2cOA3U2l5-fV1JkyJYrBvf8YmHkrldchVsuFnHN7QkVtrfr9ygGfYThI5rL4QvEVoOX-2hWKKzeSExBG3DmpC37zGmN2SyhYbMUYa-xy2IiYJxKWoAr8HbX7g-fDHLW2tbnw_b0ZfWT2Zl7-8nuTqv1l-PJfqKd365_6vyGwFiXGihcQRHJxcZGI9Y7V8UVhKntbOp0xE2clwnCkz3sEELzsHp_uDe77f8QwO3-sFqfzK4xh8Z95iF97wF1aT22ZSkBBaJBr7mE_IzLCGPbULzlDw-2Ph32J1t_3G1r87B6vf_0aXs89rv98LrbLaVsEAol-RUtZHS8DmVUJxksLMiy748B9cwDS9IHgXSzPArnGK6BO_mVvjCuTF31dbReJ7hwj8mIS4Jh144UlfLuqKP39RwW9Vc1rOWgPxcPgGh9-jfViihDKPIGIYQwzYXxEwXlOLtFXOhS14znZFOBRioAP6R3F52RDCZC4vCPQStv-OP5JH5SF1pmIL1ai7z7BFPBgrSuY9oWNXmah27_CBtJjSq1RdVMOYlJc0q2vmcCZ0Ji5gsaEhaTCrMPFOG6rkMBEuDYnZHfRbUTcHL0EWFUhgaMyh2MMJ6JMZpuIFaMv-WNQ14MRn0GH4lZIANlzgLCIxkoMR0TPvSUlqU-Xfc0PkNYg9OO6AmQSKdYWJJ4yGsZ5dvxCeCiLEHuwf_zbhORY6qFuhTbxu3jt3WuDHh3Izlpl1-gCin_1nMPM8I5NlnIzJ1rLquZAsgKsub8yE4JtWnhlZArddH6TOgdZ6eo8HLo4XPIYdnXwmIZEs3lFOeFHVoIs6nazqN3ZSKI48lgsbR3l8Pn1n1WEIO24AaaeqlWpQ0-KaHK7rVorjwoBBYX4ms1s0cWoh6Zl3wej1w6KkBCn7vUZ6QtSberSmBd3yW3Oq_MqQGm6zjMsRYVNfjCTJh8jy8RjNrGmSoiG0e4chBisCgKSBnoArxQ3olL61Ca-1qMBVUVhre4MsCZY0ldMigAkQhxr4gogs8ULZyLxRE8CWJz7CGAPgjnA007mGUKcundjqE-D1zhyP285JQASQJnlrkgsVP-NMaN3Z0pJyMmdmCtInjoeVlKIFUG-SdqLVFpr5mo9VRZJAwTG4q1SwWNHV8dQiztyZugs3OQFgcSfDLj5QKJ71Y8iOChwTwPjdDbQulOZJDL4Ly4xOElipIoO-9BQk7JqWqnAnu392kKg5vbKzjyeVzd0EnkpH_5GAyI_NvEX9-tJmKvwAi52jxEY8LCHlPBgJ_jGXrCU0FXUPx8EocGPB55y78Nx8XhimvWQm-502PkV3fOQaz3HB6CVoAJHgyd-z4HKKyy_URPHxmXCSaFMzgwayrqkg4KzDpWgOv9ow1rG65sgklP1wMVkdznxnDghC3pWQfLMvhW1xMEFiftJ9pC3ar_lXThZ7v6YFt7sLvaHgdgZSlSBnghBouiAr6Dd9iAkoXFqCV2Elhc0XX4eM-LGo58632PEwD3F3v4dFyZXbN6Y9vtbguSd7wGjSNzO8TB0daS6mBty8c2Xjx31Ve68hrKhW17MSCZd0C43-49NBB9WTrDQ6074TK6Nt3UBxyAwfrBHh_3u-O22j5sT18uwRx0_qHPTAHntWchsnll0wPnsngl9CzrDNRk1185swkTk1hwJgn2vsLM9mdLDPiLOdzb0_HJVJsFwp0Uy6mqlUweAhch2-wUSjj72Le79J4DnujT4wMSkA4FB3j_aA99KvLZGW8eJs6WdBCNTBi5N4NuL_3Tfrc97Q_b3T0e4oP9vLV_eZkTzAMTn6CEE8gc3TQ7dM0A9tf73Wm7O5uH1dtPj4f9ZyTIy8A-BUYM9bTto8IbNeZkEMNRQOW2L3B2dXEOkgIVJbDBM3LwtUFfj_oomQtS4tTIYHgvH8sZP5cz_HcwrTTeITYopl3VLRZnG-OppsGYTuOzgm6dqIc07N6FvBkxiZBV4eP2uFebPNqgnMpOQQiEkms028arq2Mt4FfMDA2X5pVnXSG7x20mPAvL-nmW9G5NDQ3R5N8VQ0NRZ9GLDA1FqI-5YWxeluUiWXeQz2r33URutKbCSAqfmR8tikeIXL6VDatPDhL1Oc3rh2eexCZXXuswcrsIz8IylF9q05iYJxmbpBIlRD5UDJUmczZjdpqUKwcKfy9MgrFZqvlpqSkls2Ryyk8bUyKazkPRHkpoyWamxok5daApoIjzeEo0VktTOUlnoLB4RrAONcXq59dvv38DLW8gNf_85ucPq1DQ3dSQKIBRVYZ-VAJOr65Ul4vhQv90knIMiFSifYCTju_XZVxpuhXb0V1tDts4RgQF16SmlXkWmOr2oTpJ5wQT-2MLHCZDCSxR5ukLImN0v9H2Xa7QEmySwwDVJfV49h4NJ3k2TnnOsPew3jo2QyVqGDznpbB4eIqPpdNp5y7UiObhx5uHeo3DywocmbxpSSioq5VSX7ytYaJV6TnagbCVidbXlWzDZ0ZsbjjB0vf3xJP1MMcxPtozP5FP8x_B_D31eGHhkI8CuXa52eY4ZyKnpoloiZ4dL1Mw9gsnL6KKblegFXiLVGGhesoDDw6XK-Rd2Q_oTCNnBWqOVAmkPVUG6dBupg7DO6gdSoOXM-Ak0hhCnme9ru08CjVLidoJGzh92rLs7WJTkK5oB7aQZ4BdjzDlrzljde0azDm86r0BQzLeoIwf3afh4tfS5iPe_NCDdxhzYisGLawU9T3n3NZLzGe5wQ8FU8bOZ4nKl0G1mHbkK_CeyAW5Z1m5GdU20tjjI3M9xXkuY3mkNzV9y-XX3dvlahrjgXFQ7KYydAr1BI7aUNPylyVezdXykfC4kBL0lI6-3c8n910BF4zIYmPkC3jX2Ifh0ER08F5NMM3MVMfz0pECpXB_fgUhppRbS_WltnPokYXDqw0mpjeHpmfcPs698TxHHiqxa9cctHH51iqL8ZwCH4zLu6qwFUFj5xMfjGJlOILgRRTohWHHYIFuhK2v_isD3RvUxrcsuzVYZzWyENcGhYVKq2owxxq3rPC2nNlev8XFmajOP5-dol4E13fB3Oa4lkpEvHj4oafdEX2sAKgr8I_Bf-XxPN60yMydzIrEZ5GHLTY8JFWZpr47YX3LGLXS0f_jBjPuOBKyRuQmhdlbmQD65zuGeEuecx7ne9C6ww_vPGCJ4K_jAY9V-gSoP9vC6hpDJgrlQe_UgJTdloOS9pSudL23i5tll7SLTNqZWO7GEmlTjWYUpMYaKh7c56rX1W0Xy_TI9Do7_hSi_HRU7wKMBMO8wyBqf44vM-F9V4MO3d4GLqUcc8m5jzuQowmBdvAvwMPISXFx2WBZFbuQYSNMHehoZoz3P0eNmPBeVlx6LwxbBhcATASeqNZc-8ksOC7wtJAzoRqSewv7VPkNp3xnbTAFkUMz08tJZlft7SRTNZALpqtyB5k-Fomx6MtH2hDrwhUQl9HFV-otzJRdcM2GoSiSxvLN8DzailKgM6DitYd45WI1E0YGB-dDrqz1iC4GXsLsQZKQQkFq1OnN8ILUzOh700cYR194Z8VY11vUtdGVx7G4wbs0kAkhfLgM_fh710LP0c-r-VOmpfS6b6wYPbx7lxro54vu42D5O3rYFULTVfhxfqNmWnY83jY2Z8fHaJUmjtVqdCGp9yZwG72TGDlxqAOc48ic4lJjs2WJpTOnt6jhD87pa-hYB5_YkxvT-IpSKKwxhuRjcU6kcSlRQesQ93H7cIffd8GTzWGKIumOF4Q-Gvuu0Opc9Je9H4lXdftWzH7K8jdvWlw-cnQx_Hr_73frn1e_7B9XdAHYsLVgWcA1WCWIYMAUUmOtq73YMgnvlOH5W46WwUVEGnfxgRMfIYztqudPbGPllj5qLZwCxA0foUTETQ4ih2wolTXnXcQ5nypEm9DYkVIUgzwBDwupY0tkdBHaUkiCeO-OZtPT1fer3x_2f7a71V1d2-NxBb1Ch_0Dz9fxFplxNPF8Ox9FmbrobGq2jF-C6Aa6SujwoL5aIfq8fVAmm73JZ6QLgmuAif6KoHCG1X-RlV2pjgWBd0nmEfn68OXxtL8_mMeP23r1o9k-nA_2yFOF_YwdPylvuiNudzuii0EFF1cBxqrmCAZmWyzo6lMX2VMXBLuQkkMVTR9SkHaX5P6MXS5oaX9HfP3P1KU_S5hr6mInjowFZZm7pOgPdIRGS7t6Y4_be3asJeDElBtwbQdITLNZhUHxyV0iPJh9--72WO937fb-TE2UTwE4VK_91TnzTDYPMEYOd4n0AP_b-WFnD6Z6sNT0eT415mQbmE143O_s7nScqGnRTwxgktfdDEzmaIKqvjpe5KHW55A_DTPxGdGTv0tUxzuN3Z227bbum1vvzqeP8KH7KFYCI7c9LLgRdjlbXZBG_MkWkcJPnji_EhtDYqiY93-X6I4N9-3pL-ZANH1jTmYFoyj3yJnxWfkVjzM57MHIxEucO75vmt8HHV-OhQHEXVJG4vduf3_ve4BZS_CIsuf8KqiYj0YsisKfaPTm6YwlFPfbIvg7L7x67zylqPts9ueLXHRxlyY9Ug6f7eH79baBKY7_PtvjafXj_nBvD19W_7Bef_jxH68zEkWbk3sEKJDoEhtsj0Gn2oUWCV0uw_o-2cTHyApOQ_crLDceYzNjYYwx9bRz0xYbNDnlYPJyHWu-uXA7V_TrETyK4uGdkvA8lfOD3-aYbdqZ-jmGaxUsnwD9r7_9L2w3cuE:1wWJDq:dpxv8r-dK9XWFmspAE8-KaEMEtiLFPSdAePar1FgSAw','2026-06-21 19:31:50.690509'),
('bu9oxha2t81i2ttp990iamj8obn0udyi','.eJxVjMsOgjAQAP9lz6Yphb44evcbmm1316IGEgon478bEg56nZnMGxLuW0174zVNBCP0cPllGcuT50PQA-f7osoyb-uU1ZGo0zZ1W4hf17P9G1RsFUbQEiyj5eCtK-yzaNK9C0OJXYyitZhCxYjnzIOOtnMRPRkxPUqm4B18vvCHOEs:1wTxpH:5YO6sf29_AKcehryTVgXR_izaBOVzbs1nVKfAwVFyWA','2026-06-15 08:16:47.300367'),
('f4qlfbtk5vwqyct7z9muk8v5x3sdm7yb','.eJylVstuGzkQ_BVhzoHAVzdJHXeRQw5BDj4uFwafsXcTGbDMU-B_XzQ5lGYkjwFvLoIwJLurq6ua_DXd-_rycF9P-fn-MU2HSU6flt-Cj__mIy2kf_zx-9M-Ph1fnh_Dnrbs59XT_utTyj_-mPeuAjz408N0mJTlBkXOyUiftdYymugxZit4YlrkgMIbXbzEoDhKL4yVDDlE0MkIQ6h-5tPJf8-n6fDXr-n56UeeDhOluCxNh-nL3TehGeOuIoriqsqRuWpziK6Wwsv0-ul82J9Oj6cXf3y5jrC7CsGYq8BYcBU0_Vq0wVX03LqK2SKFZtFVCNa7qou3dMqgq6pkisOw0KqxrgJH46oOnruqFUNXdSzBVZ00b3HMl7uvd-2fdVWjUa4aayhKVMJVyZhoseTAp0HybWQgOeVISrmqM6iR49tIAcrE9XGLBAhSBlfBJkV7Whmayfn45z_PxznhBkX1a9SRalZmIO9ojddijaqvasx5_O-1QEZKLYjBJWbIhZj1MQzAOvnkqglarzuEmlAhXDD8jx5QFZnKVyWdswDXVx01MWriX1BHuErEdqKdihFyL_I6I3hSleEMZmaO7vi-3Noxq5HoY0KfybqRHqYArhpFBH1Aei1ahzvTB8GOjLOoJcFFkeM6DoIk8QXAVgy_alhv0iJX36Ny8NRg0lmnD7Nl68h955Lc2zgQgAiVCV1F6Yl0IS-rwreY8YJNoB0RbnOhiokYg_jWqmXcDz5vV1VpluOReJPRXLOt7LYNLGv8F6lpNZTRO5QNcyYOESRFZlIMVo2HJk3JRgctJ_zzmGg6WYpYG-K8S_mjZpj1tjBVj9-RzDaTRr8h6N3ZgFmGge7W8qVwT-f4frcNdSWG2QJQRos7pCGMDkyrNVSQuc1KcS6hAxaUFjMnt0XOtxmyxtMvej-OynZUJrpgfDJrA7w_e5AzqqqLuDeVlTSM0cMrCg8hU0dkyR9x9JZ-tnu0vjIWjufkmz4bln20LBN0QTmpg8uIVNBufJizrtZ_-5q8vRa73g1ji8yUSig9etSN2hN2WhHCO5ZYjhWU1Pa-_0wxrUpYSJ-u0a4vksoy63wGyCgqFyo5i3Qe3m0nCDI04dtd92cnGIPBrGBc0nfR3KhFu3jbHEnNW6DZ2v8gYwdP80Ioswr_fpVvvDwkMQeWXhUjCTlxswZqwxwsGD8eJNd3y1ZVO87VjszXNm5ghU6LaKluaFmmXXTKGhrG2hL_rV9W08U7V4yFCLU0-C2kZqNwkVYjTvC3ilyqaRZle7VYbJpAYnLmCtR5DwoaPRBJUxrbRdMmwfI91FFSBdPr36__AcdehlY:1wUzpw:sE45GwcYb3d5778X3RBY83u2Gzn6c8M72iIeZ-DIZ3M','2026-06-18 04:37:44.016209'),
('sfn9vjvjuufjbyzbm1yxl8f1eug6xr8l','.eJxVjEsKwjAUAO_y1hKS16QlXbr3DCHvE1OVFpp2Jd5dCl3odmaYN6S8bzXtTdc0CYzg4PLLKPNT50PII8_3xfAyb-tE5kjMaZu5LaKv69n-DWpuFUZgJ4KFQ2Y3FNIQS-7EO-ctInbqxRJjKf1gqQQlctj3GL1Ejl7UBvh8AQg3OH0:1wUiw1:scumyRu-Vy5gyobtnlP3pUnCPACgf5yfhx_BJSega7c','2026-06-17 10:34:53.607078'),
('ud7ypx1j76mhk2asfsqdczl6fu11kj9u','.eJxVjMsOgjAQAP9lz6Yphb44evcbmm1316IGEgon478bEg56nZnMGxLuW0174zVNBCP0cPllGcuT50PQA-f7osoyb-uU1ZGo0zZ1W4hf17P9G1RsFUbQEiyj5eCtK-yzaNK9C0OJXYyitZhCxYjnzIOOtnMRPRkxPUqm4B18vvCHOEs:1wRxbE:xpdMwCMkWIgUAkP2gFXp_dVs0intj5T2E4yUZ9Omptw','2026-06-09 19:38:00.903519'),
('yyyewby4sxib379ki72wxokdsmt1m9ef','.eJxVjMsOgjAQAP9lz6Yphb44evcbmm1316IGEgon478bEg56nZnMGxLuW0174zVNBCP0cPllGcuT50PQA-f7osoyb-uU1ZGo0zZ1W4hf17P9G1RsFUbQEiyj5eCtK-yzaNK9C0OJXYyitZhCxYjnzIOOtnMRPRkxPUqm4B18vvCHOEs:1wSUpW:pMz4MKE5rqnN94fha1sFuD4XBWL6jIeaAPmjhd5rQo4','2026-06-11 07:06:58.266638'),
('zbb1cff2gzz9w3nrlsytgy483tliyr1c','.eJxVjjEOgzAMRe_iuYpIAolh7N4zRI7tFlpEJAJT1btXSAzt-t_T039Don0b0151TZPAAB4uv1smfulyAHnS8iiGy7KtUzaHYk5aza2IztfT_QuMVEcYoO0tBqcq6EljjJ6RKbD2zkoTnebgCOOdfMitDZ4c9r4JtuMuCjo8XtVJNNOaeC5VBYY7zVU_Xy4wP4w:1wWZUL:Aki2Cg3ft4RefB4V331-vavpXD-UudoDrxJE0E8JU-k','2026-06-22 12:53:57.567290'),
('zuqlu250z6kjlog0dx9i4j0msk1idqgz','.eJytVsuOGzcQ_BVhTs7CWZAcNh97zMXwIYAPuYWBweeuElsKViKCwPC_B0UOtaOV5Vd8GQijIbu6qru6P0xvfT0-vK2H_Ph2m6a7aZ5ert8FH__KO_yR_vS7-_1t3O-Oj9twi09ul38Pt7_uU373y_Lt2QUP_vAw3U2sGMqestGkYtahsMRmZWS03NrCWBExRVF0DlkyS1xZr5MoYvYlJKPV9HJ6nw8Hf58P093vH6bH_bs83U0I8fTXdDf9vb131YjCXVVk9PTx5elbfzhsD0e_O54dcFWZ2bqqZPKuKuaNq1oZ6arxSrhKJIurpbDoqiwznlnm8aUKanaVtDCuUmTBVSV0BgKmXTUx4umZd5WCsa4SV-3-Yly1lOIp1gmxq8bQjFM2j7gUhcRZrVxVSpRxVlGIG9dynjauWsYRggEGkQcMT3nA62A6DGs4AOtUTgBsnl21PAZXZ8aEq5rPylXDAGCBsbrnMqn1nTKLtJw6oaM5F9xXkqtKM5yz3Luqvcjn8Zdoc0K6UUMWCo14xJS50dyoakh3bsdvNzc3b_IuHx_9cbvfbX7Lh-N2d7954arKRYAbVvBbxCas-unmBoEA4PP0nKWSd5tjPhxbPkpwBfLz7ulV0-bTAQfROgqOpGc-ElWUzQmFJ2p1xhrFqJVgtavKE6SKJbiqk0atCI47UxCumgRq-_1rSRQTg6QqizxVT4_by8WYjNuiFUMWrYp0Vc2e8EzMVRIzG3X2RLpopL9-tXnxxh8O_-wf0-b1ruwf33cJXvnjQ37c7u4vqFYal8psoSOLCBMjH8p2qt-8fnVRNcZ4pE-4QxZCjYQIEkyrjtISYQq0E2rXqvZvo8Vaq_A9gcwQk6s6o-40KRp9cq3ZOmqbE8cNHkTRDOwy-iHENdF7-fTfpNuXK2zX8C-YGYxGe7DS7xnUz6B-gJQZjbIm6nlLf1etL20rMyrvUoYugGahtyQbxiOLgf0EYidqQgKhFMKXKO6ueeaUHN2ydkoyM54SvdHxyqLLKItR6w2DNWKVzf2_mFbb3f26VecWsAWXmYG6ZGe8N83c4Tc97GWdkhB2hCUh0LYZZCzk50ZSbm630IDbrAIxQ8cBUmkbx0jpJJMVbLSfLK1TWlsuntliXPphj2S8ngfixWIER-3GNpRW9-uEulxGWb-fa-2q9U0yaUB7DKhC85SbDgRGjFwR_rwYZJHpeaEpfT5OF1S5eFdN0GwgWfRYySozjE8WmOO6PNajUik55K4kEr4pYKAjlyWl03iXTI32kNm0PjQY4wx4Fr3bYO9nSQr4TvH2tAjkTOhPICTeMvUepzSbn1TAm6eyXK8iF2sLqFJx9Fm_XiWYTBdcZklftctwjj4NPF3fZa6N9_8lYqPaGnTl0lQcsq4x9FPWyPjF_Sh4PmQiAZyUvRpusJ5P3RlkiWLktRSzkM_aZ5G1tYnMBXfylksI9nyz-05sPcdWzNpjjentQ7q0nQ5Z9_naMXf2Ov_XWCIh9eXGN2pl-GFrZ6nTj7IVwyJOKQyis6Hay3q1qP1YdWWWAXnCgJcBuFL30si0AjYSLYszpZ9v12cW082412hkedQNSaEG42ex5uxP7EmJ3x4TqOe-qHhFD8vazM3zYmqc_czhYFnL83RHA2JFW7b4i-3XtJWxC0UqN_eGmIvjNcFJYj71jXpmDL8JhtCtRBmbTsXfi5Nh-6EcQKeIbEw4HaT9fDlZDYMw1vBvF1oRWs5qWNLXCLSQ3JrKqj6r4PXLctqM5hOirwry88VDM-YZCfh7z6779R8f_wNnrbPQ:1wSHo2:TvQq59diUQXL8Fs9omIsxthUBXDl9zJ0tJHlwfgwfc8','2026-06-10 17:12:34.376242');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `login_log`
--

DROP TABLE IF EXISTS `login_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `login_time` datetime(6) NOT NULL,
  `ip_address` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `login_log` WRITE;
/*!40000 ALTER TABLE `login_log` DISABLE KEYS */;
INSERT INTO `login_log` VALUES
(1,'shelly1','2026-06-01 07:59:04.776738','127.0.0.1','成功'),
(2,'shelly1','2026-06-01 07:59:57.050635','127.0.0.1','成功'),
(3,'shelly1','2026-06-01 08:16:40.903185','127.0.0.1','失敗'),
(4,'shelly1','2026-06-01 08:16:47.299545','127.0.0.1','成功'),
(5,'shelly1','2026-06-02 08:40:38.763507','127.0.0.1','成功'),
(6,'shelly1','2026-06-03 08:26:41.257958','127.0.0.1','成功'),
(7,'shelly1','2026-06-03 09:53:46.727104','127.0.0.1','成功'),
(8,'shelly1','2026-06-03 10:26:31.406913','127.0.0.1','成功'),
(9,'shelly1','2026-06-04 04:35:51.508993','127.0.0.1','成功'),
(10,'shelly1','2026-06-07 18:20:48.827848','127.0.0.1','成功'),
(11,'shelly1','2026-06-08 09:48:55.858142','127.0.0.1','成功'),
(12,'pig','2026-06-08 11:00:55.124114','127.0.0.1','成功'),
(13,'shelly1','2026-06-08 11:01:54.478814','127.0.0.1','成功');
/*!40000 ALTER TABLE `login_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-06-10  1:18:28
