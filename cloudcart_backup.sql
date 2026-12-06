-- MySQL dump 10.13  Distrib 26.10.0, for Win64 (x86_64)
--
-- Host: localhost    Database: user_db
-- ------------------------------------------------------
-- Server version	26.10.0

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
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '08b9fd25-f001-11f1-8990-28f10e3ca775:1-211';

--
-- Current Database: `user_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `user_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `user_db`;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('22ec45fa-9563-48eb-9537-e5b9f702e987','gondshai@gmail.com','shailesh gond','pass@1234'),('9b9f7883-6323-4635-9cae-0d0b9e3e8778','cloudcarttest@gmail.com','CloudCart Test','123456'),('a8307d14-c7bb-41d6-8b97-9a8098d62227','testcustomer@gmail.com','Test Customer',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'user_db'
--

--
-- Dumping routines for database 'user_db'
--

--
-- Current Database: `product_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `product_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `product_db`;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` varchar(255) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` double NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES ('p-100','Accessories','Durable 20L backpack','Everyday Backpack',39.99,'/products/backpack.png'),('p-101','Electronics','Over-ear Bluetooth headphones','Wireless Headphones',79,'/products/headphones.png'),('p-102','Home','Minimal 350ml ceramic mug','Ceramic Coffee Mug',12.5,'/products/mug.png'),('p-103','Fashion','Lightweight daily running shoes','Running Sneakers',64.95,'/products/sneakers.png'),('p-104','Electronics','Fitness tracking smartwatch','Smart Watch',4999,'/products/smartwatch.png'),('p-105','Electronics','Ergonomic wireless mouse','Wireless Mouse',899,'/products/wireless-mouse.png'),('p-106','Electronics','RGB mechanical keyboard','Mechanical Keyboard',2499,'/products/keyboard.png'),('p-107','Electronics','Portable wireless speaker','Bluetooth Speaker',1799,'/products/speaker.png'),('p-108','Accessories','Adjustable aluminium laptop stand','Laptop Stand',1299,'/products/laptop-stand.png'),('p-109','Home','Reusable stainless steel bottle','Travel Bottle',599,'/products/bottle.png'),('p-110','Home','Modern LED desk lamp','Desk Lamp',1499,'/products/desk-lamp.png'),('p-111','Home','Minimal modern table clock','Table Clock',799,'/products/clock.png'),('p-112','Fashion','Classic UV protection sunglasses','Sunglasses',1199,'/products/sunglasses.png'),('p-113','Fashion','Minimal everyday leather wallet','Leather Wallet',999,'/products/wallet.png'),('p-114','Fashion','Premium cotton casual t-shirt','Casual T-Shirt',699,'/products/tshirt.png'),('p-115','Fashion','Comfortable sports running shoes','Sports Shoes',3499,'/products/sports-shoes.png'),('p-116','Fitness','Non-slip exercise yoga mat','Yoga Mat',899,'/products/yoga-mat.png'),('p-117','Fitness','Home workout dumbbell set','Dumbbell Set',1999,'/products/dumbbells.png'),('p-118','Sports','Durable training football','Football',799,'/products/football.png'),('p-119','Stationery','Premium ruled notebook set','Notebook Set',399,'/products/notebooks.png'),('p-120','Stationery','Smooth writing premium pen set','Pen Set',299,'/products/pens.png'),('p-121','Accessories','Compact everyday organizer pouch','Backpack Pouch',499,'/products/pouch.png'),('p-122','Fitness','Lightweight reusable water bottle','Water Bottle',449,'/products/water-bottle.png'),('p-123','Electronics','Adjustable portable camera tripod','Camera Tripod',1899,'/products/tripod.png');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'product_db'
--

--
-- Dumping routines for database 'product_db'
--

--
-- Current Database: `cart_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cart_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `cart_db`;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `id` varchar(255) NOT NULL,
  `product_id` varchar(255) NOT NULL,
  `quantity` int NOT NULL,
  `user_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cart_user_product` (`user_id`,`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES ('4678446a-4a5a-4880-a077-69d2827ac9b3','p-101',1,'customer-123'),('c4b3d3ae-47ef-4778-9864-e724153423c0','p-100',1,'a8307d14-c7bb-41d6-8b97-9a8098d62227'),('cecc6295-b5e4-4d29-9a47-31b6b993625f','p-101',1,'a8307d14-c7bb-41d6-8b97-9a8098d62227'),('d0e9e1c7-9d3a-427a-9d8e-d6f5d7ecce65','p-100',1,'22ec45fa-9563-48eb-9537-e5b9f702e987'),('e7121158-3137-4b7b-b160-12f5fa808a7f','p-103',1,'a8307d14-c7bb-41d6-8b97-9a8098d62227');
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'cart_db'
--

--
-- Dumping routines for database 'cart_db'
--

--
-- Current Database: `inventory_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `inventory_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `inventory_db`;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `product_id` varchar(255) NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES ('p-100',21),('p-101',13),('p-102',46),('p-103',20),('p-104',50),('p-105',50),('p-106',50),('p-107',50),('p-108',50),('p-109',50),('p-110',50),('p-111',50),('p-112',50),('p-113',50),('p-114',50),('p-115',49),('p-116',50),('p-117',50),('p-118',50),('p-119',50),('p-120',50),('p-121',50),('p-122',50),('p-123',50);
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'inventory_db'
--

--
-- Dumping routines for database 'inventory_db'
--

--
-- Current Database: `order_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `order_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `order_db`;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `order_details` json DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('33ded874-bc14-4045-b621-051081e6788b','2026-12-06 09:57:29.606264','{\"items\": [{\"price\": 64.95, \"quantity\": 1, \"subtotal\": 64.95, \"productId\": \"p-103\", \"productName\": \"Running Sneakers\"}, {\"price\": 12.5, \"quantity\": 1, \"subtotal\": 12.5, \"productId\": \"p-102\", \"productName\": \"Ceramic Coffee Mug\"}, {\"price\": 79.0, \"quantity\": 1, \"subtotal\": 79.0, \"productId\": \"p-101\", \"productName\": \"Wireless Headphones\"}, {\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"22ec45fa-9563-48eb-9537-e5b9f702e987\", \"totalAmount\": 236.43}','CONFIRMED','22ec45fa-9563-48eb-9537-e5b9f702e987'),('4ea3d1d9-31ab-4c91-b3fa-6a72aeeded74','2026-12-04 19:46:17.639602','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"totalAmount\": 79.98}','PENDING_PAYMENT','customer-123'),('51c208c0-7d8d-4185-9422-8a4538ded16c','2026-12-04 20:16:12.560371','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"totalAmount\": 79.98}','PENDING_PAYMENT','customer-123'),('526f6a84-51a4-4f8a-adb5-7d7eb4407651','2026-12-05 11:24:12.291643','{\"items\": [{\"price\": 79.0, \"quantity\": 1, \"subtotal\": 79.0, \"productId\": \"p-101\", \"productName\": \"Wireless Headphones\"}, {\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"a8307d14-c7bb-41d6-8b97-9a8098d62227\", \"totalAmount\": 158.98}','CONFIRMED','a8307d14-c7bb-41d6-8b97-9a8098d62227'),('59b42766-6486-41c6-b8f2-f5251a2217c1','2026-12-05 13:27:46.413336','{\"items\": [{\"price\": 64.95, \"quantity\": 1, \"subtotal\": 64.95, \"productId\": \"p-103\", \"productName\": \"Running Sneakers\"}, {\"price\": 12.5, \"quantity\": 2, \"subtotal\": 25.0, \"productId\": \"p-102\", \"productName\": \"Ceramic Coffee Mug\"}, {\"price\": 39.99, \"quantity\": 1, \"subtotal\": 39.99, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"22ec45fa-9563-48eb-9537-e5b9f702e987\", \"totalAmount\": 129.94}','CONFIRMED','22ec45fa-9563-48eb-9537-e5b9f702e987'),('5b0593ef-ca5d-4ef0-8f6c-d00d3ade0fa2','2026-12-04 19:56:22.060807','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"totalAmount\": 79.98}','PENDING_PAYMENT','customer-123'),('753f7225-380e-4a19-924f-a80ad361514e','2026-12-05 08:14:18.380417','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"outcome\": \"success\", \"totalAmount\": 79.98}','CONFIRMED','customer-123'),('7feff78b-252a-45af-8563-bd98801fa64d','2026-12-04 18:45:26.734393','{\"items\": [{\"quantity\": 2, \"productId\": \"p-100\"}], \"userId\": \"customer-123\", \"totalAmount\": 79.98}','PROCESSING','customer-123'),('92802c78-86fd-4c35-afd7-026d441c676e','2026-12-04 19:46:45.926900','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"totalAmount\": 79.98}','PENDING_PAYMENT','customer-123'),('94a7bc5f-f870-4cf3-9f8b-221bbb49b254','2026-12-04 19:32:36.428086','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"totalAmount\": 79.98}','PENDING_PAYMENT','customer-123'),('9d4d5716-06c2-4862-9416-bc6ffdab99c2','2026-12-05 08:16:26.609407','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"outcome\": \"fail\", \"totalAmount\": 79.98}','PAYMENT_FAILED','customer-123'),('9ed68744-2636-4c0e-a50b-4b030f249269','2026-12-05 08:59:58.462098','{\"items\": [{\"price\": 39.99, \"quantity\": 1, \"subtotal\": 39.99, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"a8307d14-c7bb-41d6-8b97-9a8098d62227\", \"outcome\": \"success\", \"totalAmount\": 39.99}','CONFIRMED','a8307d14-c7bb-41d6-8b97-9a8098d62227'),('cc80585d-db80-4f38-88e7-7ae6d59248a7','2026-12-05 09:32:35.068811','{\"items\": [{\"price\": 79.0, \"quantity\": 1, \"subtotal\": 79.0, \"productId\": \"p-101\", \"productName\": \"Wireless Headphones\"}, {\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"a8307d14-c7bb-41d6-8b97-9a8098d62227\", \"totalAmount\": 158.98}','CONFIRMED','a8307d14-c7bb-41d6-8b97-9a8098d62227'),('d7b8ad4a-323f-4f20-8d4f-bddc945e1f0d','2026-12-05 08:28:52.236395','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"outcome\": \"fail\", \"totalAmount\": 79.98}','PAYMENT_FAILED','customer-123'),('f060210f-1d7d-4043-8bba-055fa1cb25ca','2026-12-04 19:54:03.781743','{\"items\": [{\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"customer-123\", \"totalAmount\": 79.98}','PENDING_PAYMENT','customer-123'),('f55361d5-deac-431e-b91e-7f23d8e55e75','2026-12-06 10:58:16.918445','{\"items\": [{\"price\": 3499.0, \"quantity\": 1, \"subtotal\": 3499.0, \"productId\": \"p-115\", \"productName\": \"Sports Shoes\"}, {\"price\": 12.5, \"quantity\": 1, \"subtotal\": 12.5, \"productId\": \"p-102\", \"productName\": \"Ceramic Coffee Mug\"}, {\"price\": 79.0, \"quantity\": 1, \"subtotal\": 79.0, \"productId\": \"p-101\", \"productName\": \"Wireless Headphones\"}], \"userId\": \"22ec45fa-9563-48eb-9537-e5b9f702e987\", \"totalAmount\": 3590.5}','CONFIRMED','22ec45fa-9563-48eb-9537-e5b9f702e987'),('f5ae9c5c-1606-40f5-aae8-38802cce563f','2026-12-05 09:19:40.231339','{\"items\": [{\"price\": 79.0, \"quantity\": 1, \"subtotal\": 79.0, \"productId\": \"p-101\", \"productName\": \"Wireless Headphones\"}, {\"price\": 39.99, \"quantity\": 2, \"subtotal\": 79.98, \"productId\": \"p-100\", \"productName\": \"Everyday Backpack\"}], \"userId\": \"a8307d14-c7bb-41d6-8b97-9a8098d62227\", \"totalAmount\": 158.98000000000002}','CONFIRMED','a8307d14-c7bb-41d6-8b97-9a8098d62227');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'order_db'
--

--
-- Dumping routines for database 'order_db'
--

--
-- Current Database: `payment_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `payment_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `payment_db`;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `message` varchar(255) NOT NULL,
  `mode` varchar(255) NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES ('29c77d8e-dbca-4885-ae1f-a5c5ca40e728','2026-12-05 09:19:40.507636','Mock payment approved','MOCK','f5ae9c5c-1606-40f5-aae8-38802cce563f','SUCCESS'),('30b0e81d-8e36-44db-b91c-31910a90dae4','2026-12-06 10:58:29.869663','Mock payment approved','MOCK','f55361d5-deac-431e-b91e-7f23d8e55e75','SUCCESS'),('47a3ad28-dafa-46d1-bb3a-570a0534096c','2026-12-05 11:24:22.000772','Mock payment approved','MOCK','526f6a84-51a4-4f8a-adb5-7d7eb4407651','SUCCESS'),('4fc93202-a292-4124-bae4-17ae27d330a4','2026-12-04 19:03:41.771869','Mock payment declined','MOCK','7fef7f8b-252a-45af-8563-bd98801fa64d','FAILED'),('5d322a45-f3c8-4291-a3f5-d7e6f8750f80','2026-12-05 13:28:05.864419','Mock payment approved','MOCK','59b42766-6486-41c6-b8f2-f5251a2217c1','SUCCESS'),('79e77651-c5ee-4e8e-a80e-9c6585427c86','2026-12-05 08:28:54.149448','Mock payment declined','MOCK','d7b8ad4a-323f-4f20-8d4f-bddc945e1f0d','FAILED'),('7fa86fb4-013a-41fd-9ee9-9d3567edf863','2026-12-05 09:32:35.342118','Mock payment approved','MOCK','cc80585d-db80-4f38-88e7-7ae6d59248a7','SUCCESS'),('86988a03-a2ae-43b5-bffa-681467db9bba','2026-12-06 09:58:02.059961','Mock payment approved','MOCK','33ded874-bc14-4045-b621-051081e6788b','SUCCESS'),('99b40a42-cccb-4d09-9c9a-0912a83124d8','2026-12-05 08:14:19.915943','Mock payment approved','MOCK','753f7225-380e-4a19-924f-a80ad361514e','SUCCESS'),('ca061a8d-e0c5-4236-b506-a7f0ab95cf4a','2026-12-05 08:16:26.795290','Mock payment declined','MOCK','9d4d5716-06c2-4862-9416-bc6ffdab99c2','FAILED'),('ce400006-04b7-4943-8e76-592748885501','2026-12-04 19:02:41.566741','Mock payment approved','MOCK','7fef7f8b-252a-45af-8563-bd98801fa64d','SUCCESS'),('f764c800-fc44-495d-8f34-751c9533a527','2026-12-05 08:59:58.915983','Mock payment approved','MOCK','9ed68744-2636-4c0e-a50b-4b030f249269','SUCCESS');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'payment_db'
--

--
-- Dumping routines for database 'payment_db'
--
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 23:04:15
