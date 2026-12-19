DROP DATABASE IF EXISTS `media_tracker`;
CREATE DATABASE `media_tracker` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `media_tracker`;

SET FOREIGN_KEY_CHECKS = 0;


CREATE TABLE `studios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Unknown',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



LOCK TABLES `studios` WRITE;
/*!40000 ALTER TABLE `studios` DISABLE KEYS */;
INSERT INTO `studios` VALUES (1,'Studio Ghibli','Japan'),(2,'Madhouse','Japan'),(3,'Bones','Japan'),(4,'Wit Studio','Japan'),(5,'MAPPA','Japan'),(6,'CoMix Wave Films','Japan'),(7,'Kyoto Animation','Japan'),(8,'Sunrise','Japan'),(9,'Toei Animation','Japan'),(10,'Warner Bros.','USA'),(11,'Pixar','USA'),(12,'Sony Pictures Animation','USA'),(13,'ufotable','Japan'),(14,'Fortiche','France'),(15,'Pierrot','Japan');
/*!40000 ALTER TABLE `studios` ENABLE KEYS */;
UNLOCK TABLES;


CREATE TABLE `genres` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


LOCK TABLES `genres` WRITE;
/*!40000 ALTER TABLE `genres` DISABLE KEYS */;
INSERT INTO `genres` VALUES (1,'Action'),(2,'Adventure'),(3,'Drama'),(4,'Fantasy'),(8,'Mystery'),(7,'Romance'),(5,'Sci-Fi'),(6,'Thriller');
/*!40000 ALTER TABLE `genres` ENABLE KEYS */;
UNLOCK TABLES;



CREATE TABLE `titles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Anime',
  `release_year` int NOT NULL,
  `studio_id` int DEFAULT NULL,
  `episodes` int DEFAULT NULL,
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Finished',
  `added_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_titles_title_year` (`title`,`release_year`),
  KEY `fk_titles_studio` (`studio_id`),
  KEY `idx_titles_title` (`title`),
  KEY `idx_titles_year` (`release_year`),
  CONSTRAINT `fk_titles_studio` FOREIGN KEY (`studio_id`) REFERENCES `studios` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_titles_episodes` CHECK (((`episodes` is null) or (`episodes` >= 1))),
  CONSTRAINT `chk_titles_status` CHECK ((`status` in (_utf8mb4'Upcoming',_utf8mb4'Airing',_utf8mb4'Finished'))),
  CONSTRAINT `chk_titles_type` CHECK ((`type` in (_utf8mb4'Anime',_utf8mb4'Movie',_utf8mb4'Series'))),
  CONSTRAINT `chk_titles_year` CHECK ((`release_year` between 1900 and 2100))
) ENGINE=InnoDB AUTO_INCREMENT=1002 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


LOCK TABLES `titles` WRITE;
/*!40000 ALTER TABLE `titles` DISABLE KEYS */;
INSERT INTO `titles` VALUES (1,'Spirited Away','Movie',2001,1,1,'Finished','2026-12-14 15:28:41'),(2,'My Neighbor Totoro','Movie',1988,1,1,'Finished','2026-12-14 15:28:41'),(3,'Death Note','Anime',2006,2,37,'Finished','2026-12-14 15:28:41'),(4,'Fullmetal Alchemist: Brotherhood','Anime',2009,3,64,'Finished','2026-12-14 15:28:41'),(5,'Attack on Titan','Anime',2013,4,87,'Finished','2026-12-14 15:28:41'),(6,'Jujutsu Kaisen','Anime',2020,5,24,'Finished','2026-12-14 15:28:41'),(7,'Your Name','Movie',2016,6,1,'Finished','2026-12-14 15:28:41'),(8,'Violet Evergarden','Anime',2018,7,13,'Finished','2026-12-14 15:28:41'),(9,'Cowboy Bebop','Anime',1998,8,26,'Finished','2026-12-14 15:28:41'),(10,'One Piece','Anime',1999,9,NULL,'Airing','2026-12-14 15:28:41'),(11,'Inception','Movie',2010,10,1,'Finished','2026-12-14 15:28:41'),(12,'The Dark Knight','Movie',2008,10,1,'Finished','2026-12-14 15:28:41'),(13,'Coco','Movie',2017,11,1,'Finished','2026-12-14 15:28:41'),(14,'Spider-Man: Into the Spider-Verse','Movie',2018,12,1,'Finished','2026-12-14 15:28:41'),(15,'Breaking Bad','Series',2008,NULL,62,'Finished','2026-12-14 15:28:41'),(16,'Arcane','Series',2021,14,18,'Finished','2026-12-14 15:28:41'),(17,'Demon Slayer','Anime',2019,13,26,'Finished','2026-12-14 15:28:41'),(18,'Naruto','Anime',2002,15,220,'Finished','2026-12-14 15:28:41'),(19,'A Silent Voice','Movie',2016,7,1,'Finished','2026-12-14 15:28:41'),(20,'Princess Mononoke','Movie',1997,1,1,'Finished','2026-12-14 15:28:41');
/*!40000 ALTER TABLE `titles` ENABLE KEYS */;
UNLOCK TABLES;


CREATE TABLE `title_genres` (
  `title_id` int NOT NULL,
  `genre_id` int NOT NULL,
  PRIMARY KEY (`title_id`,`genre_id`),
  KEY `fk_tg_genre` (`genre_id`),
  CONSTRAINT `fk_tg_genre` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_tg_title` FOREIGN KEY (`title_id`) REFERENCES `titles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


LOCK TABLES `title_genres` WRITE;
/*!40000 ALTER TABLE `title_genres` DISABLE KEYS */;
INSERT INTO `title_genres` VALUES (4,1),(5,1),(6,1),(9,1),(10,1),(12,1),(14,1),(16,1),(17,1),(18,1),(20,1),(1,2),(2,2),(4,2),(10,2),(13,2),(18,2),(20,2),(5,3),(7,3),(8,3),(15,3),(16,3),(19,3),(1,4),(2,4),(4,4),(6,4),(7,4),(13,4),(17,4),(20,4),(9,5),(11,5),(14,5),(16,5),(3,6),(11,6),(12,6),(15,6),(7,7),(8,7),(19,7),(3,8);
/*!40000 ALTER TABLE `title_genres` ENABLE KEYS */;
UNLOCK TABLES;


CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `join_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `chk_users_status` CHECK ((`status` in (_utf8mb4'Active',_utf8mb4'Inactive')))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'lina','lina@example.com','China','2026-09-01 10:00:00','Active'),(2,'noah','noah@example.com','Korea','2026-09-04 10:00:00','Active'),(3,'sara','sara@example.com','Egypt','2026-09-07 10:00:00','Active'),(4,'youssef','youssef@example.com','Morocco','2026-09-10 10:00:00','Active'),(5,'hana','hana@example.com','Japan','2026-10-13 10:00:00','Active'),(6,'omar',NULL,'Morocco','2026-10-16 10:00:00','Inactive'),(7,'kenji','kenji@example.com','Japan','2026-10-19 10:00:00','Active'),(8,'mei','mei@example.com','China','2026-10-22 10:00:00','Active');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;


