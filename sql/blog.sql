-- MySQL dump 10.13  Distrib 8.0.26, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: blog-admin
-- ------------------------------------------------------
-- Server version	8.0.26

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
-- Current Database: `blog-admin`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `blog-admin` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `blog-admin`;

--
-- Table structure for table `about_me`
--

DROP TABLE IF EXISTS `about_me`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `about_me` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `time` varchar(20) DEFAULT NULL COMMENT '时间',
  `school` varchar(20) DEFAULT NULL COMMENT '学校',
  `major` varchar(10) DEFAULT NULL COMMENT '专业',
  `experience` varchar(400) DEFAULT NULL COMMENT '经历',
  `chicken` varchar(200) DEFAULT NULL COMMENT '鸡汤',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `about_me`
--

LOCK TABLES `about_me` WRITE;
/*!40000 ALTER TABLE `about_me` DISABLE KEYS */;
INSERT INTO `about_me` VALUES (1,'2022/09-2025/06','九江理工职业学院','软件技术(大专)','2004年6月到8月，我经过朋友的介绍，在浙江台州的一家家具公司实习，那是我第一次接触外贸这个行业，知道怎样去复印和扫描，知道怎么样去样品间去熟悉产品，就这样，我在公司基本熟悉了所有的家具，就在8月参加了广州的国际家具展览会，那里有很多老外，会让我报价，会让我写P/I，会问我家具是由什么木头做的，参加了展览会，收获还是有的，得到了三个订单，回来不久就开学了，所以接的订单都由同事在操作，失去了一次很好的实践机会。总得来说，这次实践我是比较满意的。 　　2004年10月到12月，我通过老师介绍，去浙江中海集装箱运输公司单证部学习，由于船公司的单证比较复杂，主要是两个软件操作，学了一个多月，加上我要在宁波吃，住，还没有劳动报酬，感到自己不应该这样白白劳动的，也觉得这对我将来的工作没有太多的好处，所以放弃了这份工作。应该说，这工作一开始就是个错误。','2004年10月到12月，我通过老师介绍，去浙江中海集装箱运输公司单证部学习，由于船公司的单证比较复杂，主要是两个软件操作，学了一个多月，加上我要在宁波吃，住，还没有劳动报酬，感到自己不应该这样白白劳动的，也觉得这对我将来的工作没有太多的好处，所以放弃了这份工作。应该说，这工作一开始就是个错误。','2024-07-02 03:17:37','2024-07-02 04:14:49',0);
/*!40000 ALTER TABLE `about_me` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT '管理员id',
  `username` varchar(20) DEFAULT NULL COMMENT '管理员',
  `password` varchar(20) DEFAULT NULL COMMENT '密码',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  `photo_url` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'HaoAdmin','20240706','2024-06-08 11:42:34','2024-07-04 11:54:46',0,'http://127.0.0.1:9000/blog/adminavatar/20240703/c1105a00eacd48dea483bb16b9efc363H.png');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article`
--

DROP TABLE IF EXISTS `article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `article_id` mediumtext COMMENT '文章id',
  `title` varchar(40) DEFAULT NULL COMMENT '文章名称',
  `article_describe` varchar(40) DEFAULT NULL COMMENT '文章描述',
  `category_name` varchar(10) DEFAULT NULL COMMENT '分类名称',
  `label_name` varchar(10) DEFAULT NULL COMMENT '标签名称',
  `cover` varchar(300) DEFAULT NULL COMMENT '文章封面',
  `status` tinyint DEFAULT NULL COMMENT '文章状态',
  `sort` tinyint DEFAULT NULL COMMENT '文章排序',
  `hot` tinyint DEFAULT NULL COMMENT '文章热度',
  `content` longtext COMMENT '文章内容',
  `create_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article`
--

LOCK TABLES `article` WRITE;
/*!40000 ALTER TABLE `article` DISABLE KEYS */;
INSERT INTO `article` VALUES (2,'1719235802531','测试文章标题1','测试描述1','实用教程','Css','http://127.0.0.1:9000/blog/admin-article-cover/20240624/14628322351c4ff88ec776c4dde54afe20160912131600_v2Wrk.thumb.1000_0.jpeg',1,1,1,'##### ElasticSearch\n\n- 依赖和配置类和环境搭建\n\n```java\n// 依赖\n<dependency>\n            <groupId>org.springframework.boot</groupId>\n            <artifactId>spring-boot-starter-data-elasticsearch</artifactId>\n </dependency>\n// 配置类\n   elasticsearch:\n    uris: 192.168.88.128:9200\n    connection-timeout: 10000\n    socket-timeout: 30s\n```\n\n- 索引(**映射实体类的数据**)','2024-06-25 09:43:33','2024-06-25 09:43:33'),(3,'1719235659493','测试文章标题1','测试描述1','实用教程','Css','http://127.0.0.1:9000/blog/admin-article-cover/20240624/14628322351c4ff88ec776c4dde54afe20160912131600_v2Wrk.thumb.1000_0.jpeg',2,4,1,'##### ElasticSearch\n\n- 依赖和配置类和环境搭建\n\n```java\n// 依赖\n<dependency>\n            <groupId>org.springframework.boot</groupId>\n            <artifactId>spring-boot-starter-data-elasticsearch</artifactId>\n </dependency>\n// 配置类\n   elasticsearch:\n    uris: 192.168.88.128:9200\n    connection-timeout: 10000\n    socket-timeout: 30s\n```\n\n- 索引(**映射实体类的数据**)','2024-06-29 03:18:22','2024-06-29 03:18:22');
/*!40000 ALTER TABLE `article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_category_relation`
--

DROP TABLE IF EXISTS `article_category_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_category_relation` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `article_id` mediumtext COMMENT '文章id',
  `category_id` tinyint DEFAULT NULL COMMENT '分类id',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_category_relation`
--

LOCK TABLES `article_category_relation` WRITE;
/*!40000 ALTER TABLE `article_category_relation` DISABLE KEYS */;
INSERT INTO `article_category_relation` VALUES (1,'1719235802531',4,'2024-06-24 13:30:03',NULL,1),(2,'1719236246061',6,'2024-06-24 13:37:27',NULL,0),(3,'1719236461090',1,'2024-06-24 13:41:01',NULL,0),(4,'1719311421378',4,'2024-06-25 10:30:22',NULL,0),(5,'1719314714527',8,'2024-06-25 11:25:15',NULL,0),(6,'1719560492819',5,'2024-06-28 07:41:34',NULL,0),(7,'1719560566284',4,'2024-06-28 07:42:46',NULL,0),(8,'1719560654136',3,'2024-06-28 07:44:14',NULL,0),(9,'1719560884026',2,'2024-06-28 07:48:04',NULL,0),(10,'1720061366089',6,'2024-07-04 02:49:28',NULL,0);
/*!40000 ALTER TABLE `article_category_relation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_label_relation`
--

DROP TABLE IF EXISTS `article_label_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_label_relation` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `article_id` mediumtext COMMENT '文章id',
  `label_id` tinyint DEFAULT NULL COMMENT '标签id',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_label_relation`
--

LOCK TABLES `article_label_relation` WRITE;
/*!40000 ALTER TABLE `article_label_relation` DISABLE KEYS */;
INSERT INTO `article_label_relation` VALUES (1,'1719235802531',11,'2024-06-24 13:30:03',NULL,1),(2,'1719236246061',4,'2024-06-24 13:37:27',NULL,0),(3,'1719236461090',5,'2024-06-24 13:41:01',NULL,0),(4,'1719311421378',10,'2024-06-25 10:30:22',NULL,0),(5,'1719314714527',1,'2024-06-25 11:25:15',NULL,0),(6,'1719560492819',7,'2024-06-28 07:41:34',NULL,0),(7,'1719560566284',1,'2024-06-28 07:42:46',NULL,0),(8,'1719560654136',4,'2024-06-28 07:44:14',NULL,0),(9,'1719560884026',1,'2024-06-28 07:48:04',NULL,0),(10,'1720061366089',11,'2024-07-04 02:49:28',NULL,0);
/*!40000 ALTER TABLE `article_label_relation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) DEFAULT NULL COMMENT '分类名称',
  `count` int DEFAULT '0' COMMENT '分类下的数量',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'学习笔记',0,'2024-06-22 06:42:53','2024-06-22 06:42:51',0),(2,'踩坑日记',1,'2024-06-22 06:43:08','2024-06-22 06:43:09',0),(3,'日常随写',1,'2024-06-22 06:45:07','2024-06-22 06:43:36',0),(4,'实用教程',2,'2024-06-22 06:45:08','2024-06-22 06:43:59',0),(5,'技术理解',1,'2024-06-22 06:45:09','2024-06-22 06:44:50',0),(6,'常用技术',2,'2024-06-22 06:45:04','2024-07-04 02:49:28',0);
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `label`
--

DROP TABLE IF EXISTS `label`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `label` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `label_name` varchar(20) DEFAULT NULL COMMENT '标签名称',
  `label_count` int DEFAULT '0' COMMENT '标签数量',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  `bt_color` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `label_name` (`label_name`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `label`
--

LOCK TABLES `label` WRITE;
/*!40000 ALTER TABLE `label` DISABLE KEYS */;
INSERT INTO `label` VALUES (1,'Java',7,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#375eab'),(2,'Vue',17,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#42b983'),(3,'JavaWeb',15,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#8899a6'),(4,'SpringBoot',21,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#f1e05a'),(5,'SpringCloud',12,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#6db33f'),(6,'Redis',23,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#287dfe'),(7,'Mysql',18,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#b52e31'),(8,'学校',12,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#3498db'),(9,'考试',12,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#777bb4'),(10,'日常',19,'2024-06-11 05:04:28','2024-06-11 05:04:28',0,'#61dafb'),(11,'Css',2,'2024-06-12 05:08:25','2024-07-04 10:24:45',0,'#925101'),(12,'Html',0,'2024-06-12 06:41:27',NULL,0,'#f0774b'),(13,'bug',0,'2024-07-06 06:16:09','2024-07-06 06:16:14',0,'#23E343');
/*!40000 ALTER TABLE `label` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `learning_path`
--

DROP TABLE IF EXISTS `learning_path`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `learning_path` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) DEFAULT NULL COMMENT '名称',
  `time` int DEFAULT NULL COMMENT '耗时',
  `start_time` varchar(20) DEFAULT NULL COMMENT '开始时间',
  `end_time` varchar(20) DEFAULT NULL COMMENT '结束时间',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `learning_path`
--

LOCK TABLES `learning_path` WRITE;
/*!40000 ALTER TABLE `learning_path` DISABLE KEYS */;
INSERT INTO `learning_path` VALUES (1,'JavaSe',180,'2023-01-01','2023-07-01','2024-07-06 06:59:32','2024-07-06 06:59:29',0),(2,'JavaSe阶段案例实战',4,'2023-08-11','2023-08-14','2024-07-06 07:00:58','2024-07-06 07:00:59',0),(3,'尚硅谷JDBC技术\n',7,'2023-08-28','2023-09-04','2024-07-06 07:02:01','2024-07-06 07:02:03',0),(4,'MySql数据库\n',29,'2023-08-18','2023-09-16','2024-07-06 07:03:57','2024-07-06 07:04:01',0),(5,'黑马JDBC技术',1,'2023-09-17','2023-09-18','2024-07-06 07:04:35','2024-07-06 07:04:37',0),(6,'JavaWeb\n',43,'2023-08-19','2023-09-30','2024-07-06 07:05:46','2024-07-06 07:05:48',0),(7,'Maven工具\n',1,'2023-09-30','2023-10-01','2024-07-06 07:06:27','2024-07-06 07:06:28',0),(8,'Git工具',2,'2023-10-01','2023-10-02','2024-07-06 07:07:02','2024-07-06 07:07:05',0),(9,'SSM框架\n',11,'2023-10-04','2023-10-15','2024-07-06 07:07:40','2024-07-06 07:07:42',0),(10,'Spring6',3,'2023-10-16','2023-10-18','2024-07-06 07:25:12','2024-07-06 07:25:16',0),(11,'Mybatis-Plus\n',1,'2023-10-18','2023-10-19','2024-07-06 07:27:07','2024-07-06 07:27:10',0),(12,'SpringBoot3\n',3,'2023-10-20','2023-10-23','2024-07-06 07:32:22','2024-07-06 07:32:24',0);
/*!40000 ALTER TABLE `learning_path` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `link`
--

DROP TABLE IF EXISTS `link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) NOT NULL COMMENT '名称',
  `link_url` varchar(200) DEFAULT NULL COMMENT '友链头像',
  `link_address` varchar(50) DEFAULT NULL COMMENT '网站地址',
  `description` varchar(20) DEFAULT NULL COMMENT '描述',
  `identification` varchar(20) DEFAULT NULL COMMENT '网站密码',
  `status` tinyint DEFAULT '3' COMMENT '1成功2失败3待审核',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  UNIQUE KEY `link_address` (`link_address`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `link`
--

LOCK TABLES `link` WRITE;
/*!40000 ALTER TABLE `link` DISABLE KEYS */;
INSERT INTO `link` VALUES (21,'测试名称1','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240613/0d3f24572443436b9e01a28671782ed12.jpg','123','网站描述2','111',2,'2024-06-13 10:07:09','2024-06-13 13:48:04',0),(22,'H申请','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240613/5b265bd21d164b01b8f995cc5ae0874ahao1.jpg','http','你好111','123456',2,'2024-06-13 13:36:00','2024-06-14 14:24:54',0),(26,'学习路线','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/065f7a87417c40f1bbf131a891e26b5c微信图片_20230924222827.jpg','www.baidu.codsfm111','你好111','dsf',2,'2024-06-13 13:52:24','2024-06-14 14:26:31',0),(27,'ces','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240613/4da525a2f12f4618a822556439a81dd31.jpg','sdfsdfdsf','sdf','sdfsdf',1,'2024-06-13 13:53:50','2024-06-14 14:26:27',0),(28,'测试名称队列是否有效','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/307fd905f60e4879a9ff2091d816363a微信图片_20230505110718.jpg','测试名称队列是否有效','测试名称队列是否有效','测试名称队列是否有效',2,'2024-06-14 11:57:54','2024-06-14 11:58:37',0),(29,'源码网站','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/026a24633c4441ffbcb3cad05bb862ce854D114E-7319-45ED-9458-606548235CAC.png','http:www.baidu.com','好嘞啊','123456',2,'2024-06-14 13:40:19','2024-06-14 14:15:41',0),(30,'豪码最终测试','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/64107b862e8242a2923691b2abc8f557微信图片_20221111070506.jpg','www.baidu.com','好累啊','123',2,'2024-06-14 14:11:00','2024-06-14 14:12:07',0),(31,'测试友链','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240704/710e7aee8c1f482a80d32cbc8c66362b4cec82b7892b5657a56fe2a19fa6866d.jpeg','http://localhost:9777/link','测试描述1','123456',1,'2024-07-04 09:45:51','2024-07-04 09:46:43',0);
/*!40000 ALTER TABLE `link` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `link_apply_for`
--

DROP TABLE IF EXISTS `link_apply_for`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link_apply_for` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) DEFAULT NULL COMMENT '审核名称',
  `url` varchar(200) DEFAULT NULL COMMENT '头像',
  `message` varchar(20) DEFAULT NULL COMMENT '审核失败信息',
  `link_id` int DEFAULT NULL COMMENT '友链id',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  `status` tinyint DEFAULT '3' COMMENT '1处理失败2处理完成3待处理',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `link_apply_for`
--

LOCK TABLES `link_apply_for` WRITE;
/*!40000 ALTER TABLE `link_apply_for` DISABLE KEYS */;
INSERT INTO `link_apply_for` VALUES (3,'测试名称1','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240613/0d3f24572443436b9e01a28671782ed12.jpg','网站无法访问',21,'2024-06-13 10:07:09','2024-06-13 13:48:04',0,1),(4,'H申请','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240613/5b265bd21d164b01b8f995cc5ae0874ahao1.jpg','网址打不开',22,'2024-06-13 13:36:00','2024-06-14 14:24:54',0,1),(5,'学习路线','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/065f7a87417c40f1bbf131a891e26b5c微信图片_20230924222827.jpg','网站 打不开',23,'2024-06-13 13:50:53','2024-06-14 12:09:54',0,1),(6,'学习路线2','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/065f7a87417c40f1bbf131a891e26b5c微信图片_20230924222827.jpg','wz',26,'2024-06-13 13:52:24','2024-06-14 14:26:31',0,1),(7,'ces','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240613/4da525a2f12f4618a822556439a81dd31.jpg','ces连接成功',27,'2024-06-13 13:53:50','2024-06-14 14:26:27',0,2),(8,'测试名称队列是否有效','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/307fd905f60e4879a9ff2091d816363a微信图片_20230505110718.jpg','测试失败原因',28,'2024-06-14 11:57:54','2024-06-14 11:58:37',0,1),(9,'源码网站','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/026a24633c4441ffbcb3cad05bb862ce854D114E-7319-45ED-9458-606548235CAC.png','网址有问题',29,'2024-06-14 13:40:19','2024-06-14 14:15:41',0,1),(10,'豪码最终测试','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240614/64107b862e8242a2923691b2abc8f557微信图片_20221111070506.jpg','网址大不了',30,'2024-06-14 14:11:00','2024-06-14 14:12:07',0,1),(11,'测试友链','http://127.0.0.1:9000/blog/web-linkuser-avatar/20240704/710e7aee8c1f482a80d32cbc8c66362b4cec82b7892b5657a56fe2a19fa6866d.jpeg','测试友链连接成功',31,'2024-07-04 09:45:51','2024-07-04 09:46:43',0,2);
/*!40000 ALTER TABLE `link_apply_for` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message`
--

DROP TABLE IF EXISTS `message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `message` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_url` varchar(200) DEFAULT NULL COMMENT '留言头像',
  `name` varchar(20) DEFAULT NULL COMMENT '留言名称',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message`
--

LOCK TABLES `message` WRITE;
/*!40000 ALTER TABLE `message` DISABLE KEYS */;
INSERT INTO `message` VALUES (1,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/02581ab3f4184540a88f45118f32d590微信图片_20221110162235.jpg','测试用户1','2024-06-15 07:30:05','2024-06-15 07:30:05',1),(2,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/0024b301984b4094b0a25fd754f6381b854D114E-7319-45ED-9458-606548235CAC.png','测试用户8','2024-06-15 07:47:43','2024-06-15 07:47:42',1),(3,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/10df232c6f194b9890defa63f2d143352.jpg','测试用户2','2024-06-15 07:49:41','2024-06-15 07:49:40',0),(4,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/335574f96f424a4e9d8765049cda0fe63.png','测试用户3','2024-06-15 07:59:14','2024-06-15 07:59:14',0),(5,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/74146c69b6c74f5a916503f24bcf9a2520160912131600_v2Wrk.thumb.1000_0.jpeg','测试用户4','2024-06-15 08:59:57','2024-06-15 08:59:56',0),(6,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/bfbdc92324324fe6b15bc5aeec1c25c5v1风景.jpg','测试用户5','2024-06-15 09:00:56','2024-06-15 09:00:56',0),(7,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/7ce6e300e31847c983a7ed22b5d547d5hao1.jpg','hao','2024-06-15 09:51:02','2024-06-15 09:51:02',0),(8,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/b829fd541948416284368020636011d72.jpg','最后测试','2024-06-15 09:59:13','2024-06-15 09:59:13',0),(9,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/b2bf8c537bae4b00b1a12eba211f7a20微信图片_20230505101147.jpg','小豪最后测试','2024-06-15 10:02:58','2024-06-15 10:02:57',0),(10,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/56bdf57dda9847f5b5d889a7aa2d72901.jpg','测试是否成功','2024-06-15 10:10:31','2024-06-15 10:10:31',0),(11,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240615/0c421b3c742444aa9fd430261314f966微信图片_20221111070506.jpg','最终测试卷','2024-06-15 10:11:31','2024-06-15 10:11:31',0),(12,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240617/d7b8417f2980459b903f8e7ae3896b4052ad173f027a2059ac46c9e8f92cb98b.jpeg','测试','2024-06-17 07:32:09','2024-06-17 07:32:08',0),(13,'http://127.0.0.1:9000/blog/web-messageuser-avatart/20240704/1fc23b4bb1514cac8f2e9de99608d669H.png','留言用户','2024-07-04 09:29:18','2024-07-04 09:29:18',0);
/*!40000 ALTER TABLE `message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `photo`
--

DROP TABLE IF EXISTS `photo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `photo` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `photo_url` varchar(200) DEFAULT NULL COMMENT '相册图片',
  `state` tinyint DEFAULT NULL COMMENT '1隐藏2显示3回收站\n',
  `create_time` date DEFAULT NULL COMMENT '创建时间',
  `update_time` date DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photo`
--

LOCK TABLES `photo` WRITE;
/*!40000 ALTER TABLE `photo` DISABLE KEYS */;
INSERT INTO `photo` VALUES (26,'http://127.0.0.1:9000/blog/admin-photo/20240617/175b0b2761444645aa0d96ac40223d83Snipaste_2024-06-17_12-39-15.png',2,'2024-06-18',NULL,0),(27,'http://127.0.0.1:9000/blog/admin-photo/20240617/56ec395e1d0342da93784bc063ce0526Snipaste_2024-06-17_12-39-39.png',2,'2024-06-08',NULL,0),(28,'http://127.0.0.1:9000/blog/admin-photo/20240617/0cc558d30e3e4f338f6e44c8da4f41bdSnipaste_2024-06-17_12-39-31.png',2,'2024-06-07',NULL,0),(29,'http://127.0.0.1:9000/blog/admin-photo/20240617/c78ad8a9f1bb4088a4d9f207ed73aba9Snipaste_2024-06-17_12-39-48.png',2,'2024-06-09',NULL,0),(30,'http://127.0.0.1:9000/blog/admin-photo/20240617/dc8ce0f8763445aca3fcd0d2e622eaf4Snipaste_2024-06-17_12-52-35.png',2,'2024-06-06',NULL,0),(31,'http://127.0.0.1:9000/blog/admin-photo/20240617/c1eba7b41736428ead2b3ad4a98edc4bSnipaste_2024-06-17_12-52-29.png',2,'2024-06-05',NULL,0),(32,'http://127.0.0.1:9000/blog/admin-photo/20240617/63929ba05a5345e2a81afd8363565774Snipaste_2024-06-17_12-52-23.png',2,'2024-06-04',NULL,0),(33,'http://127.0.0.1:9000/blog/admin-photo/20240617/204deeb47104447a9f120a70bcba78e3Snipaste_2024-06-17_12-52-17.png',2,'2024-06-02',NULL,0),(34,'http://127.0.0.1:9000/blog/admin-photo/20240617/83a7853119034f0ab272b187f31f607aSnipaste_2024-06-17_12-52-10.png',2,'2024-06-02',NULL,0),(35,'http://127.0.0.1:9000/blog/admin-photo/20240617/7fca6cbbc71944c88fb79d84c0ca931cSnipaste_2024-06-17_12-51-59.png',2,'2024-06-01',NULL,0),(36,'http://127.0.0.1:9000/blog/admin-photo/20240617/e5551a1e5a2f4e839351a1ea660b610dSnipaste_2024-06-17_12-51-51.png',2,'2024-06-17',NULL,0),(37,'http://127.0.0.1:9000/blog/admin-photo/20240617/6a1bafdcf90344c3a9076f743b5fb1f0Snipaste_2024-06-17_12-51-44.png',2,'2024-06-14',NULL,0),(38,'http://127.0.0.1:9000/blog/admin-photo/20240617/6c106a8014944862876d5ecd7086d2afSnipaste_2024-06-17_12-51-37.png',2,'2024-06-16',NULL,0),(39,'http://127.0.0.1:9000/blog/admin-photo/20240617/4935bdfbe6874a2abfcbdad1c297b790Snipaste_2024-06-17_12-51-31.png',2,'2024-06-15',NULL,0),(40,'http://127.0.0.1:9000/blog/admin-photo/20240617/028bca247b9b4fc19037c167bb994648Snipaste_2024-06-17_12-51-23.png',2,'2024-06-11',NULL,0),(41,'http://127.0.0.1:9000/blog/admin-photo/20240617/4a42105f40bc4577a393177f3288a5cbSnipaste_2024-06-17_12-51-17.png',2,'2024-06-11','2024-06-17',0),(42,'http://127.0.0.1:9000/blog/admin-photo/20240617/95665bf5ab744e659aba832ad09aaefbSnipaste_2024-06-17_12-51-06.png',2,'2024-06-11','2024-06-17',0),(43,'http://127.0.0.1:9000/blog/admin-photo/20240617/b66e389d16554a22a11135a6c9fba1b2Snipaste_2024-06-17_12-50-57.png',2,'2024-06-13','2024-06-17',0),(44,'http://127.0.0.1:9000/blog/admin-photo/20240617/10c4e7dc1aba4730a064c5ecf0c211b1Snipaste_2024-06-17_12-39-48.png',3,'2024-06-12','2024-06-17',0),(45,'http://127.0.0.1:9000/blog/admin-photo/20240617/30b977abf63f42eeb3aa903ee09e62e7187ccf3f8122ce766b6c4191a73576e7.jpeg',2,'2024-06-05',NULL,0),(46,'http://127.0.0.1:9000/blog/admin-photo/20240617/809b9f3c9aaa4202a91db5af50a5468e9089ea27512a90ecccf6de588950d467.jpg',3,'2024-06-20','2024-06-17',0),(47,'http://127.0.0.1:9000/blog/admin-photo/20240617/f6e6aa06f05b46b8ac656c52b04e3162banner1.jpg',2,'2024-06-11',NULL,0),(48,'http://127.0.0.1:9000/blog/admin-photo/20240617/40e3ece42f364ee89e2b18a4cc27334cWX.png',2,'2024-06-17',NULL,0),(49,'http://127.0.0.1:9000/blog/admin-photo/20240617/38c296cb56a746f293d79edbad9f3884tx.jpg',2,'2024-06-17',NULL,0),(50,'http://127.0.0.1:9000/blog/admin-photo/20240617/a408ea592b644c61b2b49858385e2e061.jpg',2,'2024-06-17','2024-06-21',0),(51,'http://127.0.0.1:9000/blog/admin-photo/20240617/0f3f003d11534db2978f8a38e1156f792.jpg',2,'2024-06-17',NULL,0),(52,'http://127.0.0.1:9000/blog/admin-photo/20240617/40fb067671e04e749e8d4c96786157f4微信图片_20230505110248.jpg',2,'2024-06-17','2024-06-17',0),(53,'http://127.0.0.1:9000/blog/admin-photo/20240617/cca64fb992f04794bc3b498cb2be271020160912131600_v2Wrk.thumb.1000_0.jpeg',3,'2024-06-17','2024-06-17',0),(54,'http://127.0.0.1:9000/blog/admin-photo/20240617/8ada62755b2f445990c71b23fdc57f5c空数据.png',2,'2024-06-17',NULL,0),(55,'http://127.0.0.1:9000/blog/admin-photo/20240617/c53f377d67d747399e1688390f25c74113fd8c7da8956078a85d9270c9d4d396.png',2,'2024-06-17',NULL,0),(64,'http://127.0.0.1:9000/blog/2024-06-18/d6c793a5-8d38-4748-8595-a5a3b6fbb268.mp4',3,'2024-06-19','2024-06-18',0),(65,'http://127.0.0.1:9000/blog/2024-06-18/93611e0e-6226-4780-837e-4cf30d87cd02.mp4',3,'2024-06-19','2024-06-18',0),(66,'http://127.0.0.1:9000/blog/2024-06-18/02778aff-f32f-41fb-bf02-9550d51b899a.mp4',1,'2024-06-18','2024-06-18',0),(67,'http://127.0.0.1:9000/blog/2024-06-18/1d98fb1b-782a-412c-8b71-2a11fe57135c.mp4',2,'2024-06-18',NULL,0),(68,'http://127.0.0.1:9000/blog/2024-06-18/aeaf170b-8130-4113-8018-cd1a0fc125c9.mp4',2,'2024-06-18','2024-06-18',0),(69,'http://127.0.0.1:9000/blog/admin-photo/20240618/0855f3dd8e244cb0bf781ca7e6492252hao1.jpg',2,'2024-06-20',NULL,0),(70,'http://127.0.0.1:9000/blog/2024-06-18/5b9f6bef-ac0b-4dc4-946e-fa0c87cb3bfd.mp4',2,'2024-06-20',NULL,0),(71,'http://127.0.0.1:9000/blog/2024-06-18/7978a8c6-19e4-4e5b-948e-81186e882534.mp4',2,'2024-06-20',NULL,0),(72,'http://127.0.0.1:9000/blog/2024-06-18/c0248d66-8c30-46c7-857e-0037c0114955.mp4',2,'2024-06-19',NULL,0),(73,'http://127.0.0.1:9000/blog/2024-06-18/d23755cf-ee73-4609-9fdc-cbd42b07bdcc.mp4',2,'2024-06-19',NULL,0),(74,'http://127.0.0.1:9000/blog/admin-photo/20240621/e63de616bc194ccc8df804b2f18d0d18Snipaste_2024-01-31_19-12-57.png',2,'2024-06-21','2024-06-21',0),(75,'http://127.0.0.1:9000/blog/admin-photo/20240621/15a9d7597329408680782632cd24d77f微信图片_20230505110120.jpg',2,'2024-06-21',NULL,0),(76,'http://127.0.0.1:9000/blog/admin-photo/20240621/1b58d4a9aca248d1b4953b4a830f3e16微信图片_20230505110248.jpg',2,'2024-06-21',NULL,0),(77,'http://127.0.0.1:9000/blog/admin-photo/20240621/698213839a50475f9847eb5b1ceac747微信图片_20230505101147.jpg',2,'2024-06-21',NULL,0),(78,'http://127.0.0.1:9000/blog/admin-photo/20240623/30fd966a29fb4f40a6dde29337a648e1微信图片_20240618215033.jpg',2,'2024-06-23',NULL,0);
/*!40000 ALTER TABLE `photo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `photo_category`
--

DROP TABLE IF EXISTS `photo_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `photo_category` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) DEFAULT NULL COMMENT '分类名称',
  `count` int DEFAULT '0' COMMENT '分类下的照片数量',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  `cover` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photo_category`
--

LOCK TABLES `photo_category` WRITE;
/*!40000 ALTER TABLE `photo_category` DISABLE KEYS */;
INSERT INTO `photo_category` VALUES (1,'全部照片',27,'2024-06-16 06:16:53','2024-06-23 13:50:45',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/ee05d7365eea4fd5b35f9e5894100af3Snipaste_2024-06-17_12-51-44.png'),(2,'娱乐',0,'2024-06-16 06:17:20','2024-06-17 05:54:28',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/c6a50713fc8f4c139ce41fd8f63f6729Snipaste_2024-06-17_12-39-15.png'),(3,'旅游',3,'2024-06-16 06:17:50','2024-06-21 06:34:56',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/d56c36c39ecd48b480cb4d5f871ce4e6Snipaste_2024-06-17_12-52-29.png'),(4,'截图',0,'2024-06-16 06:18:08','2024-06-17 05:51:13',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/d6f9a870a8904fe7a2e786235786166c9a3aa6ff93534cd8ace541c00c625064_tplv-p14lwwcsbr-7.png'),(5,'壁纸',21,'2024-06-16 06:18:39','2024-06-18 10:16:38',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/d61f66885ab943f19063a3fd62ca5012Snipaste_2024-06-17_12-51-23.png'),(6,'知识',1,'2024-06-16 06:19:05','2024-06-21 06:37:11',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/a5fc2dc81f0a4d839592f4544c8322e6微信图片_20230924222827.jpg'),(7,'视频',6,'2024-06-16 06:19:29','2024-06-18 08:39:16',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/370080e5e3194df18ba0f7becaeddf49tx-bg.jpg'),(8,'好吃的',0,'2024-06-16 06:19:49','2024-06-17 05:55:14',0,'http://127.0.0.1:9000/blog/admin-photo-category/20240617/50412bdde7cf48a6b6cd5494405f3cfcSnipaste_2024-06-17_12-52-23.png');
/*!40000 ALTER TABLE `photo_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `photo_category_relation`
--

DROP TABLE IF EXISTS `photo_category_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `photo_category_relation` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `category_id` tinyint DEFAULT NULL COMMENT '分类id',
  `photo_id` tinyint DEFAULT NULL COMMENT '相册id',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photo_category_relation`
--

LOCK TABLES `photo_category_relation` WRITE;
/*!40000 ALTER TABLE `photo_category_relation` DISABLE KEYS */;
INSERT INTO `photo_category_relation` VALUES (26,5,26,'2024-06-17 04:49:35',NULL,0),(27,5,27,'2024-06-17 04:49:45',NULL,0),(28,5,28,'2024-06-17 04:50:26',NULL,0),(29,5,29,'2024-06-17 04:50:31',NULL,0),(30,5,30,'2024-06-17 04:52:47',NULL,0),(31,5,31,'2024-06-17 04:52:51',NULL,0),(32,5,32,'2024-06-17 04:52:57',NULL,0),(33,5,33,'2024-06-17 04:53:04',NULL,0),(34,5,34,'2024-06-17 04:53:10',NULL,0),(35,5,35,'2024-06-17 04:53:25',NULL,0),(36,5,36,'2024-06-17 04:53:33',NULL,0),(37,5,37,'2024-06-17 04:53:43',NULL,0),(38,5,38,'2024-06-17 04:53:49',NULL,0),(39,5,39,'2024-06-17 04:54:00',NULL,0),(40,5,40,'2024-06-17 04:54:10',NULL,0),(41,5,41,'2024-06-17 04:54:16',NULL,0),(42,5,42,'2024-06-17 04:54:22',NULL,0),(43,5,43,'2024-06-17 04:54:31',NULL,0),(44,5,44,'2024-06-17 04:54:47',NULL,0),(45,5,45,'2024-06-17 08:06:04',NULL,0),(46,5,46,'2024-06-17 08:06:07',NULL,0),(47,5,47,'2024-06-17 08:07:05',NULL,0),(48,1,48,'2024-06-17 08:36:51',NULL,0),(49,1,49,'2024-06-17 08:36:59',NULL,0),(50,5,50,'2024-06-17 08:39:16',NULL,0),(51,1,51,'2024-06-17 08:40:23',NULL,0),(52,1,52,'2024-06-17 08:41:34',NULL,0),(53,1,53,'2024-06-17 08:42:12',NULL,0),(54,1,54,'2024-06-17 09:07:12',NULL,0),(55,6,55,'2024-06-17 09:18:59',NULL,0),(64,7,64,'2024-06-18 07:12:51',NULL,0),(65,7,65,'2024-06-18 07:16:12',NULL,0),(66,7,66,'2024-06-18 07:16:18',NULL,0),(67,7,67,'2024-06-18 07:16:22',NULL,0),(68,7,68,'2024-06-18 07:16:27',NULL,0),(69,5,69,'2024-06-18 10:16:38',NULL,0),(70,7,70,'2024-06-18 10:26:06',NULL,0),(71,7,71,'2024-06-18 10:26:12',NULL,0),(72,7,72,'2024-06-18 10:26:18',NULL,0),(73,7,73,'2024-06-18 10:26:24',NULL,0),(74,6,74,'2024-06-21 06:27:43',NULL,0),(75,3,75,'2024-06-21 06:32:55',NULL,0),(76,3,76,'2024-06-21 06:33:37',NULL,0),(77,3,77,'2024-06-21 06:34:55',NULL,0),(78,1,78,'2024-06-23 13:50:44',NULL,0);
/*!40000 ALTER TABLE `photo_category_relation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request`
--

DROP TABLE IF EXISTS `request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request` (
  `id` bigint NOT NULL COMMENT 'id',
  `path` varchar(100) DEFAULT NULL COMMENT '请求路径',
  `count` int DEFAULT '0' COMMENT '请求数量',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request`
--

LOCK TABLES `request` WRITE;
/*!40000 ALTER TABLE `request` DISABLE KEYS */;
/*!40000 ALTER TABLE `request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `talk`
--

DROP TABLE IF EXISTS `talk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `talk` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `content` varchar(100) DEFAULT NULL COMMENT '说说内容',
  `like_count` int DEFAULT '0' COMMENT '该说说的点赞数量',
  `comment_count` int DEFAULT '0' COMMENT '说说的评论数量',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  `status` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talk`
--

LOCK TABLES `talk` WRITE;
/*!40000 ALTER TABLE `talk` DISABLE KEYS */;
INSERT INTO `talk` VALUES (1,'用心感受生活的每一个细节，发现身边的美好',1,3,'2024-06-19 04:50:59','2024-06-21 14:35:03',0,0),(2,'如果您只是简单地将文本、名称、点赞数和提交数',1,6,'2024-06-19 06:24:06','2024-06-21 14:31:16',0,0),(5,'测试发送说说',0,0,'2024-06-21 10:00:40','2024-06-21 10:05:11',1,0),(6,'测试多条图片的瘦瘦',0,0,'2024-06-21 10:04:24','2024-06-21 10:47:13',0,1),(7,'测试隐藏说说发送成功是否',1,0,'2024-06-21 10:11:07','2024-06-21 15:01:20',0,0),(8,'测试',0,0,'2024-07-04 02:05:07','2024-07-04 02:05:07',1,0);
/*!40000 ALTER TABLE `talk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `talk_comment`
--

DROP TABLE IF EXISTS `talk_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `talk_comment` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `content` varchar(100) DEFAULT NULL COMMENT '说说内容',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talk_comment`
--

LOCK TABLES `talk_comment` WRITE;
/*!40000 ALTER TABLE `talk_comment` DISABLE KEYS */;
INSERT INTO `talk_comment` VALUES (1,'第一条评论','2024-06-19 04:52:38','2024-06-19 04:52:39',1),(2,'第二条评论','2024-06-19 04:52:55','2024-06-19 04:52:58',1),(3,'第三条评论','2024-06-19 06:44:47','2024-06-19 06:44:49',0),(4,'第四条评论','2024-06-19 07:36:25','2024-06-19 07:36:26',0),(6,'动漫第一天','2024-06-19 13:21:57','2024-06-19 13:21:56',0),(7,'动漫第二条','2024-06-19 13:22:34','2024-06-19 13:22:34',0),(8,'动漫第三天','2024-06-19 13:26:25','2024-06-19 13:26:25',0),(9,'动漫第四天','2024-06-19 13:26:50','2024-06-19 13:26:50',0),(10,'动漫第五天','2024-06-19 13:51:29','2024-06-19 13:51:29',0),(11,'开始吃饭','2024-06-19 13:51:39','2024-06-19 13:51:38',0),(12,'吃法了','2024-06-19 13:51:45','2024-06-19 13:51:44',0),(13,'测试第一条说说留言','2024-06-21 10:06:52','2024-06-21 10:06:52',1),(14,'测试第一套','2024-06-21 10:07:20','2024-06-21 10:07:19',0),(15,'测试发送','2024-06-21 13:24:41','2024-06-21 13:24:40',0),(16,'测试发送2','2024-06-21 14:51:35','2024-06-21 14:51:34',0);
/*!40000 ALTER TABLE `talk_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `talk_comment_relation`
--

DROP TABLE IF EXISTS `talk_comment_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `talk_comment_relation` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `talk_id` int DEFAULT NULL COMMENT '说说id',
  `comment_id` int DEFAULT NULL COMMENT '评论id',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talk_comment_relation`
--

LOCK TABLES `talk_comment_relation` WRITE;
/*!40000 ALTER TABLE `talk_comment_relation` DISABLE KEYS */;
INSERT INTO `talk_comment_relation` VALUES (1,1,1,'2024-06-19 04:51:57','2024-06-19 04:51:58',1),(2,1,2,'2024-06-19 04:52:08','2024-06-19 04:52:09',1),(3,1,3,'2024-06-19 06:44:58','2024-06-19 06:44:59',0),(4,1,4,'2024-06-19 07:36:36','2024-06-19 07:36:37',0),(7,2,6,'2024-06-19 13:21:57','2024-06-19 13:21:56',0),(8,2,7,'2024-06-19 13:22:34','2024-06-19 13:22:34',0),(9,2,8,'2024-06-19 13:26:25','2024-06-19 13:26:25',0),(10,2,9,'2024-06-19 13:26:50','2024-06-19 13:26:50',0),(11,2,10,'2024-06-19 13:51:29','2024-06-19 13:51:29',0),(12,2,11,'2024-06-19 13:51:39','2024-06-19 13:51:38',0),(13,1,12,'2024-06-19 13:51:45','2024-06-19 13:51:44',0),(14,6,13,'2024-06-21 10:06:52','2024-06-21 10:06:52',1),(15,6,14,'2024-06-21 10:07:20','2024-06-21 10:07:19',0),(16,7,15,'2024-06-21 13:24:41','2024-06-21 13:24:40',0),(17,7,16,'2024-06-21 14:51:35','2024-06-21 14:51:34',0);
/*!40000 ALTER TABLE `talk_comment_relation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `talk_image`
--

DROP TABLE IF EXISTS `talk_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `talk_image` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `url` varchar(200) DEFAULT NULL COMMENT '图片的URl',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talk_image`
--

LOCK TABLES `talk_image` WRITE;
/*!40000 ALTER TABLE `talk_image` DISABLE KEYS */;
INSERT INTO `talk_image` VALUES (1,'https://p.qqan.com/up/2023-2/16766154157115232.jpg','2024-06-19 04:53:34','2024-06-19 04:53:35',0),(2,'https://p.qqan.com/up/2023-2/16766154156381208.jpg','2024-06-19 04:53:48','2024-06-19 04:53:49',0),(3,'https://p.qqan.com/up/2023-2/16766154151453977.jpg','2024-06-19 06:25:26','2024-06-19 06:25:27',0),(4,'http://127.0.0.1:9000/blog/admin-talkuser/20240621/eabffce2bd8243b8b58709b67f563f5bhao1.jpg','2024-06-21 10:00:40','2024-06-21 10:00:39',0),(5,'http://127.0.0.1:9000/blog/admin-talkuser/20240621/0aab02ec77cd47bd9ef66cd57fe7fb621.jpg','2024-06-21 10:04:24','2024-06-21 10:47:13',0),(6,'http://127.0.0.1:9000/blog/admin-talkuser/20240621/baee9694710647a5a4b0a7ff2d5eaf3dhao1.jpg','2024-06-21 10:04:24','2024-06-21 10:47:13',0),(7,'http://127.0.0.1:9000/blog/admin-talkuser/20240621/820fa9de9f0d4f048ff174b76ac189471.jpg','2024-06-21 10:11:07','2024-06-21 13:24:27',0),(8,'http://127.0.0.1:9000/blog/admin-talkuser/20240621/feac23219a4b414f868a85dc9217c758Snipaste_2024-01-31_19-12-57.png','2024-06-21 10:11:07','2024-06-21 13:24:27',0),(16,'http://127.0.0.1:9000/blog/admin-talkuser/20240621/8a0cebb3504545aaa9a63ed46ff9e2cfhao1.jpg','2024-06-21 13:23:31','2024-06-21 13:24:27',0);
/*!40000 ALTER TABLE `talk_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `talk_url_relation`
--

DROP TABLE IF EXISTS `talk_url_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `talk_url_relation` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `talk_id` int DEFAULT NULL COMMENT '说说id',
  `url_id` int DEFAULT NULL COMMENT '图片id',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talk_url_relation`
--

LOCK TABLES `talk_url_relation` WRITE;
/*!40000 ALTER TABLE `talk_url_relation` DISABLE KEYS */;
INSERT INTO `talk_url_relation` VALUES (1,1,1,'2024-06-19 04:54:20','2024-06-19 04:54:21',0),(2,1,2,'2024-06-19 04:54:30','2024-06-19 04:54:31',0),(3,2,3,'2024-06-19 06:25:43','2024-06-19 06:25:44',0),(4,5,4,'2024-06-21 10:00:40','2024-06-21 10:00:39',0),(5,6,5,'2024-06-21 10:04:24','2024-06-21 10:04:24',0),(6,6,6,'2024-06-21 10:04:24','2024-06-21 10:04:24',0),(7,7,7,'2024-06-21 10:11:07','2024-06-21 10:11:06',0),(8,7,8,'2024-06-21 10:11:07','2024-06-21 10:11:06',0),(9,7,16,'2024-06-21 13:23:31','2024-06-21 13:23:30',0);
/*!40000 ALTER TABLE `talk_url_relation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `talk_user`
--

DROP TABLE IF EXISTS `talk_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `talk_user` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_url` varchar(200) DEFAULT NULL COMMENT '说说头像',
  `name` varchar(20) DEFAULT NULL COMMENT '说说名称',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talk_user`
--

LOCK TABLES `talk_user` WRITE;
/*!40000 ALTER TABLE `talk_user` DISABLE KEYS */;
INSERT INTO `talk_user` VALUES (1,'https://img0.baidu.com/it/u=671112370,873229032&fm=253&fmt=auto&app=120&f=JPEG?w=500&h=500','测试用户','2024-06-19 04:55:25','2024-06-19 04:55:26',0),(2,'http://localhost:9777/src/assets/images/tx.jpg','豪啊','2024-06-19 07:34:29','2024-06-19 07:34:30',0),(8,'http://127.0.0.1:9000/blog/admin-talkuser-avatar/20240619/3e962a140b214b3bb97eb8115a7f3bf50fa69a0a6a4c4dfdbdd26d00508c6b05.jpeg','蓝色怪物','2024-06-19 09:54:38','2024-06-19 09:54:38',0),(9,'http://127.0.0.1:9000/blog/admin-talkuser-avatar/20240619/72786e1f86634107aa8737a4cfeabdec4cec82b7892b5657a56fe2a19fa6866d.jpeg','绿色怪物','2024-06-19 10:03:00','2024-06-19 10:02:59',0),(10,'http://127.0.0.1:9000/blog/admin-talkuser-avatar/20240619/7990070cbe044f4b8f1f138131df92cf52ad173f027a2059ac46c9e8f92cb98b.jpeg','地球','2024-06-19 11:00:13','2024-06-19 11:00:12',0),(11,'http://127.0.0.1:9000/blog/admin-talkuser-avatar/20240619/9fbfb5de4b7c48f9b038f8a64b3fd0b14cec82b7892b5657a56fe2a19fa6866d.jpeg','路不平','2024-06-19 12:10:02','2024-06-19 12:10:02',0),(12,'http://127.0.0.1:9000/blog/admin-talkuser-avatar/20240619/84d42df3e0e74436a6be7b990976b9e8mt-sc.jpg','动漫','2024-06-19 12:52:56','2024-06-19 12:52:55',0),(13,'http://127.0.0.1:9000/blog/admin-talkuser-avatar/20240621/90f532141e7049be84690ee6c71fdd40v2-be29866ed676c51baa568321a14f8546_r.jpg','说说完结','2024-06-21 15:01:16','2024-06-21 15:01:15',1);
/*!40000 ALTER TABLE `talk_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technology`
--

DROP TABLE IF EXISTS `technology`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technology` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) DEFAULT NULL COMMENT '名称',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technology`
--

LOCK TABLES `technology` WRITE;
/*!40000 ALTER TABLE `technology` DISABLE KEYS */;
INSERT INTO `technology` VALUES (1,'Java','2024-07-02 04:01:39','2024-07-02 04:01:40',0),(2,'Css','2024-07-02 04:09:51',NULL,0),(3,'Html','2024-07-02 04:10:27',NULL,0),(5,'JavaScript','2024-07-02 04:11:11',NULL,0),(7,'Vue','2024-07-02 04:12:27',NULL,0),(8,'测试删除1','2024-07-02 04:12:39',NULL,1),(9,'测试删除2','2024-07-02 04:13:40',NULL,0),(12,'Node','2024-07-02 05:31:57',NULL,0);
/*!40000 ALTER TABLE `technology` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upload_task`
--

DROP TABLE IF EXISTS `upload_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upload_task` (
  `id` bigint DEFAULT NULL,
  `upload_id` varchar(255) DEFAULT NULL,
  `file_identifier` varchar(500) DEFAULT NULL,
  `file_name` varchar(500) DEFAULT NULL,
  `bucket_name` varchar(255) DEFAULT NULL,
  `object_key` varchar(500) DEFAULT NULL,
  `total_size` bigint DEFAULT NULL,
  `chunk_size` bigint DEFAULT NULL,
  `chunk_num` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upload_task`
--

LOCK TABLES `upload_task` WRITE;
/*!40000 ALTER TABLE `upload_task` DISABLE KEYS */;
INSERT INTO `upload_task` VALUES (1802962664079503361,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLjY3NmNjMjY2LWFlZGEtNDk1Zi1hNGFmLThmNzViNzE3YmIxNQ','56fbbbc434881d085910a98eb1a23c99','01_面试题_jvm的组成_ev（微信 itcodeba）.mp4','blog','2024-06-18/d6c793a5-8d38-4748-8595-a5a3b6fbb268.mp4',22131607,5242880,5),(1802963507130413057,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLjcwMWFlZDhkLWFkYWYtNGU2Zi1iZGZiLTI0YzAzN2MxMzBlOA','a4e4f7b74388bbc30e0cd209d9703a36','02_面试题_运行时数据区_介绍_ev（微信 itcodeba）.mp4','blog','2024-06-18/93611e0e-6226-4780-837e-4cf30d87cd02.mp4',22646306,5242880,5),(1802963529632854018,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLmVhMDcyOWZkLTM2ODYtNGM4OC05OGQzLWYyNDc3ZGI5ZTAzNw','68da080e5907859e963456141697cc53','03_面试题_运行时数据区_虚拟机栈_ev（微信 itcodeba）.mp4','blog','2024-06-18/02778aff-f32f-41fb-bf02-9550d51b899a.mp4',36898803,5242880,8),(1802963549832622082,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLjlmNDViNWM2LWM0MDgtNGVmNi05OTdhLTIwYjMxZGFkMjljMQ','60df5e5142007ace4459741fd5ee54b1','04_面试题_运行时数据区_堆和方法区_ev（微信 itcodeba）.mp4','blog','2024-06-18/1d98fb1b-782a-412c-8b71-2a11fe57135c.mp4',26252273,5242880,6),(1802963569403244546,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLjUzOWNhMDgxLTcxNzQtNGNlMy05NmM1LWE0OWRkN2EwYTZjMg','9d1e2c6e77650ff9ac4d703effac30fa','05_面试题_垃圾回收_可达性分析_ev（微信 itcodeba）.mp4','blog','2024-06-18/aeaf170b-8130-4113-8018-cd1a0fc125c9.mp4',30525657,5242880,6),(1803011295637676033,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLjU3NTJhNjJlLWQwODYtNDgyMi04NDVmLTM0ZjA4ZDYzYmNkMQ','3775f10fdb763a89d9b79c7b899e176f','12_面试题_JVM常见问题_CPU飙高排查_ev（微信 itcodeba）.mp4','blog','2024-06-18/5b9f6bef-ac0b-4dc4-946e-fa0c87cb3bfd.mp4',83711170,5242880,16),(1803011323127144449,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLmMwODVmNjMzLTRiNjItNDkzMy1hNzMxLWM2OWI1MTg2ZjMzYg','0ed5d7620aeb7733c7506d39b04adf00','11_面试题_JVM常见问题_OOM排查_ev（微信 itcodeba）.mp4','blog','2024-06-18/7978a8c6-19e4-4e5b-948e-81186e882534.mp4',91420887,5242880,18),(1803011348372660225,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLmY4ODI1YjJlLTk0N2QtNDVkNS04ZWM1LWEyZTQ4NjA3MDI4YQ','dc22f0dc2876f04bc07c1c7a165fbf75','06_面试题_垃圾回收_基础算法_ev（微信 itcodeba）.mp4','blog','2024-06-18/c0248d66-8c30-46c7-857e-0037c0114955.mp4',28075163,5242880,6),(1803011369864273921,'MTMwZDVhYWItZmZhNi00ODQ4LWIwODctNzk3YjMwM2IyYWJjLjFmYjM4ODI3LTMxNDAtNGRlOC04NDM1LTY0MjFmMTBmOGNiZg','29d09ac76cfcf8281041326b3dbde55d','09_面试题_类加载_加载流程_ev（微信 itcodeba）.mp4','blog','2024-06-18/d23755cf-ee73-4609-9fdc-cbd42b07bdcc.mp4',31906232,5242880,7);
/*!40000 ALTER TABLE `upload_task` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_comment_relation`
--

DROP TABLE IF EXISTS `user_comment_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_comment_relation` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int DEFAULT NULL COMMENT '用户的id',
  `comment_id` int DEFAULT NULL COMMENT '用户评论的id',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_comment_relation`
--

LOCK TABLES `user_comment_relation` WRITE;
/*!40000 ALTER TABLE `user_comment_relation` DISABLE KEYS */;
INSERT INTO `user_comment_relation` VALUES (1,1,1,'2024-06-19 04:58:16','2024-06-19 04:58:17',1),(2,1,2,'2024-06-19 04:58:25','2024-06-19 04:58:26',1),(3,1,3,'2024-06-19 07:34:13','2024-06-19 07:34:14',0),(4,1,4,'2024-06-19 07:37:02','2024-06-19 07:37:05',0),(6,12,6,'2024-06-19 13:21:57','2024-06-19 13:21:56',0),(7,12,7,'2024-06-19 13:22:34','2024-06-19 13:22:34',0),(8,12,8,'2024-06-19 13:26:25','2024-06-19 13:26:25',0),(9,12,9,'2024-06-19 13:26:50','2024-06-19 13:26:50',0),(10,12,10,'2024-06-19 13:51:29','2024-06-19 13:51:29',0),(11,12,11,'2024-06-19 13:51:39','2024-06-19 13:51:38',0),(12,12,12,'2024-06-19 13:51:45','2024-06-19 13:51:44',0),(13,12,13,'2024-06-21 10:06:52','2024-06-21 10:06:52',1),(14,12,14,'2024-06-21 10:07:20','2024-06-21 10:07:19',0),(15,12,15,'2024-06-21 13:24:41','2024-06-21 13:24:40',0),(16,12,16,'2024-06-21 14:51:35','2024-06-21 14:51:34',0);
/*!40000 ALTER TABLE `user_comment_relation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitor`
--

DROP TABLE IF EXISTS `visitor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitor` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `time` varchar(20) DEFAULT NULL COMMENT '访问日期',
  `count` int DEFAULT '0' COMMENT '每日访问数量',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT (now()) COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitor`
--

LOCK TABLES `visitor` WRITE;
/*!40000 ALTER TABLE `visitor` DISABLE KEYS */;
INSERT INTO `visitor` VALUES (1,'2024-06-27',10,'2024-07-04 02:23:24','2024-07-04 02:23:25'),(2,'2024-06-28',60,'2024-07-04 02:23:24','2024-07-04 02:23:25'),(3,'2024-06-29',12,'2024-07-04 02:23:24','2024-07-04 02:23:25'),(4,'2024-06-30',2,'2024-07-04 02:23:24','2024-07-04 02:23:25'),(5,'2024-07-01',34,'2024-07-04 02:23:24','2024-07-04 02:23:25'),(6,'2024-07-02',12,'2024-07-04 02:23:24','2024-07-04 02:23:25'),(7,'2024-07-03',45,'2024-07-04 02:23:24','2024-07-04 02:23:25'),(8,'2024-07-04',23,'2024-07-04 02:23:24','2024-07-04 02:23:25');
/*!40000 ALTER TABLE `visitor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `website`
--

DROP TABLE IF EXISTS `website`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `website` (
  `id` tinyint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `avatar` varchar(200) DEFAULT NULL COMMENT '个人头像',
  `background` varchar(200) DEFAULT NULL COMMENT '个人背景',
  `signature` varchar(20) DEFAULT NULL COMMENT '个人签名',
  `footer_signature` varchar(80) DEFAULT NULL COMMENT '底部签名',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `website`
--

LOCK TABLES `website` WRITE;
/*!40000 ALTER TABLE `website` DISABLE KEYS */;
INSERT INTO `website` VALUES (1,'http://127.0.0.1:9000/blog/admin-website-avatar/20240629/b37706fe33234ef691a0bfe2567dab5atx.jpg','http://127.0.0.1:9000/blog/admin-website-bg/20240629/8809064b35c64ae780450f5c5f7321b1tx-bg.jpg','生活原本沉闷，但跑起来就会有风!','人间烟火，是温柔的力量源泉。如同寻常日子里千丝万缕的柔光， 朴素、温和、同呼吸一般自然。若有什么可以称得上理\n所当然，那便是，万物之于自然;烟火之于人间。晚安~','2024-06-29 09:17:51','2024-06-29 09:48:33',0);
/*!40000 ALTER TABLE `website` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-07-06 15:38:28
