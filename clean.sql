-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: aws.connect.psdb.cloud    Database: oneappstage
-- ------------------------------------------------------
-- Server version	8.0.34-PlanetScale


--
--



--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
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


-- Dump completed on 2026-03-26 12:15:30
