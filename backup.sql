/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.13-MariaDB, for Linux (x86_64)
--
-- Host: interrep1.cu3w8c60orj3.us-east-1.rds.amazonaws.com    Database: 
-- ------------------------------------------------------
-- Server version	8.0.42

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `interrep1`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `interrep1` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `interrep1`;

--
-- Table structure for table `fem_game`
--

DROP TABLE IF EXISTS `fem_game`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_game` (
  `id` int NOT NULL AUTO_INCREMENT,
  `republic_home_id` int NOT NULL,
  `republic_away_id` int NOT NULL,
  `score_home` int DEFAULT NULL,
  `score_away` int DEFAULT NULL,
  `time` varchar(100) DEFAULT NULL,
  `place` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `republic_home_id` (`republic_home_id`),
  KEY `republic_away_id` (`republic_away_id`),
  CONSTRAINT `fem_game_ibfk_1` FOREIGN KEY (`republic_home_id`) REFERENCES `fem_republic` (`id`),
  CONSTRAINT `fem_game_ibfk_2` FOREIGN KEY (`republic_away_id`) REFERENCES `fem_republic` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_game`
--

LOCK TABLES `fem_game` WRITE;
/*!40000 ALTER TABLE `fem_game` DISABLE KEYS */;
/*!40000 ALTER TABLE `fem_game` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fem_market`
--

DROP TABLE IF EXISTS `fem_market`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_market` (
  `id` int NOT NULL AUTO_INCREMENT,
  `deadline` int NOT NULL,
  `open` tinyint(1) NOT NULL,
  `round` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_market`
--

LOCK TABLES `fem_market` WRITE;
/*!40000 ALTER TABLE `fem_market` DISABLE KEYS */;
INSERT INTO `fem_market` VALUES
(1,0,1,0);
/*!40000 ALTER TABLE `fem_market` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fem_player`
--

DROP TABLE IF EXISTS `fem_player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_player` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) DEFAULT NULL,
  `republic_id` int NOT NULL,
  `position` enum('Goleira','Linha') NOT NULL,
  `value` float NOT NULL,
  `benched` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `republic_id` (`republic_id`),
  CONSTRAINT `fem_player_ibfk_1` FOREIGN KEY (`republic_id`) REFERENCES `fem_republic` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_player`
--

LOCK TABLES `fem_player` WRITE;
/*!40000 ALTER TABLE `fem_player` DISABLE KEYS */;
/*!40000 ALTER TABLE `fem_player` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fem_player_points`
--

DROP TABLE IF EXISTS `fem_player_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_player_points` (
  `player_id` int NOT NULL,
  `round` int NOT NULL,
  `value` float NOT NULL,
  `points` float DEFAULT NULL,
  PRIMARY KEY (`player_id`,`round`),
  CONSTRAINT `fem_player_points_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `fem_player` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_player_points`
--

LOCK TABLES `fem_player_points` WRITE;
/*!40000 ALTER TABLE `fem_player_points` DISABLE KEYS */;
/*!40000 ALTER TABLE `fem_player_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fem_playercall`
--

DROP TABLE IF EXISTS `fem_playercall`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_playercall` (
  `player_id` int NOT NULL,
  `team_id` int NOT NULL,
  PRIMARY KEY (`player_id`,`team_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `fem_playercall_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `fem_player` (`id`),
  CONSTRAINT `fem_playercall_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `fem_team` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_playercall`
--

LOCK TABLES `fem_playercall` WRITE;
/*!40000 ALTER TABLE `fem_playercall` DISABLE KEYS */;
/*!40000 ALTER TABLE `fem_playercall` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fem_republic`
--

DROP TABLE IF EXISTS `fem_republic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_republic` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `picture` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_republic`
--

LOCK TABLES `fem_republic` WRITE;
/*!40000 ALTER TABLE `fem_republic` DISABLE KEYS */;
/*!40000 ALTER TABLE `fem_republic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fem_team`
--

DROP TABLE IF EXISTS `fem_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_team` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `fem_team_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_team`
--

LOCK TABLES `fem_team` WRITE;
/*!40000 ALTER TABLE `fem_team` DISABLE KEYS */;
INSERT INTO `fem_team` VALUES
(1,'Time de bivolt',1),
(2,'Time de lactea',2),
(3,'Time de bivolt-admin',3),
(4,'Time de Gustavo Padueli',4),
(5,'Time de Eduardo',5),
(6,'Time de Guilherme',6),
(7,'Time de Vilao',7),
(8,'Time de João Pedro Dourado Jansen Ferreira',8),
(9,'Time de Lucas Sebastian',9),
(10,'Time de Travesseiro',10),
(11,'Time de Lucas Mello Ciosaki',11),
(12,'Time de Ugieri',12),
(13,'Time de cogano',13),
(14,'Time de andré',14),
(15,'Time de Antonio',15),
(16,'Time de PacMan',16),
(17,'Time de conradoarthur20@gmail.com',17),
(18,'Time de Maria Alice Falasca',18),
(19,'Time de Diogo ',19),
(20,'Time de LucaSartori',20),
(21,'Time de tuca',21),
(22,'Time de Daty',22),
(23,'Time de Cauê ',23),
(24,'Time de Joao Fleury Pessoa Lourenço',24),
(25,'Time de Weslley Gabriel',25);
/*!40000 ALTER TABLE `fem_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fem_team_points`
--

DROP TABLE IF EXISTS `fem_team_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fem_team_points` (
  `team_id` int NOT NULL,
  `round` int NOT NULL,
  `points` float DEFAULT NULL,
  PRIMARY KEY (`team_id`,`round`),
  CONSTRAINT `fem_team_points_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `fem_team` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fem_team_points`
--

LOCK TABLES `fem_team_points` WRITE;
/*!40000 ALTER TABLE `fem_team_points` DISABLE KEYS */;
/*!40000 ALTER TABLE `fem_team_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `create_player` tinyint(1) NOT NULL,
  `modify_player` tinyint(1) NOT NULL,
  `delete_player` tinyint(1) NOT NULL,
  `create_rep` tinyint(1) NOT NULL,
  `modify_rep` tinyint(1) NOT NULL,
  `delete_rep` tinyint(1) NOT NULL,
  `toggle_market` tinyint(1) NOT NULL,
  `give_points` tinyint(1) NOT NULL,
  `create_game` tinyint(1) NOT NULL,
  `update_game` tinyint(1) NOT NULL,
  `delete_game` tinyint(1) NOT NULL,
  `admin_panel` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES
(1,'admin_full_access',1,1,1,1,1,1,1,1,1,1,1,1),
(2,'User',0,0,0,0,0,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_game`
--

DROP TABLE IF EXISTS `sa_game`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_game` (
  `id` int NOT NULL AUTO_INCREMENT,
  `republic_home_id` int NOT NULL,
  `republic_away_id` int NOT NULL,
  `score_home` int DEFAULT NULL,
  `score_away` int DEFAULT NULL,
  `time` varchar(100) DEFAULT NULL,
  `place` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `republic_home_id` (`republic_home_id`),
  KEY `republic_away_id` (`republic_away_id`),
  CONSTRAINT `sa_game_ibfk_1` FOREIGN KEY (`republic_home_id`) REFERENCES `sa_republic` (`id`),
  CONSTRAINT `sa_game_ibfk_2` FOREIGN KEY (`republic_away_id`) REFERENCES `sa_republic` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_game`
--

LOCK TABLES `sa_game` WRITE;
/*!40000 ALTER TABLE `sa_game` DISABLE KEYS */;
INSERT INTO `sa_game` VALUES
(1,23,1,5,7,'12/05/2025-  20:30','star soccer'),
(2,8,4,25,5,'12/05/2025 - 21:30','Star Soccer'),
(3,15,24,9,4,'13/05/2025 - 21:30','Star Soccer'),
(4,13,22,4,5,'14/05/2025 - 20:30','Star Soccer'),
(5,5,7,4,3,'14/05/2025 - 21:30','Star Soccer'),
(6,17,9,9,1,'15/05/2025 - 20:30','Star Soccer'),
(7,29,21,1,4,'15/05/2025 - 21:30','Star Soccer'),
(8,20,31,4,11,'19/05/2025 - 21:30','Star Soccer'),
(9,10,14,6,6,'19/05/2025 - 20:30','Star Soccer'),
(11,2,25,7,5,'20/05/2025 - 21:30','Star Soccer'),
(13,3,6,3,7,'20/05/2025 - 18:30','Star Soccer'),
(14,18,26,4,9,'21/05/2025 - 20:30','Star Soccer'),
(15,19,28,1,8,'21/05/2025 - 21:30','Star Soccer'),
(17,32,27,6,3,'22/05/2025 - 20:30','Star Soccer'),
(18,12,16,0,5,'22/05/2025 - 21:30','Star Soccer'),
(21,11,5,2,8,'26/05/2025 - 21:30','Star Soccer'),
(22,30,7,11,2,'27/05/2025 - 18:30','Star Soccer'),
(23,29,1,3,5,'27/05/2025 - 21:30','Star Soccer'),
(24,17,13,2,1,'28/05/2025 - 20:30','Star Soccer'),
(26,9,22,3,1,'29/05/2025 - 20:30','Star Soccer'),
(28,24,4,6,8,'29/05/2025 - 21:30','Star Soccer'),
(29,27,18,19,3,'02/06/2025 - 20:30','Star Soccer'),
(30,16,10,5,3,'02/06/2025 - 21:30','Star Soccer'),
(31,32,26,7,2,'03/06/2025 - 21:30','Star Soccer'),
(32,19,31,6,8,'04/06/2025 - 19:30','Star Soccer'),
(33,2,6,6,7,'04/06/2025 - 20:30','Star Soccer'),
(35,28,20,9,4,'05/06/2025 - 21:30','Star Soccer'),
(36,9,13,4,5,'09/06/2025 - 20:30','Star Soccer'),
(37,24,8,6,6,'09/06/2025 - 21:30','Star Soccer'),
(38,4,15,5,8,'10/06/2025 - 21:30','Star Soccer'),
(41,11,7,5,2,'17/06/2025','Star Soccer'),
(42,17,22,11,5,'16/06/2025','Star Soccer'),
(43,21,23,3,4,'11/06/2025 - 21:15','Star Soccer'),
(44,5,30,3,3,'12/06/2025 - 20:30','Star Soccer'),
(45,25,3,15,1,'12/06/2025 - 21:30','Star Soccer'),
(46,28,31,5,4,'23/06/2025 - 20:30','Star Soccer'),
(47,19,20,5,8,'23/06/2025 - 21:30','Star Soccer'),
(48,25,6,12,3,'24/06/2025 - 21:30','Star Soccer'),
(49,2,3,9,3,'25/06/2025 - 19:00','Star Soccer'),
(50,18,32,3,16,'25/06/2025 - 20:15','Star Soccer'),
(51,27,26,0,5,'26/06/2025 - 20:30','Star Soccer'),
(52,14,16,4,3,'30/06/2025 - 21:30','Star Soccer'),
(53,10,12,14,2,'30/06/2025 - 21:30','Star Soccer'),
(54,1,21,1,16,'01/07/2025 - 21:30','Star Soccer'),
(55,15,8,12,4,'02/07/2025 - 20:15','Star Soccer'),
(56,29,23,0,3,'03/07/2025 - 20:30','Star Soccer');
/*!40000 ALTER TABLE `sa_game` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_market`
--

DROP TABLE IF EXISTS `sa_market`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_market` (
  `id` int NOT NULL AUTO_INCREMENT,
  `deadline` int NOT NULL,
  `open` tinyint(1) NOT NULL,
  `round` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_market`
--

LOCK TABLES `sa_market` WRITE;
/*!40000 ALTER TABLE `sa_market` DISABLE KEYS */;
INSERT INTO `sa_market` VALUES
(1,1753634400,0,4);
/*!40000 ALTER TABLE `sa_market` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_player`
--

DROP TABLE IF EXISTS `sa_player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_player` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) DEFAULT NULL,
  `republic_id` int NOT NULL,
  `position` enum('Goleiro','Linha') NOT NULL,
  `value` float NOT NULL,
  `benched` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `republic_id` (`republic_id`),
  CONSTRAINT `sa_player_ibfk_1` FOREIGN KEY (`republic_id`) REFERENCES `sa_republic` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=527 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_player`
--

LOCK TABLES `sa_player` WRITE;
/*!40000 ALTER TABLE `sa_player` DISABLE KEYS */;
INSERT INTO `sa_player` VALUES
(1,'Bruno (Arraia)',1,'Goleiro',8.86367,0),
(2,'Lucas (Lucão)',1,'Linha',8.54,0),
(3,'Davi (Alfinete)',1,'Linha',11.0963,0),
(4,'João (Sapuca)',1,'Linha',9.067,0),
(5,'Guilherme (Linguado)',1,'Linha',10.8985,0),
(6,'Victor (Manjuba)',1,'Linha',7.75,0),
(7,'Fernando (Pelado)',1,'Linha',9.64164,0),
(8,'César (Mocho)',1,'Goleiro',10,0),
(9,'gabriel (Mike Baguncinha)',1,'Linha',10,0),
(10,'Gabriel (Blackout)',1,'Linha',9,0),
(11,'João (Mãozinha)',1,'Goleiro',10,0),
(12,'Júlio (Incapaz)',1,'Goleiro',10,0),
(13,'Pedro (Bolão)',2,'Goleiro',9.19552,0),
(14,'Diego (Soquete)',2,'Linha',11.5954,0),
(16,'Gabriel (Fly)',2,'Linha',10,0),
(17,'Aruan (Tuê)',2,'Linha',9.87383,0),
(18,'João Pedro (Braço)',2,'Linha',9,0),
(19,'Jhonatas (Jeca)',2,'Linha',8.61093,0),
(20,'Otávio (Soka)',2,'Linha',6.08379,0),
(21,'João Pedro (Bença)',2,'Linha',10,0),
(22,'Gianluca (MM)',2,'Linha',10,0),
(23,'Diogo (Doze)',2,'Linha',10,0),
(24,'Gabriel (Big)',2,'Linha',11.6609,0),
(25,'Diogo (Network)',2,'Linha',10,0),
(26,'Jhonny (Fofoca)',2,'Linha',7.34759,0),
(27,'Caio (Diboka)',2,'Linha',10,0),
(28,'Enzo (Biruta)',2,'Linha',10,0),
(29,'Matheus (Chico Bacon)',2,'Linha',10,0),
(30,'Pedro (Mega)',3,'Goleiro',8.4675,0),
(31,'Gabriel (Lombriga)',3,'Linha',11.0425,0),
(32,'Nicholas (Ultrassom)',3,'Linha',7.43389,0),
(33,'Tomas (Skiva)',3,'Linha',10,0),
(34,'Pedro (Crazy)',3,'Linha',7.73075,0),
(35,'Daniel (Mão)',3,'Linha',6.63284,0),
(36,'Igor (Impostor)',3,'Linha',10,0),
(37,'Wendel (Vilão)',3,'Linha',10,0),
(38,'Rafael (Tikinho)',3,'Linha',8.97364,0),
(39,'Eduardo (Tiradentes)',3,'Linha',6.46239,0),
(40,'Giovanni (S1)',3,'Linha',8.42458,0),
(41,'Victor (Wizi)',3,'Linha',10,0),
(42,'Joao Guilherme (Jontex)',3,'Linha',10,0),
(43,'Philliph (Sequela)',3,'Linha',10,0),
(44,'Luis (Chase)',4,'Goleiro',7.55,0),
(45,'Matheus (Braidotti)',4,'Linha',11.835,0),
(46,'Joesley (Annabelle)',4,'Linha',7.63759,0),
(47,'Lucas (Bololo)',4,'Linha',6.72,0),
(48,'Marco (Filho)',4,'Linha',10,0),
(49,'João (Furioso)',4,'Linha',10,0),
(50,'Gabriel (Golden)',4,'Linha',11.7805,0),
(51,'João (James Bond)',4,'Linha',8.39506,0),
(52,'Janiel (Jan)',4,'Linha',10,0),
(53,'João (JJ)',4,'Linha',10,0),
(54,'Giovanni (Kuririn)',4,'Linha',10,0),
(55,'Fabiano (Kuritinha)',4,'Linha',10,0),
(56,'Raúl (Pistolinha)',4,'Linha',10,0),
(57,'Gabriel (Porra Nenhuma)',4,'Linha',10,0),
(58,'Carlos (Calcinha)',4,'Linha',10,0),
(59,'Eduardo (Bocudo)',4,'Linha',8.2,0),
(60,'Kaio (Sherlock Holmes)',4,'Linha',6,0),
(61,'Luiz (Kink)',4,'Linha',10,0),
(62,'Richard (Mineirin)',4,'Linha',7.95,0),
(63,'Pedro (Budista)',4,'Linha',10,0),
(64,'Davi ( Cascão)',5,'Goleiro',7.85173,0),
(65,'Luis (felas)',5,'Linha',8.84929,0),
(66,'Nicolas (Tenda)',5,'Linha',9.38009,0),
(67,'Flavio (Kuduro)',5,'Linha',10,0),
(68,'Leonardo ( Pescador)',5,'Linha',8.01501,0),
(70,'Leopoldo (Poldo)',5,'Linha',7.91393,0),
(71,'Gustavo (Nudes)',5,'Linha',7.4542,0),
(72,'Henry (Cebolinha)',5,'Linha',8.8,0),
(73,'Gabriel (Mítico)',5,'Linha',9,0),
(74,'Felipe (Aquiles)',5,'Linha',10,0),
(75,'Diego (Confia)',5,'Linha',7.08366,0),
(76,'Bruno (Casquinha )',5,'Linha',10,0),
(77,'João (Pacu)',5,'Linha',10,0),
(78,'Guilherme (Poy)',5,'Linha',10,0),
(79,'Felipe (Slow)',6,'Goleiro',9.025,0),
(80,'Guilherme',6,'Linha',9.9725,0),
(81,'Yuri (Bola1)',6,'Linha',8.71039,0),
(82,'Diogo Yudi (Eme)',6,'Linha',8.66,0),
(83,'Marcos (Fraco)',6,'Linha',10,0),
(84,'Eduardo (Garupa)',6,'Linha',11.4243,0),
(85,'Luca (Tigela)',6,'Linha',10.5371,0),
(86,'Luan (Oreia)',6,'Linha',8.6,0),
(87,'Guilherme (Rena)',6,'Linha',10,0),
(88,'Lucas (Sacola)',6,'Linha',10,0),
(89,'Gustavo (Pinga)',6,'Linha',10,0),
(90,'Luiz Augusto (B1)',6,'Linha',10,0),
(91,'Otavio (B2)',6,'Linha',10,0),
(92,'Thomaz (B3)',6,'Linha',10,0),
(93,'Lucas (B5)',6,'Linha',10,0),
(94,'Gabriel (B8)',6,'Linha',7.9428,0),
(95,'Guilherme (B9)',6,'Linha',10,0),
(96,'Guilherme (B10)',6,'Linha',8.85204,0),
(97,'Nicolas (Calcinha/Didi)',6,'Linha',10,0),
(98,'Matheus (Prego)',7,'Goleiro',6.46448,0),
(99,'Emanuel (Cartolina)',7,'Linha',10,0),
(100,'Caio (Clark Quente)',7,'Linha',8.35375,0),
(101,'Alejo (Tchetcheno)',7,'Linha',7.96444,0),
(102,'Joao Vitor (Tito)',7,'Linha',8.6285,0),
(103,'Fabio (Fabroxa)',7,'Linha',10,0),
(104,'Andre (Candiru)',7,'Linha',10,0),
(105,'Matheus (Caçula)',7,'Linha',7.00525,0),
(106,'Henrique (Puro Osso)',7,'Linha',10,0),
(107,'Luan (Xixo Xalxixa)',7,'Linha',10,0),
(108,'MIguel (Micareta)',7,'Linha',10,0),
(109,'Pedro Henrique (Dominic Torresmo)',7,'Linha',10,0),
(110,'Joao Otavio (Billy)',7,'Linha',10,0),
(111,'Lucas (Prensado)',7,'Linha',10,0),
(112,'Matheus (Pinico)',7,'Linha',10,0),
(113,'Rafael (Braia O\'corno)',7,'Linha',8.464,0),
(114,'Victor (Suco de Frutas)',7,'Linha',10.195,0),
(115,'Rodrigo (IM12)',7,'Linha',10,0),
(116,'Paulo (Bandeirinha)',7,'Linha',10,0),
(117,'Guilherme (Bosque)',7,'Linha',10,0),
(118,'Luis Felipe (B6)',8,'Goleiro',6.98,0),
(119,'Antonio (Tintim)',8,'Linha',14.6548,0),
(120,'Arthur (Jupiter)',8,'Linha',4.73373,0),
(121,'Gabriel (Pinicco)',8,'Linha',9.59156,0),
(122,'Sylvio (Firmino)',8,'Linha',8.21078,0),
(123,'Kaua (Dilema)',8,'Linha',7.16075,0),
(124,'Eduardo (DJ Linguiça)',8,'Linha',7.21719,0),
(125,'Bruno (DiPiru)',8,'Linha',10,0),
(126,'Lincoln (Rita)',8,'Linha',10,0),
(127,'Gabriel Jun (Nemo)',8,'Linha',10,0),
(128,'João Henrique (Garibaldo)',8,'Linha',10,0),
(129,'Guilherme (B8)',8,'Linha',10,0),
(130,'Miguel (B9)',8,'Linha',10,0),
(131,'Guilherme (Bariri)',9,'Goleiro',6.03773,0),
(132,'Vinicius (Vini)',9,'Linha',10,0),
(134,'Gabriel (Bixão)',9,'Linha',7.8134,0),
(135,'Lucas (Mori)',9,'Linha',8.44995,0),
(136,'Erick',9,'Linha',11.0367,0),
(137,'Leonardo Mateus (Gricki)',9,'Linha',10.465,0),
(138,'João Victor (Jão)',9,'Linha',8.8,0),
(139,'Luan Vinicius (Título)',9,'Linha',8.15648,0),
(140,'Carlos Henrique (Kaká)',9,'Linha',9.27294,0),
(141,'Lucas (Pocotó)',9,'Linha',10,0),
(143,'Bruno (Perigo)',10,'Goleiro',7.71325,0),
(144,'Gabriel (Thorff)',10,'Linha',9.81625,0),
(145,'Guilherme (Hulk)',10,'Linha',8.2826,0),
(146,'Luca (Skype)',10,'Linha',10.7735,0),
(147,'Bruno (Tols)',10,'Linha',8.429,0),
(148,'Samuel (Gump)',10,'Linha',10,0),
(149,'Arthur (Tuca)',10,'Linha',12.0711,0),
(150,'Gustavo (Berits)',10,'Linha',10,0),
(151,'Marco (Fake)',10,'Linha',8.6098,0),
(152,'Giovani (Forget)',10,'Linha',7.51675,0),
(153,'Enrico (Bond)',10,'Linha',10,0),
(154,'Gustavo (Picles)',10,'Linha',10.4209,0),
(155,'Igor (Ben)',10,'Linha',10,0),
(156,'Carlos (Chade)',10,'Linha',9.5,0),
(157,'Leandro (Tassu)',10,'Linha',10,0),
(158,'Rafael (Luan Melancia)',10,'Linha',11.9246,0),
(159,'Hideki (Máfia)',10,'Linha',10,0),
(160,'Caio (Steve Rogers)',10,'Linha',9,0),
(161,'João (Sharpei)',10,'Linha',10,0),
(162,'Felipe (Anakin)',10,'Linha',10,0),
(163,'Filipe (Grafite)',11,'Goleiro',9.32445,0),
(164,'Felipe (Felipe)',11,'Linha',10,0),
(165,'Bruno (Tilixo)',11,'Linha',10,0),
(166,'Vinicius (Descomplica)',11,'Linha',10,0),
(167,'Heitor (Banheta Eats)',11,'Linha',10,0),
(168,'Matheus (Danadinho)',11,'Linha',9.10087,0),
(169,'Felipe (Kamasutra)',11,'Linha',8.98315,0),
(170,'Marcus (Van Gogh)',11,'Linha',7.835,0),
(171,'Acácio (Mercúrio)',11,'Linha',10,0),
(172,'Guilherme (Bensoa)',11,'Linha',6.833,0),
(173,'Lucas (Jumento)',11,'Linha',10,0),
(174,'Yuri (Harry Porra)',11,'Linha',10,0),
(175,'Heitor (Pecuária)',11,'Linha',10.405,0),
(176,'André (Amigão)',11,'Linha',9,0),
(177,'Morrysalbert (Shaco)',11,'Linha',8.47597,0),
(178,'Ugieri (Rogerinho)',11,'Linha',8.82256,0),
(179,'Lucca (Shefa)',11,'Linha',10,0),
(180,'Felipe (Galeguinho)',11,'Linha',10,0),
(181,'Lucas (Compromisso)',11,'Linha',10,0),
(182,'Leonardo (Virgínia)',11,'Linha',10,0),
(183,'Gabriel (Cremoso)',12,'Goleiro',7.25,0),
(184,'Luis Felipe (Luis)',12,'Linha',8.64765,0),
(185,'Daniel (Neto)',12,'Linha',8.62284,0),
(186,'Eduardo (C1)',12,'Linha',7.83875,0),
(187,'Igor (C2)',12,'Linha',9.1498,0),
(188,'Silvio (Kiko)',12,'Linha',6.00887,0),
(189,'Pedro (Dug)',12,'Linha',9,0),
(190,'Vinicius (Bettina)',12,'Linha',6.85531,0),
(191,'Felipe (SAC)',12,'Linha',10,0),
(192,'Arthur (Sapo)',12,'Linha',10,0),
(193,'Marcelo (Pejô)',12,'Linha',10,0),
(194,'Daniel (Coragem)',12,'Linha',10,0),
(195,'Eduardo (Nhé)',12,'Linha',10,0),
(196,'Hendrios (Patati)',13,'Goleiro',7.53549,0),
(197,'Igor (Jaca)',13,'Linha',10.2516,0),
(198,'Diego (CJ)',13,'Linha',9.76639,0),
(199,'Pedro (Recruta)',13,'Linha',8.42656,0),
(200,'Vinicius (Italac)',13,'Linha',8.75,0),
(201,'Pedro (Costela)',13,'Linha',8.30309,0),
(202,'Edson (Eddie)',13,'Linha',8.75,0),
(203,'Murilo (Murilove)',13,'Linha',9,0),
(204,'Gustavo (Linguini)',13,'Linha',9.9305,0),
(205,'Arthur (Uva)',13,'Linha',10,0),
(206,'Luan (Tesouro)',13,'Linha',10,0),
(207,'Luis (Belo)',13,'Linha',10,0),
(208,'Lucas (Anvisa)',13,'Linha',10,0),
(209,'Pedro (Ligeirinho)',13,'Linha',10,0),
(210,'Pedro (T8)',13,'Linha',10,0),
(211,'João (Bitelo)',13,'Linha',10,0),
(212,'Luca (Tin tin)',13,'Linha',10.1,0),
(213,'Carlos (Mike Maluco)',13,'Linha',10,0),
(214,'Frederico (Fred)',13,'Linha',7.24251,0),
(216,'Iago (Shakespirito)',14,'Goleiro',11.6034,0),
(217,'Rafael (Beiço)',14,'Linha',10.7624,0),
(218,'Victor (Chorriso)',14,'Linha',8.46428,0),
(219,'André (Sucão)',14,'Linha',10.3914,0),
(220,'Marlon (Dadinho )',14,'Linha',10,0),
(221,'Joao (Pepe)',14,'Linha',8.6,0),
(222,'Breno (Tako)',14,'Linha',10,0),
(223,'Joao (Bapi)',14,'Linha',7.93929,0),
(224,'Henrique (Tuca)',14,'Linha',10,0),
(225,'Miguel (Besbe)',14,'Linha',10,0),
(226,'Joao (Richard)',14,'Linha',10,0),
(227,'André (Tapado)',14,'Linha',6.48222,0),
(228,'Nicolas (Parede)',14,'Linha',9.61955,0),
(229,'Lucas (Sabo)',14,'Linha',10,0),
(230,'Giovane (Kleber)',14,'Linha',10,0),
(231,'Lucas (Alam)',14,'Linha',10,0),
(232,'Eduardo (Tóris)',14,'Linha',10,0),
(233,'Caio (Kevin)',14,'Linha',10,0),
(234,'Luan (Glup)',14,'Linha',8.14489,0),
(235,'Diego (Bolim)',14,'Linha',10,0),
(237,'Fabio (Biula)',15,'Goleiro',7.63772,0),
(238,'Vinicius (Diferente)',15,'Linha',10,0),
(239,'Luiz (Diferente)',15,'Linha',10,0),
(240,'Pedro (PQD)',15,'Linha',8.06142,0),
(241,'Henrique (Kafé)',15,'Linha',9,0),
(242,'Leo (C3)',15,'Linha',8.39844,0),
(243,'Pablo (Zezé)',15,'Linha',8.23188,0),
(244,'Theo (Marmola)',15,'Linha',9.85,0),
(245,'Raphael (Var)',15,'Linha',7.7085,0),
(246,'Eduardo (Kenny)',15,'Linha',10,0),
(247,'Vinicius (Larry)',15,'Linha',8.05606,0),
(248,'Luiz (Peludo)',15,'Linha',12.0869,0),
(249,'José Guilherme (Smilinguido)',16,'Goleiro',8.33446,0),
(250,'Diego (Nunca)',16,'Linha',8.54691,0),
(251,'Leandro (Disfarce)',16,'Linha',10,0),
(252,'Nicolas (Perere)',16,'Linha',7.95543,0),
(253,'Lucas (Dora)',16,'Linha',10,0),
(254,'João (Abatido)',16,'Linha',8.64052,0),
(255,'Tomás (Fajuto)',16,'Linha',10,0),
(256,'Mateus (Dada)',16,'Linha',8.67178,0),
(257,'Bruno (Larva)',16,'Linha',8.31633,0),
(258,'Fabrício (Ryan)',16,'Linha',10,0),
(259,'Leonardo (Pototó)',16,'Linha',8.54465,0),
(260,'Gustavo (WhatsApp)',16,'Linha',10,0),
(261,'Artur (Chamyto)',16,'Linha',8.74877,0),
(262,'Arthur (Chico Bento)',16,'Linha',10,0),
(263,'Enzo (Walter White)',16,'Linha',10,0),
(264,'Vitor (Couvert)',16,'Linha',9,0),
(265,'Alonzo (Ken)',16,'Linha',10,0),
(267,'Matheus (Joshua)',16,'Linha',8.92135,0),
(269,'Danilo (Daleste)',17,'Linha',9.26261,0),
(270,'Favali (Favela)',17,'Goleiro',10.4737,0),
(271,'Pedro (Tico)',17,'Linha',9.04247,0),
(272,'Gabriel (Dealer)',17,'Linha',10,0),
(273,'Lucas (Spam)',17,'Linha',8.13165,0),
(274,'Leonardo (Scooby)',17,'Linha',11.8785,0),
(275,'Pedro (Larápio)',17,'Linha',7.86158,0),
(276,'Leonardo (Chapéu)',17,'Linha',8.45,0),
(277,'Patrick (Yahoo)',17,'Linha',10,0),
(278,'João (Shifu)',17,'Linha',7.775,0),
(279,'Rafael (Tixa)',17,'Linha',8.3499,0),
(280,'Francisco (Malaria)',17,'Linha',10,0),
(281,'Josué (Mendonguinho)',17,'Linha',10,0),
(282,'Davi (Fleuma)',17,'Linha',10,0),
(283,'Gabriel (CBJr)',17,'Linha',10,0),
(284,'André (Leoncio)',17,'Linha',10,0),
(285,'Hugo (Baxola)',18,'Goleiro',6.3175,0),
(286,'Gustavo (VG)',18,'Linha',10,0),
(287,'Matheus (Lalo)',18,'Linha',6.56665,0),
(288,'João (Tangassi)',18,'Linha',7.33986,0),
(289,'Luigi (Sedex)',18,'Linha',7.85482,0),
(290,'Gabriel (Pedra)',18,'Linha',10,0),
(291,'Níckolas (V6)',18,'Linha',9.85,0),
(292,'Pedro (Avenida)',18,'Linha',7.44977,0),
(293,'Paulo (PM)',18,'Linha',10,0),
(294,'Brunno (Brunnooo)',18,'Linha',6,0),
(295,'Francisco (Zé)',18,'Linha',10,0),
(296,'Alexandre (Ale)',18,'Linha',10,0),
(297,'Guilherme (Bruce)',18,'Linha',8.6,0),
(298,'Yuri (V8)',18,'Linha',4.85,0),
(299,'Rafael (V5)',18,'Linha',10,0),
(300,'Lucca (Scofield)',19,'Goleiro',7.9825,0),
(301,'Leonardo (Rui)',19,'Linha',10.1049,0),
(302,'João (Bume)',19,'Linha',8.14727,0),
(303,'Gabriel (Panco)',19,'Linha',7.46,0),
(304,'Lucas (Tomtom)',19,'Linha',9.19538,0),
(305,'Nicolas (Carminha)',19,'Linha',10.9306,0),
(306,'Felipe (Sergin)',19,'Linha',10,0),
(307,'Lucas (Vasco)',19,'Linha',10,0),
(308,'Caio (Coceirinha)',19,'Linha',8.315,0),
(309,'Matheus (Testa)',19,'Linha',10,0),
(310,'André (Babu)',19,'Linha',10,0),
(311,'Flávio (Flavin)',19,'Linha',10,0),
(312,'João (Latino)',19,'Linha',8.576,0),
(313,'Lucas (Dellay)',19,'Linha',8.525,0),
(314,'Guilherme (2D)',19,'Linha',10,0),
(315,'Alexandre (Julian)',19,'Linha',10,0),
(316,'Eric (Reboco)',19,'Linha',10,0),
(317,'Pedro (Bebezão)',19,'Linha',10,0),
(318,'Gustavo (Pavio)',19,'Linha',10,0),
(319,'João (Slim)',19,'Linha',10,0),
(320,'Lucas (LL)',20,'Goleiro',6.39375,0),
(321,'João (Denardi)',20,'Linha',7.3322,0),
(322,'Fernan (PA)',20,'Linha',7.21211,0),
(323,'Felipe (Tonyboy)',20,'Linha',8.94788,0),
(324,'Bruno (Maike)',20,'Linha',8.8,0),
(325,'Vinícius (Tilápio)',20,'Linha',10,0),
(326,'Humberto (Dimi Neutro)',20,'Linha',10,0),
(327,'Lucas (Fuga)',20,'Linha',10.4332,0),
(328,'Lucas (Buma)',20,'Linha',10,0),
(329,'Pedro (Campari)',20,'Linha',10,0),
(330,'Luiz (Meia Fase)',20,'Linha',10,0),
(331,'Pedro Vinícius (Miltinho)',20,'Linha',10,0),
(332,'Gabriel (Promessa)',20,'Linha',10,0),
(333,'Gabriel (Menor)',20,'Linha',10,0),
(334,'Daniel Ricardo (D4)',21,'Goleiro',8.78461,0),
(335,'Felipe (Jacaré)',21,'Linha',9.86539,0),
(336,'Lucas (Lektrek)',21,'Linha',8.50567,0),
(337,'Gustavo (Zé Costa)',21,'Linha',8.22277,0),
(338,'João (Tanquinho)',21,'Linha',8.8,0),
(339,'José Leonardo (Jab)',21,'Linha',10,0),
(340,'José Pedro (Rodapé)',21,'Linha',8.76125,0),
(341,'Luiz Henrique (B4)',21,'Linha',8.89682,0),
(342,'Marcelo (Sossi)',21,'Linha',8.23014,0),
(343,'Otávio (Valdo)',21,'Linha',7.4273,0),
(344,'André (Amante)',21,'Linha',10.1381,0),
(345,'Alvino (Choco)',21,'Linha',7.92652,0),
(346,'Alex (Baguete)',22,'Goleiro',7.17838,0),
(347,'Allan (Medusa)',22,'Linha',10,0),
(348,'Victor (Medina)',22,'Linha',8.32481,0),
(349,'Felipe (Daleste)',22,'Linha',10,0),
(350,'Arthur (Sherk)',22,'Linha',10,0),
(351,'Bruno (Dimitri)',22,'Linha',7.72803,0),
(352,'João Arthur (Quase)',22,'Linha',10,0),
(353,'Rafael (Submarino)',22,'Linha',10,0),
(354,'Miguel (Bing)',22,'Linha',8.725,0),
(355,'Pedro (Woddy)',22,'Linha',10,0),
(356,'Kayo (Limite)',22,'Linha',8.4,0),
(357,'Gabriel (Julien)',22,'Linha',9.21726,0),
(358,'Pedro (Crébito)',22,'Linha',10,0),
(359,'Erik (Eva)',22,'Linha',10,0),
(360,'Arthur (Amilton)',22,'Linha',10.1516,0),
(361,'Nícolas (Geraldo)',22,'Linha',10,0),
(362,'Diego (Diegonha)',23,'Goleiro',9.14969,0),
(363,'Lucas (LK)',23,'Linha',10.5636,0),
(364,'Lucas (SAMARA)',23,'Linha',8.75,0),
(365,'Arthur (Pestinha)',23,'Linha',8.75,0),
(366,'Cainã (Cacique)',23,'Linha',8.6,0),
(367,'João (Dima)',23,'Linha',9.12922,0),
(368,'Thiago (Finch)',23,'Linha',10,0),
(369,'Gabriel (Dauma)',23,'Linha',10.4383,0),
(370,'Yuri (Stivi/PM)',23,'Linha',10,0),
(371,'Ryan (Bet)',23,'Linha',10,0),
(372,'Felippe (Zana)',23,'Linha',8.13847,0),
(373,'Ítallo',23,'Linha',10,0),
(374,'Pablo (Yamal)',23,'Linha',9.49899,0),
(375,'William (Stralo)',23,'Linha',10,0),
(376,'Vittorio (Hari)',23,'Linha',9,0),
(377,'Giovanni (Monza)',23,'Linha',10,0),
(378,'Marcus (GBR)',23,'Linha',10,0),
(379,'Kaio (Galvão)',24,'Goleiro',7.73306,0),
(380,'Henrique (Quack)',24,'Linha',9.9413,0),
(381,'Vitor (Desisto)',24,'Linha',9.659,0),
(382,'Evaristo Whisky',24,'Linha',6.672,0),
(383,'Kennay (B12)',25,'Goleiro',8.81656,0),
(384,'Ygor (Petan)',25,'Linha',15.4121,0),
(385,'Pedro (Gorba)',25,'Linha',10,0),
(386,'Rodrigo (Valdemar)',25,'Linha',8.78375,0),
(387,'Gustavo (Jênio)',25,'Linha',10,0),
(388,'Vitor (Macio)',25,'Linha',10,0),
(389,'Eduardo (Quiabo)',25,'Linha',12.4292,0),
(390,'Ulisses (Geleia)',25,'Linha',12.1456,0),
(391,'Victor (Edna)',25,'Linha',9,0),
(392,'Giuliano (Emoção)',25,'Linha',10,0),
(393,'Nicolas (Créu)',25,'Linha',10,0),
(394,'Cauã (Piupiu)',25,'Linha',8.83115,0),
(395,'José (Serjão)',25,'Linha',10,0),
(396,'José (Tacamãe)',25,'Linha',9.14492,0),
(397,'Felipe (Squeezy)',25,'Linha',10,0),
(398,'Guilherme (Fofura)',25,'Linha',10,0),
(399,'Charles (Fahur)',26,'Goleiro',10,0),
(400,'Pedro (Joia)',26,'Linha',7.0985,0),
(401,'Luca (Fisk)',26,'Linha',7.34125,0),
(402,'Natan (Zika)',26,'Linha',6.32037,0),
(403,'Joao Pedro (Matue)',26,'Linha',8.73875,0),
(404,'Rafael (Alexa)',26,'Linha',6.19976,0),
(405,'Felipe (Fresco)',26,'Linha',10,0),
(406,'Luca (Sakada)',26,'Linha',8.5875,0),
(407,'Tiago (Contra)',26,'Linha',8.8,0),
(408,'Guilherme (Ronaldo)',26,'Linha',9.55465,0),
(409,'Pedro (V13)',26,'Linha',7.72066,0),
(410,'Pedro (V4)',26,'Linha',8.615,0),
(411,'Gabriel (Patinhas)',26,'Linha',10,0),
(412,'Luca (Gru)',27,'Goleiro',9.61583,0),
(413,'Paulo (PN)',27,'Linha',9.73065,0),
(414,'Caio (Boquinha)',27,'Linha',9.93148,0),
(415,'Heitor (Bambu)',27,'Linha',11.2825,0),
(416,'Gustavo (Xavier)',27,'Linha',8.54635,0),
(417,'Caue (Remix)',27,'Linha',8.95063,0),
(418,'Victor (Moises)',27,'Linha',8.55,0),
(419,'David  (Moreira)',27,'Linha',8.8,0),
(420,'Murilo (Jundiá)',27,'Linha',8.5706,0),
(421,'Gabriel (Soluço)',27,'Linha',9.1815,0),
(422,'Beto (Benja)',27,'Linha',10,0),
(423,'Beto (Benja)',27,'Linha',10,0),
(424,'Beto (Benja)',27,'Linha',10,0),
(425,'Lucas (Iberê)',27,'Linha',11.29,0),
(426,'Bernardo (Bahia)',27,'Linha',10,0),
(427,'Matheus (Censo)',27,'Linha',10,0),
(428,'Marcos (Pequeno)',27,'Linha',10,0),
(429,'Arthur (Carol)',28,'Goleiro',8.03026,0),
(430,'Pedro  (Cimatti)',28,'Linha',10.9507,0),
(431,'João (Rene)',28,'Linha',11.554,0),
(432,'Vitor (Wally)',28,'Linha',8.89017,0),
(433,'Marcelo (Livinho)',28,'Linha',9.43192,0),
(434,'Francisco (Bob)',28,'Linha',10,0),
(435,'João (Peixo)',28,'Linha',10,0),
(436,'Pedro (Cuca)',28,'Linha',10,0),
(437,'Henrique (Tina)',28,'Linha',10,0),
(438,'Felipe (Sully)',28,'Linha',6.93767,0),
(439,'Yago (Contra)',28,'Linha',10,0),
(440,'Gustavo (Gigul)',28,'Linha',10,0),
(441,'Leonardo (Cruel)',28,'Linha',10.5864,0),
(442,'João (Kekel)',28,'Linha',9,0),
(443,'Cauê (Gibi)',28,'Linha',8.31883,0),
(444,'Kauan (Fly)',28,'Linha',8.1843,0),
(445,'Felipe  (Casao)',28,'Linha',10,0),
(446,'Lucas (Diguinho)',29,'Goleiro',7.8875,0),
(447,'Marcelo (Rapunzel)',29,'Linha',9.71633,0),
(448,'Felipe (Luke)',29,'Linha',9.80206,0),
(449,'Guilherme (Iogurt)',29,'Linha',8.07052,0),
(450,'Luiz (Doria)',29,'Linha',10,0),
(451,'Luan (Selinho)',29,'Linha',10,0),
(452,'Gustavo (Swing)',29,'Linha',7.5,0),
(453,'Thiago (Tortuguito)',29,'Linha',9.05,0),
(454,'Nathan (Tony Sterco)',29,'Linha',10,0),
(455,'João (Maiso)',29,'Linha',6.20825,0),
(456,'Lucas (Jimmy)',29,'Linha',10,0),
(457,'Daniel (Demervaldo)',29,'Linha',10,0),
(458,'Cauã (Mica)',29,'Linha',10,0),
(459,'José (Urucubaca)',29,'Linha',10,0),
(460,'José (B8)',29,'Linha',10,0),
(461,'Murilo (B10)',29,'Linha',10,0),
(462,'Pedro (PP)',30,'Goleiro',8.64422,0),
(463,'Igor (Kenner)',30,'Linha',8.26828,0),
(464,'Matheus (Peladão)',30,'Linha',8.97712,0),
(465,'Andre (Letreco)',30,'Linha',10,0),
(466,'Murilo (Cansado)',30,'Linha',10,0),
(467,'Gustavo (Pokas)',30,'Linha',10.0115,0),
(468,'Lucas (Pressa)',30,'Linha',10,0),
(469,'Gabriel (Alexo)',30,'Linha',10,0),
(470,'Vinicius (Vini)',30,'Linha',9,0),
(471,'Alan (Paraná)',30,'Linha',10,0),
(472,'Caio (Pinguim)',30,'Linha',10,0),
(473,'Albert (Mister)',30,'Linha',8.8,0),
(474,'Pedro (Canastra)',30,'Linha',11.5463,0),
(475,'Rafael (Chapini)',30,'Linha',10,0),
(476,'Leonardo (Jussara)',30,'Linha',10,0),
(477,'Felipe (Bruxo)',30,'Linha',10,0),
(478,'José (Menex)',30,'Linha',10,0),
(479,'Pedro (Mixirico)',30,'Linha',10,0),
(480,'Leonardo (Montanha)',31,'Goleiro',8.4,0),
(481,'Felipe (Samper)',31,'Linha',11.428,0),
(482,'Luís (Linguini)',31,'Linha',8.2295,0),
(483,'Diogo (5min)',31,'Linha',10,0),
(484,'João (Salazar)',31,'Linha',10,0),
(485,'Otávio (Colmeia)',31,'Linha',8.09461,0),
(486,'Daniel (Abacate)',31,'Linha',10,0),
(487,'Ruan (Castigo)',31,'Linha',10,0),
(488,'Guilherme (Araxá)',31,'Linha',8.86164,0),
(489,'Danilo (Danilove)',31,'Linha',6.42961,0),
(490,'Carlos (Mufaza)',31,'Linha',10,0),
(491,'Juan (Verdão)',31,'Linha',10,0),
(492,'Pedro (Rio)',31,'Linha',9.4,0),
(493,'Carlos (Caneco)',32,'Goleiro',8.29156,0),
(494,'Igor (igão)',32,'Linha',7.65042,0),
(495,'Arthur (Sala)',32,'Linha',7.86295,0),
(496,'Lucas (Drew)',32,'Linha',9.73308,0),
(497,'Lucas (doriana)',32,'Linha',8.41448,0),
(498,'Arthur (Donkey)',32,'Linha',8.925,0),
(499,'Luis (Zacarias)',32,'Linha',8.6,0),
(500,'Gabriel (Fimose)',32,'Linha',8.9,0),
(501,'Cauê (beiçola)',32,'Linha',10,0),
(502,'Danilo (Peixe)',7,'Linha',4.22375,0),
(503,'Led ',24,'Linha',13.1264,0),
(504,'Jose (Sarney)',24,'Linha',8.3,0),
(505,'Paulo (Patata)',24,'Linha',7.96668,0),
(506,'Gricki',9,'Linha',10.1473,0),
(507,'Fernando Pi',4,'Goleiro',4.85,0),
(508,'Bigas',20,'Linha',8.48277,0),
(509,'Kaique',18,'Linha',10.3975,0),
(510,'Chanel',26,'Linha',9,0),
(511,'Contramao',26,'Linha',9.8,0),
(512,'Fuleco',24,'Linha',8.45252,0),
(513,'labubu da silva',24,'Goleiro',8.75,1),
(514,'labubu da silva 2',24,'Goleiro',8.75,1),
(515,'labubu da silva 3',24,'Linha',8.75,0),
(516,'Massari',13,'Linha',8.725,0),
(517,'caique ',18,'Linha',10.06,0),
(518,'sempre',16,'Linha',9.6,0),
(519,'burro',32,'Linha',8.825,0),
(520,'Sergio',31,'Goleiro',8.375,0),
(521,'Caçador',5,'Linha',8.95,0),
(522,'Salsinha',13,'Linha',8.19375,0),
(523,'João Martins (Jão)',23,'Linha',9.375,0),
(524,'Garrincha',11,'Linha',10.27,0),
(525,'Cayetano Simon (Gringuito )',28,'Linha',11.3828,1),
(526,'orrara',2,'Linha',7.825,0);
/*!40000 ALTER TABLE `sa_player` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_player_points`
--

DROP TABLE IF EXISTS `sa_player_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_player_points` (
  `player_id` int NOT NULL,
  `round` int NOT NULL,
  `value` float NOT NULL,
  `points` float DEFAULT NULL,
  PRIMARY KEY (`player_id`,`round`),
  CONSTRAINT `sa_player_points_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `sa_player` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_player_points`
--

LOCK TABLES `sa_player_points` WRITE;
/*!40000 ALTER TABLE `sa_player_points` DISABLE KEYS */;
INSERT INTO `sa_player_points` VALUES
(1,1,10,2.5),
(1,2,9.375,-0.1),
(2,1,10,11),
(2,2,10.45,0),
(3,1,10,14.8),
(3,2,10.735,15.1),
(4,1,10,-1.4),
(4,2,8.4,6.4),
(5,1,10,20.8),
(5,2,11.185,11.6),
(6,1,10,-4),
(7,1,10,4.7),
(7,2,9.925,2.6),
(10,2,10,1),
(13,1,10,-2.5),
(13,2,8.125,-4.9),
(13,3,7.21211,6.3),
(13,4,8.34704,6.8),
(14,1,10,20.6),
(14,2,11.17,13),
(14,3,11.1832,19.1),
(17,1,10,2.2),
(17,2,9.3,3.4),
(17,3,9.27325,0.2),
(17,4,8.8263,10.2),
(18,3,10,1),
(19,1,10,0.2),
(19,2,8.8,4.3),
(19,3,9.038,1),
(19,4,8.74111,1.7),
(20,1,10,14.4),
(20,2,10.705,-8),
(20,3,6.59196,6.2),
(20,4,6.9942,-1.2),
(24,1,10,21.6),
(24,2,11.245,21.3),
(24,3,11.7703,23.4),
(24,4,12.2291,14.9),
(26,1,10,-2.2),
(26,2,8.2,-2.4),
(26,3,7.6395,1.7),
(26,4,7.88156,-3),
(30,2,10,-11),
(30,3,6,11.1),
(31,1,10,18.9),
(32,1,10,-1.3),
(32,2,8.425,-5),
(34,1,10,-0.6),
(34,3,8.6,-3.9),
(35,1,10,-3.1),
(35,2,7.975,-7.5),
(35,3,6.70486,-2.3),
(38,1,10,3.9),
(38,2,9.725,-1.4),
(39,1,10,-0.6),
(39,2,8.6,-10.9),
(39,3,6.73325,-3.8),
(40,1,10,-1.1),
(40,2,8.475,1.6),
(44,1,10,-4.8),
(45,1,10,-9.3),
(45,2,6.425,18.2),
(45,3,9.87814,20.1),
(46,1,10,-3.8),
(46,2,7.8,6.2),
(46,3,8.654,-4.7),
(47,2,10,-6.2),
(47,3,7.2,-3.6),
(50,1,10,1.3),
(50,2,9.075,20.6),
(50,3,11.458,14),
(51,2,10,3.6),
(51,3,9.65,-5.4),
(59,1,10,-2.2),
(60,1,10,-11),
(62,1,10,-3.2),
(64,1,10,-2.1),
(64,2,8.225,0),
(64,3,8.01158,-0.1),
(65,1,10,1),
(65,2,9,10.7),
(65,3,10.0588,0.7),
(66,1,10,6),
(66,2,10.075,23.7),
(66,3,11.4298,2),
(68,1,10,5.5),
(68,2,10.0375,12.2),
(68,3,10.5568,-3.2),
(70,1,10,9.3),
(70,2,10.3225,4.8),
(70,3,9.75395,-8),
(71,2,10,1.1),
(71,3,9.025,-8.4),
(72,2,10,0.2),
(73,2,10,1),
(75,1,10,8.1),
(75,2,10.2325,10),
(75,3,10.4852,-6.6),
(79,2,10,1.1),
(80,1,10,11),
(80,2,10.45,6),
(81,1,10,1.5),
(81,2,9.125,0.2),
(82,1,10,3),
(82,2,9.5,-2.4),
(84,1,10,20.5),
(84,2,11.1625,16.7),
(85,1,10,11.4),
(85,2,10.48,9),
(86,1,10,-0.6),
(94,1,10,-0.1),
(94,2,8.725,-3.1),
(96,1,10,8.8),
(96,2,10.285,1),
(98,1,10,-1.3),
(98,2,8.425,-11.7),
(100,1,10,1),
(100,2,9,-1.7),
(101,1,10,12.1),
(101,2,10.5325,-2.3),
(102,1,10,-0.6),
(102,2,8.6,2.4),
(105,1,10,-2.2),
(105,2,8.2,-6.7),
(113,1,10,0.2),
(113,2,8.8,0.2),
(114,1,10,7.6),
(118,1,10,-3),
(118,2,8,-3),
(118,3,7.4,-3),
(119,1,10,99.6),
(119,3,17.095,18.7),
(120,1,10,42.2),
(120,2,12.79,17),
(120,3,11.6004,-11.3),
(121,1,10,21.7),
(121,2,11.2525,10.6),
(121,3,10.6511,7.9),
(122,1,10,31),
(122,2,11.95,0),
(122,3,8.3275,11.2),
(123,2,10,-0.6),
(123,3,8.6,-7.9),
(124,2,10,0),
(124,3,8.75,-8.4),
(131,1,10,-10),
(131,2,6.25,0.5),
(131,3,6.76562,-5.9),
(134,1,10,-2.2),
(134,2,8.2,0.2),
(134,3,8.023,-0.4),
(135,1,10,5.1),
(135,2,10.0075,0.7),
(135,3,8.92082,0.2),
(136,1,10,-1.1),
(136,2,8.475,21.2),
(136,3,11.2482,7.4),
(137,2,10,11.2),
(138,1,10,0.2),
(139,1,10,5.9),
(139,2,10.0675,0.7),
(139,3,8.88802,-1.4),
(140,1,10,-3.4),
(140,2,7.9,3.5),
(140,3,8.30838,8.3),
(143,2,10,-2.6),
(143,3,8.1,-1.4),
(144,1,10,7.3),
(144,2,10.1725,4.7),
(145,1,10,-6.8),
(145,2,7.05,5.3),
(145,3,8.05363,2.7),
(146,1,10,8.6),
(146,3,10.27,13.7),
(147,1,10,-0.6),
(147,3,8.6,1),
(149,1,10,2.8),
(149,2,9.45,9.9),
(149,3,10.2413,30.9),
(151,2,10,0.9),
(151,3,8.975,0.3),
(152,1,10,-14.8),
(152,3,5.05,1.7),
(154,1,10,5),
(154,2,10,8.7),
(154,3,10.2775,8.2),
(156,3,10,3),
(158,1,10,8.9),
(158,2,10.2925,5.7),
(158,3,9.98914,22),
(160,3,10,1),
(163,2,10,4.5),
(163,3,9.875,0.4),
(168,2,10,8),
(168,3,10.225,1.9),
(169,2,10,5.4),
(169,3,10.03,1),
(170,2,10,-3),
(170,3,8,-0.1),
(172,2,10,-8.2),
(172,3,6.7,-0.8),
(175,2,10,10.4),
(176,2,10,1),
(177,2,10,6.3),
(177,3,10.0975,-0.9),
(178,2,10,12.7),
(178,3,10.5775,1.4),
(183,3,10,-6),
(184,1,10,-0.6),
(184,2,8.6,2.7),
(184,3,8.67125,2.2),
(185,1,10,-0.2),
(185,2,8.7,-2.2),
(185,3,8.05025,4.7),
(186,1,10,-1),
(186,2,8.5,-2.6),
(187,1,10,-1.9),
(187,2,8.275,9),
(187,3,9.36689,2.4),
(188,2,10,-9.8),
(188,3,6.3,-4.1),
(189,2,10,1),
(190,1,10,-2.1),
(190,2,8.225,-3.2),
(190,3,7.54058,-4.5),
(196,1,10,-5),
(196,2,7.5,10.4),
(196,3,9.125,2.3),
(196,4,8.96641,-7.2),
(197,2,10,7),
(197,3,10.15,17.9),
(197,4,11.0291,6.5),
(198,1,10,18.7),
(198,2,11.0275,6.2),
(198,3,9.76013,24.8),
(198,4,11.6588,4.6),
(199,2,10,0),
(199,3,8.75,0.2),
(200,3,10,0),
(201,1,10,1.5),
(201,2,9.125,-0.8),
(201,3,8.57445,0),
(202,3,10,0),
(203,1,10,1),
(204,1,10,3),
(204,2,9.5,0),
(204,3,8.975,9.6),
(212,1,10,0.9),
(212,2,8.975,0),
(212,3,8.56845,34),
(212,4,13.1458,-7.8),
(214,3,10,19.9),
(214,4,11.1175,-5),
(216,1,10.285,8.8),
(216,2,10.285,5.6),
(216,3,9.96926,19.5),
(217,1,10.39,10.2),
(217,2,10.39,32.7),
(217,3,12.1991,8.6),
(218,1,9.375,2.5),
(218,2,9.375,0.2),
(218,3,8.90352,-0.6),
(219,1,9.875,4.5),
(219,2,9.875,12.1),
(219,3,10.8052,5.4),
(220,1,10,10),
(221,1,8.6,-0.6),
(222,1,10,0),
(223,1,10.105,6.4),
(223,2,10.105,10.9),
(223,3,10.4909,-3.3),
(224,1,10,0),
(225,1,10,0),
(226,1,10,0),
(227,1,10.285,8.8),
(227,2,10.285,7.4),
(227,3,10.3214,-8.8),
(228,1,10,0),
(228,2,10,10.2),
(228,3,10.5775,1),
(229,1,10,0),
(230,1,10,0),
(231,1,10,0),
(232,1,10,0),
(233,1,10,0),
(234,1,8.525,-0.9),
(234,2,8.525,-0.6),
(235,1,10,0),
(237,1,10,16.5),
(237,2,10.8625,3),
(237,3,9.09211,-2.5),
(240,1,10,12.7),
(240,2,10.5775,1),
(240,3,8.72833,1.5),
(241,1,10,1),
(242,2,10,0),
(242,3,8.75,0),
(243,2,10,6.2),
(243,3,10.09,-1.9),
(244,1,10,4.4),
(245,1,10,-3.8),
(245,2,7.8,0),
(245,3,7.7085,0.4),
(247,1,10,0.8),
(247,2,8.95,-3.5),
(247,3,8.066,0.7),
(248,1,10,26.5),
(248,2,11.6125,38.9),
(248,3,13.0688,17.8),
(249,1,10,2.2),
(249,2,9.3,-4.5),
(249,3,8.21663,1.7),
(250,1,10,1.7),
(250,2,9.175,0.3),
(250,3,8.7623,0.8),
(252,1,10,0.8),
(252,2,8.95,0.7),
(252,3,8.64612,-2.7),
(254,1,10,1.7),
(254,2,9.175,-0.6),
(256,1,10,15),
(256,2,10.75,4.2),
(256,3,9.40875,2.5),
(257,1,10,4.4),
(257,2,9.85,-1.7),
(257,3,9.038,-2.7),
(259,1,10,15),
(259,2,10.75,6),
(259,3,9.825,-1.4),
(261,1,10,1.7),
(261,3,9.175,0.2),
(264,1,10,1),
(267,1,10,11.7),
(267,2,10.5025,3.7),
(267,3,9.39842,3.2),
(269,1,10,27.6),
(269,2,11.695,10.6),
(269,3,10.5115,35.5),
(269,4,12.0131,5.9),
(270,1,10,11.2),
(270,2,10.465,6.8),
(270,3,10.1551,14.2),
(270,4,10.6375,8.6),
(271,1,10,15.2),
(271,2,10.765,7.9),
(271,3,10.2571,8.4),
(271,4,10.0216,5.2),
(273,1,10,10.2),
(273,2,10.39,-1.8),
(274,3,10,32.3),
(274,4,12.0475,17.8),
(275,1,10,22),
(275,2,11.275,7.4),
(275,3,9.94444,3.7),
(275,4,8.96821,1.5),
(276,2,10,3),
(276,3,9.5,13.6),
(276,4,10.76,-2.8),
(278,4,10,-3.9),
(279,1,10,11.7),
(279,3,10.5025,-1.4),
(279,4,8.18748,6.2),
(285,1,10,-7),
(285,2,7,-5.2),
(287,1,10,6.2),
(287,2,10.09,-9.1),
(287,3,6.44807,1.4),
(288,1,10,-2.3),
(288,2,8.175,-4.3),
(289,1,10,-4.6),
(289,2,7.6,-11),
(289,3,5.864,2.1),
(291,1,10,4.4),
(292,1,10,1.7),
(292,3,9.175,-9.4),
(294,3,10,-11),
(297,3,10,-0.6),
(298,2,10,-15.6),
(300,1,10,-5.6),
(300,2,7.35,3.7),
(301,1,10,6.2),
(301,2,10.09,5.8),
(302,1,10,-2.5),
(302,2,8.125,1.4),
(303,1,10,-0.6),
(303,2,8.6,-5.8),
(304,1,10,1.4),
(304,2,9.1,3.9),
(305,1,10,-3.9),
(305,2,7.775,21.2),
(308,1,10,-0.6),
(308,2,8.6,0.2),
(312,1,10,0.2),
(312,2,8.8,1),
(313,1,10,-0.9),
(320,1,10,-17.2),
(320,2,4.45,-1.1),
(321,1,10,7.4),
(321,2,10.18,-5.4),
(322,1,10,-2.5),
(322,2,8.125,-4.9),
(323,1,10,-2.6),
(323,2,8.1,6.9),
(324,1,10,0.2),
(327,1,10,10.2),
(327,2,10.39,8.2),
(334,1,10,0.5),
(334,3,8.875,2.1),
(335,1,10,5.5),
(335,2,10.0375,2),
(335,3,9.22805,8.9),
(336,1,10,-1.7),
(336,2,8.325,3.7),
(336,3,8.62417,1.5),
(337,1,10,5.5),
(337,2,10.0375,0),
(337,3,8.72992,-0.1),
(338,3,10,0.2),
(340,1,10,15),
(340,3,10.75,1.4),
(341,1,10,0.9),
(341,2,8.975,7.3),
(341,3,9.57448,-0.8),
(342,1,10,-1.7),
(342,2,8.325,1),
(343,1,10,10.6),
(343,2,10.42,-2.9),
(343,3,7.85735,1.4),
(344,2,10,13.4),
(344,3,10.63,7.1),
(345,1,10,6.3),
(345,2,10.0975,0),
(345,3,8.69877,-1.7),
(346,1,10,-0.6),
(346,2,8.6,3.1),
(346,3,8.72825,-8.5),
(348,1,10,10.5),
(348,2,10.4125,-3.1),
(348,3,7.81189,7.5),
(351,1,10,1.8),
(351,2,9.2,-0.9),
(351,3,8.6195,-4.3),
(354,2,10,1),
(354,3,9,1),
(356,1,10,-1.4),
(357,1,10,3.4),
(357,2,9.6,1.6),
(357,3,9.262,3),
(360,1,10,13.5),
(360,2,10.6375,1.3),
(360,3,8.7767,16.4),
(362,1,10,-5.9),
(362,2,7.275,0),
(362,3,7.34658,11.1),
(363,1,10,5.7),
(363,2,10.0525,12.2),
(364,2,10,0),
(365,2,10,0),
(366,2,10,-0.6),
(367,1,10,7.4),
(367,2,10.18,3.4),
(367,3,9.4926,2.5),
(369,1,10,6.7),
(369,2,10.1275,13.3),
(369,3,10.6791,7.3),
(372,1,10,13.6),
(372,2,10.645,0),
(372,3,8.46996,3.9),
(374,1,10,1.7),
(374,2,9.175,1.3),
(374,3,8.89761,7),
(376,2,10,1),
(379,1,10,-10.3),
(379,2,6.175,1.6),
(379,3,6.90945,3.8),
(380,1,10,4.5),
(380,2,9.875,-0.1),
(380,3,9.26117,8.2),
(381,1,10,1.8),
(381,2,9.2,6.8),
(382,1,10,-9.4),
(382,2,6.4,-0.6),
(383,1,10,-2.4),
(383,2,8.15,5.8),
(384,1,10,4.5),
(384,2,9.875,48.5),
(386,1,10,5.4),
(386,2,10.03,0.2),
(389,1,10,6.1),
(389,2,10.0825,37.1),
(390,1,10,9.5),
(390,2,10.3375,32.2),
(391,2,10,1),
(394,1,10,9.4),
(394,2,10.33,1),
(396,1,10,-2.1),
(396,2,8.225,7.7),
(400,2,10,-3.8),
(400,3,7.8,-4),
(401,1,10,30),
(401,2,11.875,9.5),
(401,3,10.25,2.9),
(402,1,10,31.3),
(402,2,11.9725,-3.7),
(402,3,7.58748,2.7),
(403,1,10,1),
(403,3,9,1.1),
(404,1,10,13.9),
(404,2,10.6675,-4.2),
(404,3,7.48278,-3.3),
(406,1,10,1),
(406,3,9,0),
(407,3,10,0.2),
(408,1,10,7.1),
(408,2,10.1575,3.6),
(409,1,10,0.3),
(409,2,8.825,5.2),
(409,3,9.1812,-7.3),
(410,1,10,1),
(410,3,9,0.2),
(412,2,10,3.9),
(412,3,9.725,3.6),
(413,2,10,32.6),
(413,3,12.07,7),
(414,2,10,27.5),
(414,3,11.6875,7.8),
(415,2,10,22.1),
(416,2,10,22.2),
(416,3,11.29,1),
(417,2,10,2.4),
(417,3,9.35,0.7),
(418,3,10,-0.8),
(419,2,10,0.2),
(420,2,10,20.2),
(420,3,11.14,1),
(421,2,10,7.2),
(421,3,10.165,2.1),
(425,2,10,22.2),
(429,1,10,2.3),
(429,2,9.325,-1.3),
(429,3,8.66448,3.6),
(429,4,8.89119,-3.8),
(430,1,10,20.4),
(430,2,11.155,30),
(430,3,12.3026,14.9),
(430,4,11.6162,14.4),
(431,1,10,13.7),
(431,2,10.6525,17.7),
(431,3,11.2379,19),
(431,4,11.6891,13.2),
(432,1,10,6.9),
(432,2,10.1425,21.5),
(432,4,11.2921,0.1),
(433,1,10,-0.5),
(433,2,8.625,-0.6),
(433,3,8.21977,4),
(433,4,8.61735,7.7),
(438,1,10,-6.7),
(438,2,7.075,-1.7),
(441,1,10,6.9),
(441,2,10.1425,6),
(441,3,10.1462,5.7),
(441,4,10.0805,12.7),
(442,1,10,1),
(443,1,10,-0.7),
(443,3,8.575,-3.2),
(443,4,7.81095,3.7),
(444,1,10,19.7),
(444,2,11.1025,5.1),
(444,3,9.48983,-1.2),
(444,4,8.02716,8.2),
(446,1,10,-0.6),
(446,2,8.6,-2.8),
(447,1,10,0.5),
(447,2,8.875,8.8),
(448,1,10,6),
(448,2,10.075,4.4),
(449,1,10,-1.3),
(449,2,8.425,-0.6),
(452,2,10,-5),
(453,1,10,1.2),
(455,1,10,-6.8),
(455,2,7.05,-6.1),
(462,2,10,7.1),
(462,3,10.1575,-0.1),
(463,2,10,25.9),
(463,3,11.5675,-0.2),
(464,2,10,8.7),
(464,3,10.2775,1.5),
(467,2,10,26.3),
(467,3,11.5975,8.1),
(470,2,10,1),
(473,2,10,0.2),
(474,2,10,23.2),
(474,3,11.365,16.9),
(480,2,10,-1.4),
(481,1,10,28.8),
(481,2,11.785,46.6),
(481,3,13.6149,13.1),
(482,1,10,-0.6),
(482,2,8.6,-0.4),
(485,1,10,6.1),
(485,2,10.0825,-0.9),
(485,3,8.4833,0.7),
(488,1,10,27.7),
(488,2,11.7025,15.8),
(488,3,11.5884,3.2),
(489,1,10,9.4),
(489,2,10.33,-3.6),
(489,3,7.7191,-4.8),
(492,3,10,2.6),
(493,2,10,3.6),
(493,3,9.65,-6.2),
(494,2,10,16.7),
(494,3,10.8775,-3.3),
(495,2,10,6.9),
(495,3,10.1425,-3.3),
(496,2,10,3.7),
(496,3,9.675,4.8),
(497,2,10,26.8),
(497,3,11.635,0.5),
(498,2,10,0.7),
(499,3,10,-0.6),
(500,3,10,0.6),
(502,2,5,-1.9),
(503,1,10,4.5),
(503,2,9.875,18.7),
(503,3,11.6405,33.1),
(504,1,10,-1.8),
(505,1,10,5.5),
(505,2,10.0375,-0.6),
(505,3,8.58048,-1),
(506,1,10,-0.7),
(506,2,8.575,5.6),
(506,3,9.0677,11.2),
(507,1,10,-15.6),
(508,1,10,0.3),
(508,2,8.825,0.2),
(509,1,10,10.3),
(510,1,10,1),
(511,1,10,4.2),
(512,2,10,-4.7),
(512,3,7.575,5.8),
(513,2,10,0),
(514,2,10,0),
(515,2,10,0),
(516,2,10,-0.1),
(517,2,10,5.8),
(518,2,10,3.4),
(519,3,10,0.3),
(520,3,10,-1.5),
(521,3,10,0.8),
(522,3,10,12.4),
(522,4,10.555,-1.3),
(523,3,10,2.5),
(524,3,10,8.6),
(525,3,10,9.2),
(525,4,10.315,21.8),
(526,4,10,-3.7);
/*!40000 ALTER TABLE `sa_player_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_playercall`
--

DROP TABLE IF EXISTS `sa_playercall`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_playercall` (
  `player_id` int NOT NULL,
  `team_id` int NOT NULL,
  PRIMARY KEY (`player_id`,`team_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `sa_playercall_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `sa_player` (`id`),
  CONSTRAINT `sa_playercall_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `sa_team` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_playercall`
--

LOCK TABLES `sa_playercall` WRITE;
/*!40000 ALTER TABLE `sa_playercall` DISABLE KEYS */;
/*!40000 ALTER TABLE `sa_playercall` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_republic`
--

DROP TABLE IF EXISTS `sa_republic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_republic` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `picture` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_republic`
--

LOCK TABLES `sa_republic` WRITE;
/*!40000 ALTER TABLE `sa_republic` DISABLE KEYS */;
INSERT INTO `sa_republic` VALUES
(1,'REPÚBLICA ARUERA',NULL),
(2,'Rota 69',NULL),
(3,'Santa Casa',NULL),
(4,'Malibu',NULL),
(5,'29',NULL),
(6,'Cantareira',NULL),
(7,'Irmãos Metralha',NULL),
(8,'Zero Bala',NULL),
(9,'Químicatuka',NULL),
(10,'Deus tá vendo',NULL),
(11,'Canta grillo',NULL),
(12,'Casa do Caralho',NULL),
(13,'Republica Tio',NULL),
(14,'PARATUDO',NULL),
(15,'República Cheese',NULL),
(16,'Poltergeist',NULL),
(17,'TipoZero',NULL),
(18,'Versalhes',NULL),
(19,'Bob Nelson',NULL),
(20,'Preguiça',NULL),
(21,'República Berlim',NULL),
(22,'Boi Soberano',NULL),
(23,'República Feudo',NULL),
(24,'Demorô',NULL),
(25,'Mão de Onze',NULL),
(26,'republica varzea',NULL),
(27,'XV ARROBAS',NULL),
(28,'Sem Arrastar',NULL),
(29,'Cabañas',NULL),
(30,'Pingado',NULL),
(31,'República Fogo de Paia',NULL),
(32,'open beach',NULL);
/*!40000 ALTER TABLE `sa_republic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_team`
--

DROP TABLE IF EXISTS `sa_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_team` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `sa_team_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_team`
--

LOCK TABLES `sa_team` WRITE;
/*!40000 ALTER TABLE `sa_team` DISABLE KEYS */;
INSERT INTO `sa_team` VALUES
(1,'Time de bivolt',1),
(2,'Time de lactea',2),
(3,'Time de bivolt-admin',3),
(4,'Time de Gustavo Padueli',4),
(5,'Time de Eduardo',5),
(6,'Time de Guilherme',6),
(7,'Time de Vilao',7),
(8,'Time de João Pedro Dourado Jansen Ferreira',8),
(9,'Time de Lucas Sebastian',9),
(10,'Time de Travesseiro',10),
(11,'Time de Lucas Mello Ciosaki',11),
(12,'Time de Ugieri',12),
(13,'Time de cogano',13),
(14,'Time de andré',14),
(15,'Time de Antonio',15),
(16,'Time de PacMan',16),
(17,'Time de conradoarthur20@gmail.com',17),
(18,'Time de Maria Alice Falasca',18),
(19,'Time de Diogo ',19),
(20,'Time de LucaSartori',20),
(21,'Time de tuca',21),
(22,'Time de Daty',22),
(23,'Time de Cauê ',23),
(24,'Time de Joao Fleury Pessoa Lourenço',24),
(25,'Time de Weslley Gabriel',25);
/*!40000 ALTER TABLE `sa_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sa_team_points`
--

DROP TABLE IF EXISTS `sa_team_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sa_team_points` (
  `team_id` int NOT NULL,
  `round` int NOT NULL,
  `points` float DEFAULT NULL,
  PRIMARY KEY (`team_id`,`round`),
  CONSTRAINT `sa_team_points_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `sa_team` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sa_team_points`
--

LOCK TABLES `sa_team_points` WRITE;
/*!40000 ALTER TABLE `sa_team_points` DISABLE KEYS */;
/*!40000 ALTER TABLE `sa_team_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_game`
--

DROP TABLE IF EXISTS `sb_game`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_game` (
  `id` int NOT NULL AUTO_INCREMENT,
  `republic_home_id` int NOT NULL,
  `republic_away_id` int NOT NULL,
  `score_home` int DEFAULT NULL,
  `score_away` int DEFAULT NULL,
  `time` varchar(100) DEFAULT NULL,
  `place` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `republic_home_id` (`republic_home_id`),
  KEY `republic_away_id` (`republic_away_id`),
  CONSTRAINT `sb_game_ibfk_1` FOREIGN KEY (`republic_home_id`) REFERENCES `sb_republic` (`id`),
  CONSTRAINT `sb_game_ibfk_2` FOREIGN KEY (`republic_away_id`) REFERENCES `sb_republic` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_game`
--

LOCK TABLES `sb_game` WRITE;
/*!40000 ALTER TABLE `sb_game` DISABLE KEYS */;
/*!40000 ALTER TABLE `sb_game` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_market`
--

DROP TABLE IF EXISTS `sb_market`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_market` (
  `id` int NOT NULL AUTO_INCREMENT,
  `deadline` int NOT NULL,
  `open` tinyint(1) NOT NULL,
  `round` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_market`
--

LOCK TABLES `sb_market` WRITE;
/*!40000 ALTER TABLE `sb_market` DISABLE KEYS */;
INSERT INTO `sb_market` VALUES
(1,0,1,0);
/*!40000 ALTER TABLE `sb_market` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_player`
--

DROP TABLE IF EXISTS `sb_player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_player` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) DEFAULT NULL,
  `republic_id` int NOT NULL,
  `position` enum('Goleiro','Linha') NOT NULL,
  `value` float NOT NULL,
  `benched` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `republic_id` (`republic_id`),
  CONSTRAINT `sb_player_ibfk_1` FOREIGN KEY (`republic_id`) REFERENCES `sb_republic` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_player`
--

LOCK TABLES `sb_player` WRITE;
/*!40000 ALTER TABLE `sb_player` DISABLE KEYS */;
/*!40000 ALTER TABLE `sb_player` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_player_points`
--

DROP TABLE IF EXISTS `sb_player_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_player_points` (
  `player_id` int NOT NULL,
  `round` int NOT NULL,
  `value` float NOT NULL,
  `points` float DEFAULT NULL,
  PRIMARY KEY (`player_id`,`round`),
  CONSTRAINT `sb_player_points_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `sb_player` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_player_points`
--

LOCK TABLES `sb_player_points` WRITE;
/*!40000 ALTER TABLE `sb_player_points` DISABLE KEYS */;
/*!40000 ALTER TABLE `sb_player_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_playercall`
--

DROP TABLE IF EXISTS `sb_playercall`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_playercall` (
  `player_id` int NOT NULL,
  `team_id` int NOT NULL,
  PRIMARY KEY (`player_id`,`team_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `sb_playercall_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `sb_player` (`id`),
  CONSTRAINT `sb_playercall_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `sb_team` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_playercall`
--

LOCK TABLES `sb_playercall` WRITE;
/*!40000 ALTER TABLE `sb_playercall` DISABLE KEYS */;
/*!40000 ALTER TABLE `sb_playercall` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_republic`
--

DROP TABLE IF EXISTS `sb_republic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_republic` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `picture` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_republic`
--

LOCK TABLES `sb_republic` WRITE;
/*!40000 ALTER TABLE `sb_republic` DISABLE KEYS */;
/*!40000 ALTER TABLE `sb_republic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_team`
--

DROP TABLE IF EXISTS `sb_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_team` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `sb_team_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_team`
--

LOCK TABLES `sb_team` WRITE;
/*!40000 ALTER TABLE `sb_team` DISABLE KEYS */;
INSERT INTO `sb_team` VALUES
(1,'Time de bivolt',1),
(2,'Time de lactea',2),
(3,'Time de bivolt-admin',3),
(4,'Time de Gustavo Padueli',4),
(5,'Time de Eduardo',5),
(6,'Time de Guilherme',6),
(7,'Time de Vilao',7),
(8,'Time de João Pedro Dourado Jansen Ferreira',8),
(9,'Time de Lucas Sebastian',9),
(10,'Time de Travesseiro',10),
(11,'Time de Lucas Mello Ciosaki',11),
(12,'Time de Ugieri',12),
(13,'Time de cogano',13),
(14,'Time de andré',14),
(15,'Time de Antonio',15),
(16,'Time de PacMan',16),
(17,'Time de conradoarthur20@gmail.com',17),
(18,'Time de Maria Alice Falasca',18),
(19,'Time de Diogo ',19),
(20,'Time de LucaSartori',20),
(21,'Time de tuca',21),
(22,'Time de Daty',22),
(23,'Time de Cauê ',23),
(24,'Time de Joao Fleury Pessoa Lourenço',24),
(25,'Time de Weslley Gabriel',25);
/*!40000 ALTER TABLE `sb_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sb_team_points`
--

DROP TABLE IF EXISTS `sb_team_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sb_team_points` (
  `team_id` int NOT NULL,
  `round` int NOT NULL,
  `points` float DEFAULT NULL,
  PRIMARY KEY (`team_id`,`round`),
  CONSTRAINT `sb_team_points_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `sb_team` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sb_team_points`
--

LOCK TABLES `sb_team_points` WRITE;
/*!40000 ALTER TABLE `sb_team_points` DISABLE KEYS */;
/*!40000 ALTER TABLE `sb_team_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `regDate` int NOT NULL,
  `picture` text,
  `sa_coins` float DEFAULT NULL,
  `sb_coins` float DEFAULT NULL,
  `fem_coins` float DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES
(1,'bivolt','joaopedro08madeira@gmail.com','4887a818a125922e5dff2f70b88abea6e071018b',2,1746714255,NULL,50,50,50),
(2,'lactea','lactea@betano.com','c039dbb3fb0a91f4a5b6e57301abfacac94ee36c',2,1746833068,NULL,50,50,50),
(3,'bivolt-admin','joaopedro_madeira@usp.br','69c8c0c9a69c0b9dd8dd8b94b4b721052c3f63ef',1,1748659618,NULL,50,50,50),
(4,'Gustavo Padueli','paduelig@gmail.com','6e19f6483c1b7bcec28a512d79a38c471ac6ac28',2,1749543516,NULL,50,50,50),
(5,'Eduardo','eduardobranbila@hotmail.com','3e0a837c7fc57f9932460ab2767ba695e92326fe',2,1750920218,NULL,50,50,50),
(6,'Guilherme','guivalerio0703@gmail.com','d24fe44a90e229ce3be3438a7529ba523e2a1b1e',2,1751324902,NULL,50,50,50),
(7,'Vilao','wendelalves@usp.br','1408dce4a51f533c85c858f4df10e70b0572c254',2,1751400474,NULL,50,50,50),
(8,'João Pedro Dourado Jansen Ferreira','joaopedrodjf@gmail.com','aa1e3c8dee521e94ff7e22532a8bb46ce55bec83',2,1751402866,NULL,50,50,50),
(9,'Lucas Sebastian','lsebastianvieira@gmail.com','3a26a75348fbdbb655dc08ce0350816e05df4549',2,1751409934,NULL,50,50,50),
(10,'Travesseiro','matheus.rezendev@gmail.com','43cfe6a15b5734c0c76d45f445844a6aa80f801d',2,1753287933,NULL,50,50,50),
(11,'Lucas Mello Ciosaki','lucas.ciosaki@hotmail.com','5bb1a783b0ed6776fb59a8f6ff7d7f1d103a0d82',2,1754103031,NULL,50,50,50),
(12,'Ugieri','ugierimilani@gmail.com','376d70b0201bdaa35799f6a2a2c35faa3efeb18e',2,1754103164,NULL,50,50,50),
(13,'cogano','cogano5859@aravites.com','8b5e95a10cc8d847c703aad781c635da9eb8719f',2,1754856169,NULL,50,50,50),
(14,'andré','andreburatini@gmail.com','49bb3db06d39c41c5da72a0a6f61da98bda97018',2,1756914269,NULL,50,50,50),
(15,'Antonio','antoniobellaneto@gmail.com','f34d011a7c642d8b4c0f90357f07d447b017729a',2,1757077491,NULL,50,50,50),
(16,'PacMan','barbara_moreira2002@hotmail.com','979cf9c69870ca1486b2d39cd1b5fed1d8a7d447',2,1757505479,NULL,50,50,50),
(17,'conradoarthur20@gmail.com','conradoarthur20@gmail.com','765c36e5fbb1668c01de8becbd31287d1502d247',2,1757857060,NULL,50,50,50),
(18,'Maria Alice Falasca','maalicefalasca@gmail.com','f2dadbdbfae9ffba3975ccb9c23026e4af34bd71',2,1758403816,NULL,50,50,50),
(19,'Diogo ','diogor03@outlook.com','b13175635cbdfc4f6d86942c0f1b55d3bb5f9522',2,1758669971,NULL,50,50,50),
(20,'LucaSartori','lccanavessi@hotmail.com','92f7dec0702fbfb8ad738c5b211ca76b8c5ee3a1',2,1759381716,NULL,50,50,50),
(21,'tuca','arthurbastos@estudante.ufscar.br','833a94ce9d0bec7d83b9740413850c4a5a02792c',2,1759769795,NULL,50,50,50),
(22,'Daty','dafne5fernanda@gmail.com','dc4703ee90b802b2508e7314dbd02ca9f3eb7735',2,1761942400,NULL,50,50,50),
(23,'Cauê ','cauemeirelles06@gmail.com','3bb04a829923d58499f8666eda749d8c8794afdc',2,1762831278,NULL,50,50,50),
(24,'Joao Fleury Pessoa Lourenço','joaofplourenco78@gmail.com','6c73be56ff7be42cb34882c93a323da527bd1713',2,1762831416,NULL,50,50,50),
(25,'Weslley Gabriel','weslleyjusto320@gmail.com','20047f80afd7e002fb9ae30f4363ad57a137fbde',2,1763418066,NULL,50,50,50);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `mysql`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `mysql` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `mysql`;

--
-- Table structure for table `general_log`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `general_log` (
  `event_time` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `user_host` mediumtext NOT NULL,
  `thread_id` bigint unsigned NOT NULL,
  `server_id` int unsigned NOT NULL,
  `command_type` varchar(64) NOT NULL,
  `argument` mediumblob NOT NULL
) ENGINE=CSV DEFAULT CHARSET=utf8mb3 COMMENT='General log';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `slow_log`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `slow_log` (
  `start_time` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `user_host` mediumtext NOT NULL,
  `query_time` time(6) NOT NULL,
  `lock_time` time(6) NOT NULL,
  `rows_sent` int NOT NULL,
  `rows_examined` int NOT NULL,
  `db` varchar(512) NOT NULL,
  `last_insert_id` int NOT NULL,
  `insert_id` int NOT NULL,
  `server_id` int unsigned NOT NULL,
  `sql_text` mediumblob NOT NULL,
  `thread_id` bigint unsigned NOT NULL
) ENGINE=CSV DEFAULT CHARSET=utf8mb3 COMMENT='Slow log';
/*!40101 SET character_set_client = @saved_cs_client */;
