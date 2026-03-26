-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: aws.connect.psdb.cloud    Database: oneappstage
-- ------------------------------------------------------
-- Server version	8.0.34-PlanetScale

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;

--
--


77b7f3f5-acf0-11ef-ba29-7e8151bc07ef:1-3359187,
b0c21dac-acf0-11ef-9c4d-b6cb53b4d6f8:1-1697602,
e0530b7f-a659-11ee-bc3d-76f069e6f0db:1-1535453,
e1698e61-a659-11ee-9ec2-ee7f3a188ae5:1-204865,
e3e5f7b2-f05c-11ee-8d0f-e2e3952bf941:1-1006720,
e3fbe546-f05c-11ee-9243-c2d524be646c:1-771674,
f95a2b68-ede3-11ee-9049-8a089777792e:1-4460';

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `company_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `user_email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `email_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `user_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `login_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `device` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `device_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `designation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `token_expiration` datetime DEFAULT NULL,
  `user_type` int DEFAULT NULL,
  `user_status` int DEFAULT NULL,
  `app_version` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `badge_count` int NOT NULL DEFAULT '0',
  `task_badge_count` int DEFAULT '0',
  `chat_badge_count` int DEFAULT '0',
  `last_seen` datetime DEFAULT NULL,
  `socket_id_updated_time` datetime DEFAULT NULL,
  `socket_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `online_status` tinyint(1) DEFAULT NULL,
  `list_cron` tinyint DEFAULT '1',
  `web_device_token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `mobile_no` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `status_reminder` tinyint NOT NULL DEFAULT '1',
  `user_timezone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '',
  `custom_navigation` json DEFAULT NULL,
  `user_country_code` int DEFAULT NULL,
  `uploadS3` int NOT NULL DEFAULT '0',
  `hit_status` int NOT NULL DEFAULT '0',
  `helpdesk_invite` tinyint NOT NULL DEFAULT '0' COMMENT '0 - not allow, 1 - allow',
  `mobile_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `signup_type` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `signup_method` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme` json DEFAULT NULL,
  `report_channel` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monk_token_max` int NOT NULL DEFAULT '10',
  `monk_token_used` int NOT NULL DEFAULT '10',
  `monk_token_modified_dt` datetime DEFAULT NULL,
  `monk_language` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monk_nickname` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `surge_user` int NOT NULL DEFAULT '0' COMMENT '0-Normal user,1- surge user, 2- surge admin',
  `surge_coins` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_users_1` (`company_id`,`user_status`,`user_type`),
  KEY `idx_users_2` (`user_id`,`company_id`,`user_status`,`online_status`),
  KEY `idx_users_3` (`user_id`,`user_name`,`company_id`,`user_status`,`user_type`),
  KEY `idx_users_4` (`list_cron`)
) ENGINE=InnoDB AUTO_INCREMENT=2000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-26 12:15:30