CREATE TABLE `watchlist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title_id` int NOT NULL,
  `status` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Plan to Watch',
  `rating` tinyint DEFAULT NULL,
  `episodes_watched` int NOT NULL DEFAULT '0',
  `started_date` date DEFAULT NULL,
  `finished_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wl_user_title` (`user_id`,`title_id`),
  KEY `idx_wl_title` (`title_id`),
  KEY `idx_wl_status` (`status`),
  CONSTRAINT `fk_wl_title` FOREIGN KEY (`title_id`) REFERENCES `titles` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wl_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_wl_dates` CHECK (((`finished_date` is null) or (`started_date` is null) or (`finished_date` >= `started_date`))),
  CONSTRAINT `chk_wl_eps` CHECK ((`episodes_watched` >= 0)),
  CONSTRAINT `chk_wl_rating` CHECK (((`rating` is null) or (`rating` between 1 and 10))),
  CONSTRAINT `chk_wl_rating_status` CHECK (((`rating` is null) or (`status` in (_utf8mb4'Completed',_utf8mb4'Dropped')))),
  CONSTRAINT `chk_wl_status` CHECK ((`status` in (_utf8mb4'Plan to Watch',_utf8mb4'Watching',_utf8mb4'Completed',_utf8mb4'Dropped')))
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


LOCK TABLES `watchlist` WRITE;
/*!40000 ALTER TABLE `watchlist` DISABLE KEYS */;
INSERT INTO `watchlist` VALUES (1,1,1,'Completed',10,1,'2026-09-01','2026-09-04'),(2,1,3,'Completed',9,37,'2026-09-03','2026-09-18'),(3,1,4,'Completed',10,64,'2026-09-05','2026-09-29'),(4,1,6,'Watching',NULL,12,'2026-09-07',NULL),(5,1,7,'Completed',9,1,'2026-09-09','2026-09-12'),(6,1,16,'Plan to Watch',NULL,0,NULL,NULL),(7,2,3,'Completed',8,37,'2026-09-13','2026-09-28'),(8,2,5,'Completed',9,87,'2026-09-15','2026-10-17'),(9,2,9,'Completed',9,26,'2026-09-17','2026-09-28'),(10,2,11,'Completed',8,1,'2026-09-19','2026-09-22'),(11,2,12,'Completed',10,1,'2026-09-21','2026-09-24'),(12,2,15,'Watching',NULL,30,'2026-09-23',NULL),(13,2,10,'Dropped',5,120,'2026-09-25',NULL),(14,3,1,'Completed',9,1,'2026-09-27','2026-09-30'),(15,3,2,'Completed',8,1,'2026-09-29','2026-10-02'),(16,3,8,'Completed',10,13,'2026-10-01','2026-10-08'),(17,3,13,'Completed',9,1,'2026-10-03','2026-10-06'),(18,3,19,'Completed',NULL,1,'2026-10-05','2026-10-08'),(19,3,7,'Completed',10,1,'2026-10-07','2026-10-10'),(20,3,17,'Watching',NULL,14,'2026-10-09',NULL),(21,4,4,'Completed',9,64,'2026-10-11','2026-11-04'),(22,4,5,'Dropped',6,25,'2026-10-13',NULL),(23,4,6,'Completed',8,24,'2026-10-15','2026-10-26'),(24,4,17,'Completed',8,26,'2026-10-17','2026-10-28'),(25,4,14,'Completed',9,1,'2026-10-19','2026-10-22'),(26,4,16,'Completed',10,18,'2026-10-21','2026-10-30'),(27,4,10,'Watching',NULL,250,'2026-10-23',NULL),(28,5,2,'Completed',10,1,'2026-10-25','2026-10-28'),(29,5,8,'Completed',9,13,'2026-10-27','2026-11-03'),(30,5,19,'Completed',9,1,'2026-10-29','2026-11-01'),(31,5,1,'Completed',10,1,'2026-10-31','2026-11-03'),(32,5,9,'Plan to Watch',NULL,0,NULL,NULL),(33,7,10,'Watching',NULL,700,'2026-11-04',NULL),(34,7,3,'Completed',7,37,'2026-11-06','2026-11-21'),(35,7,4,'Completed',8,64,'2026-11-08','2026-12-02'),(36,7,12,'Completed',9,1,'2026-11-10','2026-11-13'),(37,7,14,'Completed',8,1,'2026-11-12','2026-11-15'),(38,8,16,'Completed',10,18,'2026-11-14','2026-11-23'),(39,8,6,'Completed',9,24,'2026-11-16','2026-11-27'),(40,8,7,'Completed',8,1,'2026-11-18','2026-11-21'),(41,8,13,'Plan to Watch',NULL,0,NULL,NULL),(42,8,11,'Completed',9,1,'2026-11-22','2026-11-25');
/*!40000 ALTER TABLE `watchlist` ENABLE KEYS */;
UNLOCK TABLES;


SET FOREIGN_KEY_CHECKS = 1;

CREATE OR REPLACE VIEW `v_user_progress` AS select `w`.`id` AS `entry_id`,`u`.`username` AS `username`,`t`.`title` AS `title`,`t`.`type` AS `type`,`w`.`status` AS `status`,`w`.`rating` AS `rating`,`w`.`episodes_watched` AS `episodes_watched`,`t`.`episodes` AS `total_episodes` from ((`watchlist` `w` join `users` `u` on((`w`.`user_id` = `u`.`id`))) join `titles` `t` on((`w`.`title_id` = `t`.`id`)));

CREATE OR REPLACE VIEW `v_active_users` AS SELECT `id`, `username`, `email`, `country`, `status` FROM `users` WHERE `status` = 'Active' WITH CASCADED CHECK OPTION;

CREATE OR REPLACE VIEW `v_title_stats` AS select `t`.`id` AS `id`,`t`.`title` AS `title`,`t`.`type` AS `type`,`t`.`release_year` AS `release_year`,count(`w`.`id`) AS `times_listed`,count(`w`.`rating`) AS `times_rated`,round(avg(`w`.`rating`),2) AS `avg_rating` from (`titles` `t` left join `watchlist` `w` on((`w`.`title_id` = `t`.`id`))) group by `t`.`id`,`t`.`title`,`t`.`type`,`t`.`release_year`;

CREATE USER IF NOT EXISTS 'tracker_viewer'@'localhost' IDENTIFIED BY 'viewer123';
CREATE USER IF NOT EXISTS 'tracker_editor'@'localhost' IDENTIFIED BY 'editor123';

GRANT SELECT ON `media_tracker`.* TO 'tracker_viewer'@'localhost';

GRANT SELECT ON `media_tracker`.`studios` TO 'tracker_editor'@'localhost';
GRANT SELECT ON `media_tracker`.`genres` TO 'tracker_editor'@'localhost';
GRANT SELECT ON `media_tracker`.`users` TO 'tracker_editor'@'localhost';
GRANT SELECT, INSERT, UPDATE ON `media_tracker`.`titles` TO 'tracker_editor'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON `media_tracker`.`title_genres` TO 'tracker_editor'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON `media_tracker`.`watchlist` TO 'tracker_editor'@'localhost';

FLUSH PRIVILEGES;
