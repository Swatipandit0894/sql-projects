-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ayurvedic_db
-- ------------------------------------------------------
-- Server version	8.0.38

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `diseases`
--

DROP TABLE IF EXISTS `diseases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diseases` (
  `id` int NOT NULL AUTO_INCREMENT,
  `disease_name` varchar(255) DEFAULT NULL,
  `symptoms` text,
  `herbal_medicine` text,
  `home_remedy` text,
  `how_it_works` text,
  `how_to_use` text,
  `dosage` text,
  `severity` enum('Mild','Moderate','Severe') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diseases`
--

LOCK TABLES `diseases` WRITE;
/*!40000 ALTER TABLE `diseases` DISABLE KEYS */;
/*!40000 ALTER TABLE `diseases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_profiles`
--

DROP TABLE IF EXISTS `doctor_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_profiles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `clinicAddress` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `fees` int DEFAULT NULL,
  `availableSlots` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`userId`),
  CONSTRAINT `doctor_profiles_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_profiles`
--

LOCK TABLES `doctor_profiles` WRITE;
/*!40000 ALTER TABLE `doctor_profiles` DISABLE KEYS */;
/*!40000 ALTER TABLE `doctor_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `herbal_plants`
--

DROP TABLE IF EXISTS `herbal_plants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `herbal_plants` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `scientific_name` varchar(150) DEFAULT NULL,
  `benefits` text,
  `image_url` varchar(500) DEFAULT NULL,
  `wikipedia_link` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `herbal_plants`
--

LOCK TABLES `herbal_plants` WRITE;
/*!40000 ALTER TABLE `herbal_plants` DISABLE KEYS */;
INSERT INTO `herbal_plants` VALUES (1,'Tulsi','Ocimum sanctum','Boosts immunity, relieves stress, improves digestion.','https://upload.wikimedia.org/wikipedia/commons/6/6b/Tulsi_leaves.jpg',NULL),(2,'Neem','Azadirachta indica','Anti-bacterial, purifies blood, treats skin disorders.','https://upload.wikimedia.org/wikipedia/commons/3/3b/Neem_leaves.jpg',NULL),(3,'Amla','Phyllanthus emblica','Rich in Vitamin C, improves digestion, boosts immunity.','https://upload.wikimedia.org/wikipedia/commons/0/03/Indian_Gooseberry_%28Amla%29.jpg',NULL),(4,'Ashwagandha','Withania somnifera','Reduces stress, improves energy levels, boosts brain function.','https://upload.wikimedia.org/wikipedia/commons/4/4c/Ashwagandha.jpg',NULL),(5,'Giloy','Tinospora cordifolia','Boosts immunity, fights infections, improves digestion.','https://upload.wikimedia.org/wikipedia/commons/d/db/Tinospora_cordifolia.jpg',NULL),(6,'Brahmi','Bacopa monnieri','Enhances memory, reduces anxiety, promotes brain health.','https://upload.wikimedia.org/wikipedia/commons/3/3b/Brahmi_Plant.jpg',NULL),(7,'Shatavari','Asparagus racemosus','Supports female reproductive health, boosts immunity.','https://upload.wikimedia.org/wikipedia/commons/e/e2/Shatavari.jpg',NULL),(8,'Arjuna','Terminalia arjuna','Strengthens the heart, regulates blood pressure.','https://upload.wikimedia.org/wikipedia/commons/5/5c/Arjuna_Terminalia_arjuna.jpg',NULL),(9,'Haritaki','Terminalia chebula','Improves digestion, detoxifies body, boosts brain function.','https://upload.wikimedia.org/wikipedia/commons/2/2e/Haritaki.jpg',NULL),(10,'Baheda','Terminalia bellirica','Treats respiratory disorders, improves digestion.','https://upload.wikimedia.org/wikipedia/commons/3/39/Baheda.jpg',NULL),(11,'Triphala','Blend of Amla, Haritaki, Baheda','Aids digestion, detoxifies body, promotes longevity.','https://upload.wikimedia.org/wikipedia/commons/1/1e/Triphala.jpg',NULL),(12,'Guduchi','Tinospora cordifolia','Boosts immunity, anti-inflammatory, good for diabetes.','https://upload.wikimedia.org/wikipedia/commons/4/4e/Guduchi.jpg',NULL),(13,'Manjistha','Rubia cordifolia','Purifies blood, promotes healthy skin.','https://upload.wikimedia.org/wikipedia/commons/7/7d/Manjistha.jpg',NULL),(14,'Yashtimadhu','Glycyrrhiza glabra','Treats cough, improves digestion, relieves ulcers.','https://upload.wikimedia.org/wikipedia/commons/4/40/Yashtimadhu.jpg',NULL),(15,'Moringa','Moringa oleifera','Rich in nutrients, reduces inflammation, lowers cholesterol.','https://upload.wikimedia.org/wikipedia/commons/9/9e/Moringa.jpg',NULL),(16,'Bhringraj','Eclipta prostrata','Promotes hair growth, reduces stress, good for liver.','https://upload.wikimedia.org/wikipedia/commons/3/3e/Bhringraj.jpg',NULL),(17,'Kapur','Cinnamomum camphora','Relieves pain, treats skin irritation.','https://upload.wikimedia.org/wikipedia/commons/6/6b/Kapur.jpg',NULL),(18,'Guggul','Commiphora wightii','Lowers cholesterol, promotes weight loss.','https://upload.wikimedia.org/wikipedia/commons/2/2b/Guggul.jpg',NULL),(19,'Nagkesar','Mesua ferrea','Treats bleeding disorders, good for skin.','https://upload.wikimedia.org/wikipedia/commons/3/3c/Nagkesar.jpg',NULL),(20,'Jatamansi','Nardostachys jatamansi','Reduces stress, improves sleep, good for brain.','https://upload.wikimedia.org/wikipedia/commons/4/40/Jatamansi.jpg',NULL),(21,'Shankhpushpi','Convolvulus pluricaulis','Enhances memory, reduces anxiety.','https://upload.wikimedia.org/wikipedia/commons/3/3c/Shankhpushpi.jpg',NULL),(22,'Chirata','Swertia chirata','Good for liver, fights infections.','https://upload.wikimedia.org/wikipedia/commons/6/69/Chirata.jpg',NULL),(23,'Punarnava','Boerhavia diffusa','Treats kidney disorders, reduces swelling.','https://upload.wikimedia.org/wikipedia/commons/1/1f/Punarnava.jpg',NULL),(24,'Kalmegh','Andrographis paniculata','Boosts immunity, treats liver disorders.','https://upload.wikimedia.org/wikipedia/commons/5/5f/Kalmegh.jpg',NULL),(25,'Rasna','Pluchea lanceolata','Reduces joint pain, treats arthritis.','https://upload.wikimedia.org/wikipedia/commons/6/60/Rasna.jpg',NULL),(26,'Vasaka','Justicia adhatoda','Treats cough, improves respiratory health.','https://upload.wikimedia.org/wikipedia/commons/4/4f/Vasaka.jpg',NULL),(27,'Patharchatta','Bryophyllum pinnatum','Treats kidney stones, improves kidney health.','https://upload.wikimedia.org/wikipedia/commons/9/9f/Patharchatta.jpg',NULL),(28,'Bala','Sida cordifolia','Boosts energy, improves muscle strength.','https://upload.wikimedia.org/wikipedia/commons/5/5b/Bala.jpg',NULL),(29,'Agaru','Aquilaria agallocha','Treats asthma, reduces inflammation.','https://upload.wikimedia.org/wikipedia/commons/8/86/Agaru.jpg',NULL),(30,'Shalparni','Desmodium gangeticum','Good for fever, treats respiratory issues.','https://upload.wikimedia.org/wikipedia/commons/9/97/Salparni.jpg',NULL),(31,'Hadjod','Cissus quadrangularis','Strengthens bones, heals fractures.','https://upload.wikimedia.org/wikipedia/commons/2/23/Hadjod.jpg',NULL),(32,'Kantakari','Solanum surattense','Treats asthma, clears mucus.','https://upload.wikimedia.org/wikipedia/commons/7/7e/Kantakari.jpg',NULL),(33,'Apamarga','Achyranthes aspera','Good for skin diseases, treats wounds.','https://upload.wikimedia.org/wikipedia/commons/9/92/Apamarga.jpg',NULL),(34,'Anantmool','Hemidesmus indicus','Purifies blood, treats skin issues.','https://upload.wikimedia.org/wikipedia/commons/8/8f/Anantmool.jpg',NULL),(35,'Bakuchi','Psoralea corylifolia','Treats vitiligo, improves skin health.','https://upload.wikimedia.org/wikipedia/commons/7/7b/Bakuchi.jpg',NULL),(36,'Kutki','Picrorhiza kurroa','Good for liver, boosts metabolism.','https://upload.wikimedia.org/wikipedia/commons/4/48/Kutki.jpg',NULL),(37,'Sarpagandha','Rauvolfia serpentina','Lowers blood pressure, treats insomnia.','https://upload.wikimedia.org/wikipedia/commons/3/3e/Sarpagandha.jpg',NULL),(38,'Tulsi','Ocimum sanctum','Boosts immunity, relieves stress, improves digestion.','https://upload.wikimedia.org/wikipedia/commons/6/6b/Tulsi_leaves.jpg','https://en.wikipedia.org/wiki/Ocimum_tenuiflorum'),(39,'Neem','Azadirachta indica','Anti-bacterial, purifies blood, treats skin disorders.','https://upload.wikimedia.org/wikipedia/commons/3/3b/Neem_leaves.jpg','https://en.wikipedia.org/wiki/Azadirachta_indica'),(40,'Amla','Phyllanthus emblica','Rich in Vitamin C, improves digestion, boosts immunity.','https://upload.wikimedia.org/wikipedia/commons/0/03/Indian_Gooseberry_%28Amla%29.jpg','https://en.wikipedia.org/wiki/Phyllanthus_emblica'),(41,'Ashwagandha','Withania somnifera','Reduces stress, improves energy levels, boosts brain function.','https://upload.wikimedia.org/wikipedia/commons/4/4c/Ashwagandha.jpg','https://en.wikipedia.org/wiki/Withania_somnifera'),(42,'Giloy','Tinospora cordifolia','Boosts immunity, fights infections, improves digestion.','https://upload.wikimedia.org/wikipedia/commons/d/db/Tinospora_cordifolia.jpg','https://en.wikipedia.org/wiki/Tinospora_cordifolia'),(43,'Brahmi','Bacopa monnieri','Enhances memory, reduces anxiety, promotes brain health.','https://upload.wikimedia.org/wikipedia/commons/3/3b/Brahmi_Plant.jpg','https://en.wikipedia.org/wiki/Bacopa_monnieri'),(44,'Shatavari','Asparagus racemosus','Supports female reproductive health, boosts immunity.','https://upload.wikimedia.org/wikipedia/commons/e/e2/Shatavari.jpg','https://en.wikipedia.org/wiki/Asparagus_racemosus'),(45,'Arjuna','Terminalia arjuna','Strengthens the heart, regulates blood pressure.','https://upload.wikimedia.org/wikipedia/commons/5/5c/Arjuna_Terminalia_arjuna.jpg','https://en.wikipedia.org/wiki/Terminalia_arjuna'),(46,'Haritaki','Terminalia chebula','Improves digestion, detoxifies body, boosts brain function.','https://upload.wikimedia.org/wikipedia/commons/2/2e/Haritaki.jpg','https://en.wikipedia.org/wiki/Terminalia_chebula'),(47,'Baheda','Terminalia bellirica','Treats respiratory disorders, improves digestion.','https://upload.wikimedia.org/wikipedia/commons/3/39/Baheda.jpg','https://en.wikipedia.org/wiki/Terminalia_bellirica'),(48,'Triphala','Blend of Amla, Haritaki, Baheda','Aids digestion, detoxifies body, promotes longevity.','https://upload.wikimedia.org/wikipedia/commons/1/1e/Triphala.jpg','https://en.wikipedia.org/wiki/Triphala'),(49,'Guduchi','Tinospora cordifolia','Boosts immunity, anti-inflammatory, good for diabetes.','https://upload.wikimedia.org/wikipedia/commons/4/4e/Guduchi.jpg','https://en.wikipedia.org/wiki/Tinospora_cordifolia'),(50,'Manjistha','Rubia cordifolia','Purifies blood, promotes healthy skin.','https://upload.wikimedia.org/wikipedia/commons/7/7d/Manjistha.jpg','https://en.wikipedia.org/wiki/Rubia_cordifolia'),(51,'Yashtimadhu','Glycyrrhiza glabra','Treats cough, improves digestion, relieves ulcers.','https://upload.wikimedia.org/wikipedia/commons/4/40/Yashtimadhu.jpg','https://en.wikipedia.org/wiki/Glycyrrhiza_glabra'),(52,'Moringa','Moringa oleifera','Rich in nutrients, reduces inflammation, lowers cholesterol.','https://upload.wikimedia.org/wikipedia/commons/9/9e/Moringa.jpg','https://en.wikipedia.org/wiki/Moringa_oleifera'),(53,'Bhringraj','Eclipta prostrata','Promotes hair growth, reduces stress, good for liver.','https://upload.wikimedia.org/wikipedia/commons/3/3e/Bhringraj.jpg','https://en.wikipedia.org/wiki/Eclipta_prostrata'),(54,'Kapur','Cinnamomum camphora','Relieves pain, treats skin irritation.','https://upload.wikimedia.org/wikipedia/commons/6/6b/Kapur.jpg','https://en.wikipedia.org/wiki/Cinnamomum_camphora'),(55,'Guggul','Commiphora wightii','Lowers cholesterol, promotes weight loss.','https://upload.wikimedia.org/wikipedia/commons/2/2b/Guggul.jpg','https://en.wikipedia.org/wiki/Commiphora_wightii'),(56,'Nagkesar','Mesua ferrea','Treats bleeding disorders, good for skin.','https://upload.wikimedia.org/wikipedia/commons/3/3c/Nagkesar.jpg','https://en.wikipedia.org/wiki/Mesua_ferrea'),(57,'Jatamansi','Nardostachys jatamansi','Reduces stress, improves sleep, good for brain.','https://upload.wikimedia.org/wikipedia/commons/4/40/Jatamansi.jpg','https://en.wikipedia.org/wiki/Nardostachys_jatamansi'),(58,'Shankhpushpi','Convolvulus pluricaulis','Enhances memory, reduces anxiety.','https://upload.wikimedia.org/wikipedia/commons/3/3c/Shankhpushpi.jpg','https://en.wikipedia.org/wiki/Convolvulus_pluricaulis'),(59,'Chirata','Swertia chirata','Good for liver, fights infections.','https://upload.wikimedia.org/wikipedia/commons/6/69/Chirata.jpg','https://en.wikipedia.org/wiki/Swertia_chirata'),(60,'Punarnava','Boerhavia diffusa','Treats kidney disorders, reduces swelling.','https://upload.wikimedia.org/wikipedia/commons/1/1f/Punarnava.jpg','https://en.wikipedia.org/wiki/Boerhavia_diffusa');
/*!40000 ALTER TABLE `herbal_plants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_records`
--

DROP TABLE IF EXISTS `patient_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `record` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `patient_records_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_records`
--

LOCK TABLES `patient_records` WRITE;
/*!40000 ALTER TABLE `patient_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescriptions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `medicine_id` int DEFAULT NULL,
  `dosage` text,
  PRIMARY KEY (`id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `patient_id` (`patient_id`),
  KEY `medicine_id` (`medicine_id`),
  CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`),
  CONSTRAINT `prescriptions_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptions`
--

LOCK TABLES `prescriptions` WRITE;
/*!40000 ALTER TABLE `prescriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (101,'Laptop','Electronics',500.00),(102,'Smartphone','Electronics',300.00),(103,'Headphones','Electronics',30.00),(104,'Keyboard','Electronics',20.00),(105,'Mouse','Electronics',15.00);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale`
--

DROP TABLE IF EXISTS `sale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale` (
  `sale_id` int NOT NULL,
  `product_id` int DEFAULT NULL,
  `quantity_sold` int DEFAULT NULL,
  `sale_date` date DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`sale_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `sale_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale`
--

LOCK TABLES `sale` WRITE;
/*!40000 ALTER TABLE `sale` DISABLE KEYS */;
/*!40000 ALTER TABLE `sale` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('patient','doctor','admin') DEFAULT 'patient',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Aarav Sharma','aarav@example.com','$2a$10$hashedpassword123456789','patient','2025-03-18 12:46:23'),(2,'John Doe','johndoe@gmail.com','$2b$10$UvFaQqNFLwVUmU4ZNTJQkuZR1yXCAoxr4.T2zo0P1VKJgVGnpKRGe','doctor','2025-03-18 12:52:13'),(3,'Swati Pandit','swati@example.com','$2b$10$XEP2FPZy1DsQW05wKZfYpOvxH6Yuahzqeo6pDra/SCknp2Ff9rmA2','doctor','2025-07-18 11:45:48'),(4,'Swati Pandit','panditswati2003@gmail.com','$2b$10$uT/eYJ8FOW34LVRzzcQZAeAMZKpHX2QGAqi7a7AKGXuKW1r0rv.UG','doctor','2025-07-18 12:37:38'),(5,'Priya Jyoti','priya3@gmail.com','$2b$10$sitLdjYgdxwujF8yQfIQzOpX8UKX2XItM5StXl3cw3kIZsOXVIeju','patient','2025-07-19 03:11:31'),(6,'Swati Pandit','panditswati@gmail.com','$2b$10$9Rsl4LMgDaOLt/IC7QAM5O0WFcG3WgVoC8ef6vncsifGV.rA9VYym','doctor','2025-07-19 03:14:27');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-09 13:07:50
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hello
-- ------------------------------------------------------
-- Server version	8.0.38

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `diseases`
--

DROP TABLE IF EXISTS `diseases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diseases` (
  `disease_name` text COLLATE utf8mb4_unicode_ci,
  `Symptoms` text COLLATE utf8mb4_unicode_ci,
  `Herbal Medicine (with Explanation)` text COLLATE utf8mb4_unicode_ci,
  `Home Remedy (with Explanation)` text COLLATE utf8mb4_unicode_ci,
  `How It Works?` text COLLATE utf8mb4_unicode_ci,
  `How to Use It?` text COLLATE utf8mb4_unicode_ci,
  `Dosage (How Much & How Often?)` text COLLATE utf8mb4_unicode_ci,
  `Severity` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diseases`
--

LOCK TABLES `diseases` WRITE;
/*!40000 ALTER TABLE `diseases` DISABLE KEYS */;
INSERT INTO `diseases` VALUES ('Common Cold','Runny nose, Sneezing, Sore throat, Mild fever, Cough, Body aches, Watery eyes, Fatigue',' Tulsi Tea  Fights infection and boosts immunity.\n Ginger Tea  Reduces congestion and soothes throat.',' Honey + Lemon Water  Clears congestion and soothes the throat.\n Turmeric Milk  Boosts immunity and fights infection.','Clears mucus, boosts immunity, and fights infection.','Drink Tulsi/Ginger Tea twice daily.\nTake Turmeric Milk before bed.','Tea: 2 cups daily\nTurmeric Milk: 1 glass before bed','Mild'),('Cough','Dry/Wet cough, Sore throat, Chest tightness, Wheezing, Phlegm production',' Mulethi Tea  Soothes the throat and reduces coughing.\n Honey + Ginger  Acts as a natural cough suppressant.',' Turmeric + Warm Milk  Reduces inflammation and soothes throat.\n Honey + Black Pepper  Acts as a natural cough suppressant.','Soothes throat, reduces inflammation, and suppresses cough.','Drink Mulethi Tea twice daily.\nTake Honey + Ginger mix before bed.','Tea: 2 cups daily\nHoney + Ginger: Before bed','Mild'),('Fever','High body temperature, Chills, Sweating, Headache, Muscle aches, Fatigue, Loss of appetite',' Giloy Juice  Boosts immunity and reduces fever.\n Tulsi + Black Pepper Tea  Fights infection.',' Coriander Water  Cools down the body temperature.\n Tulsi + Ginger Decoction  Reduces fever symptoms.','Boosts immunity, reduces body heat, and fights infection.','Drink Giloy Juice in the morning.\nTake Tulsi + Black Pepper Tea twice daily.','Giloy Juice: 1 dose in morning\nTea: 2 cups daily','Mild'),('Headache','Pain in the head, Sensitivity to light & sound, Nausea, Dizziness',' Peppermint Tea  Relaxes muscles and relieves pain.\n Clove Oil  Natural pain reliever.',' Cold Compress  Reduces headache instantly.\n Clove Paste  Natural pain reliever.','Relaxes muscles, reduces pain, and improves circulation.','Apply Clove Oil to temples.\nDrink Peppermint Tea when needed.','Peppermint Tea: 2 cups daily\nClove Oil: Apply as needed','Mild'),('Stomach Pain','Cramping sensation, Nausea, Bloating, Gas buildup, Diarrhea/Constipation',' Ajwain (Carom Seeds)  Eases digestion and reduces cramps.\n Ginger Tea  Reduces inflammation and soothes pain.',' Buttermilk + Roasted Cumin  Soothes stomach and aids digestion.\n Lemon + Honey Water  Detoxifies and improves digestion.','Eases digestion, reduces bloating, and soothes stomach.','Drink Ginger Tea after meals.\nTake Ajwain + Warm Water before bed.','Ginger Tea: 2 cups daily\nAjwain Mix: Before bed','Moderate');
/*!40000 ALTER TABLE `diseases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dosha_mcq_questions`
--

DROP TABLE IF EXISTS `dosha_mcq_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dosha_mcq_questions` (
  `Question No.` int DEFAULT NULL,
  `Question` text,
  `Associated Dosha` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dosha_mcq_questions`
--

LOCK TABLES `dosha_mcq_questions` WRITE;
/*!40000 ALTER TABLE `dosha_mcq_questions` DISABLE KEYS */;
INSERT INTO `dosha_mcq_questions` VALUES (1,'Do you often feel cold or have cold hands and feet?','Vata'),(2,'Do you get irritated, frustrated, or angry easily?','Pitta'),(3,'Do you often feel lethargic or find it hard to get out of bed?','Kapha'),(4,'Is your skin dry and rough?','Vata'),(5,'Do you sweat a lot even without exertion?','Pitta'),(6,'Do you gain weight easily, even without eating much?','Kapha'),(7,'Are your thoughts quick and scattered?','Vata'),(8,'Are you prone to acne, rashes, or inflammation?','Pitta'),(9,'Do you often feel sluggish after eating?','Kapha'),(10,'Is your appetite irregular (sometimes high, sometimes low)?','Vata'),(11,'Do you feel hungry frequently and get cranky if you don’t eat?','Pitta'),(12,'Do you crave sweets and tend to overeat?','Kapha'),(13,'Are you a light sleeper and get disturbed easily at night?','Vata'),(14,'Do you get overheated quickly or dislike hot weather?','Pitta'),(15,'Do you sleep heavily and love taking naps?','Kapha');
/*!40000 ALTER TABLE `dosha_mcq_questions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-09 13:07:50
