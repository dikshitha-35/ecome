-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommee
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `phone_no` varchar(10) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `agreed` enum('on','off') DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `profile_img` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (2,'dikshitha','1234567890','mareedudikshithagowd@gmail.com',_binary '$2b$12$mBCkL1t5lyGdHqRIhvVGr.8FRBcrAEVn3mNioINNGCviR6wylQOAe','on','Vij','M1sB6c.webp');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` text NOT NULL,
  `item_description` longtext,
  `price` decimal(20,4) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `category` enum('Home appliances','electronics','fashion','sports','grocery') DEFAULT NULL,
  `item_image` varchar(15) DEFAULT NULL,
  `added_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\0Ù˜_’\ð‚2C¦ü\0\n','asdfgh','asdfgh cccccc',4000.0000,1,'Home appliances','B3eY0o.webp',2),(_binary '4W\ö$”x\ð‚2C¦ü\0\n','Lay\'s Spanish Chips, Tomato Tango, 67 gm','About this item\r\nTotal Quantity/Volume: 67 gm\r\nShelf Life: 150 Days\r\nIngredient Type: Vegetarian\r\nBrand: Lay\'s; Number of Items: 1\r\nStorage instructions: Store in a cool, dry & hygiene place',30.0000,1,'Home appliances','A7lJ7x.jpg',2),(_binary '?\ä\ÎÃ”y\ð‚2C¦ü\0\n','DSC Belter Wood Kashmir Willow Cricket Bat Short Handle Mens (Multicolour)','About this item\r\nMade from selected Kashmir willow | Advanced Grip Technology: Extra Soft, Ergonomically Shaped, Vibration damping | Knocked-in & Ready to play\r\nLight Weight | Extended Power Zone â€“ Monstrous Hitting Area | Adhesive tape applied on the face and edges for protection\r\nIdeal for recreational play with leather cricket ball |\r\nTraditionally shaped | Exquisite pickup | Toe Guard | Handcrafted by Master Craftsman in India | Singapore Cane Handle\r\nIn box contents â€“ 1 DSC Belter cricket bat',2139.0000,1,'sports','J7qN2y.webp',2),(_binary 'n-\ö\è”x\ð‚2C¦ü\0\n','Doritos Nacho Chips 75 Gram/82.5G/100 Gram Nacho Cheese Flavour, Crunchy Crispy Chips & Snacks, Big Pack (Weight May Vary )','About this item\r\nBOLD FLAVOUR: Savory Nacho Cheese flavour that will ignite your senses;SELECT GOLDEN CORN: Made from select golden corn of the highest quality\r\nEXTREME CRUNCH: A snack that you can not only taste but also hear;EDGY TRIANGULAR SHAPE: A nacho chip that\'s always on point\r\nVERSATILE SNACK: Enjoy it by itself or with a salsa dip; SHELF LIFE: Best quality and flavour if consumed within 180 days\r\nABOUT THE BRAND: Our range of flavours takes bold to the next level, get ready for an explosion of flavor in every crunchy bite\r\nBOLD FLAVOUR: Savory Nacho Cheese flavour that will ignite your senses\r\nSELECT GOLDEN CORN: Made from select golden corn of the highest quality\r\nEXTREME CRUNCH: A snack that you can not only taste but also hear',50.0000,1,'grocery','R3rH9w.jpg',2),(_binary 'xv\Èu”y\ð‚2C¦ü\0\n','Nivia Home Play Mini Basketball for Kids, As per Basic Standard, Made for Beginners, Soft & Lightweight Toy Ball, Safe for Indoor Play','About this item\r\nLightweight & Safe for Kids Play: The NIVIA Homeplay Mini Basketball is lightweight and easy to handle, making it safe for fun, worry-free play for kids under 12.\r\nSoft Toyball for Indoor Play: Made from soft, thick PVC, this basketball is perfect for safe indoor play, reducing impact on walls, floors, and little hands and feet.\r\nDurable & Long-Lasting: Crafted with robust PVC construction, it offers lasting durability and consistent air retention without frequent reinflation.\r\nAdjustable Bounce: Bounce can be customized by air pressure, ideal for gentle indoor games or energetic outdoor play.\r\nVersatile for All Play Areas: Suitable for indoor fun, grass, sand, and even waterâ€”perfect for home, playground, or beach activities.',119.0000,1,'sports','G5tT2z.webp',2),(_binary '„žç•”w\ð‚2C¦ü\0\n','Apple 2025 MacBook Air (13-inch, Apple M4 chip with 10-core CPU and 8-core GPU, 16GB Unified Memory, 256GB) - Midnight','About this item\r\nSPEED OF LIGHTNESS â€” MacBook Air with the M4 chip lets you blaze through work and play. With Apple Intelligence,* up to 18 hours of battery life,* and an incredibly portable design, you can take on anything, anywhere.\r\nSUPERCHARGED BY M4 â€” The Apple M4 chip brings even more speed and fluidity to everything you do, like working between multiple apps, editing videos or playing graphically demanding games.\r\nBUILT FOR APPLE INTELLIGENCE â€” Apple Intelligence is the personal intelligence system that helps you write, express yourself and get things done effortlessly. With groundbreaking privacy protections, it gives you peace of mind that no one else can access your data â€” not even Apple.*\r\nUP TO 18 HOURS OF BATTERY LIFE â€” MacBook Air delivers the same incredible performance whether itâ€™s running on battery or plugged in.*\r\nA BRILLIANT DISPLAY â€” The 34.46 cm (13.6â€³) Liquid Retina display supports 1 billion colours.* Photos and videos pop with rich contrast and sharp detail, and text appears super crisp.\r\nLOOK AND SOUND YOUR BEST â€” Everything looks and sounds amazing with a 12MP Center Stage camera, three mics and four speakers with Spatial Audio.\r\nCONNECT IT ALL â€” MacBook Air features two Thunderbolt 4 ports, a MagSafe charging port, a headphone jack, Wi-Fi 6E and Bluetooth 5.3. And it supports up to two external displays.',83990.0000,1,'electronics','J8lX5p.jpg',2),(_binary '§ü7A”x\ð‚2C¦ü\0\n','Tee Projekt Women\'s Georgette Maxi Dress| Digital Print Floral Printed Western Ethnic Gown |Maxi Dress Casual Wear','About this item\r\nColor: Pink Design: Printed Sleeve: Short Sleeve Maxi Length in Flared Hem Comfort: Breathable Fabric Style: Casual and Versatile Print or Pattern Type: Floral Print\r\nThis set includes: 1 Maxi Dress || Work :- Printed || Neck Style:- Round Neck.\r\nStyle: Dress, || Length: Maxi|| Sleeves: 3/4 Sleeves ||\r\nMaxi Fabric:-Georgette || Included Components, :-Maxi Dress\r\nMaxi Is Designed Specifically for Women, Offering a Stylish and Fashionable Choice for Various Occasions',559.0000,1,'fashion','Z9qV2q.jpg',2),(_binary 'Ä¹UÙ”w\ð‚2C¦ü\0\n','Two Moustaches Gemstone Work Ethnic Carved Peacock Design Brass Diya with Bell , Brass Antique Oil Lamp, Diyas for Home , Size - 8 Inches , Standard , Pack of 1','About this item\r\nMaterial : Brass\r\nDimensions : Length: 5 inches (12.5 cm) , Width: 3 inches (7.5 cm) , Height: 8 inches (20 cm)\r\nEthnic Charm: The diya exudes a rich ethnic charm, making it ideal for use in traditional Indian festivals, ceremonies, and rituals. It\'s also a wonderful addition to your home\'s decor, adding a touch of tradition and authenticity to your living space.\r\nVersatile Decor: Whether you place it in your living room, prayer room, or use it as a decorative centerpiece during special occasions, this diya with bell will enhance the ambiance of any space.\r\nTraditional Elegance: This diya with bell embodies the rich cultural heritage of India. It\'s perfect for use during festivals, ceremonies, and rituals, as it adds a sense of tradition and authenticity to your home.\r\nFunctional Bell: Not only a work of art, but this diya also features a functional bell for creating a soothing, melodic ambiance during your spiritual practices.\r\nSerenity and Style: Embrace the serene aura and aesthetic appeal of this diya with bell, and elevate the ambiance of your living space.',1770.0000,1,'Home appliances','U9fK4i.jpg',2),(_binary '\Ñs¨\ç”u\ð‚2C¦ü\0\n','asdfghj','asdfghjk',4000.0000,1,'Home appliances','C9xG1g.jpg',2),(_binary '\àY\n¯”x\ð‚2C¦ü\0\n','FWQPRA 8Pcs Large Claw Clips For Thick Hair, Wide-Open Large Hair Clips Nonslip Ponytail Holder Hair Clips Hair Accessories For Women Girls,Feal Free With Latest Clip, Multicolor','About this item\r\nMULTIPLE HAIRCLIPS SETS: A set of 8, 2 latest styles, large grab clips in cream and beige, simple and elegant, 8 different grab clips make your day full of special, suitable for most women.\r\nLIGHTWEIGHT & DURABLE & HIGH-QUALITY: These cute hair clips are made of durable and lightweight materials coated with matt paint. And it is not easy to wear. The spring is very firm and easy to press. Whether your hair is dry or wet, it is enough to help your hair stay in place! The teeth are long enough to hold well. Its size is very suitable for thick hair, curly hair or straight hair!!\r\nANTI-SLIP DESIGN: The claw clip has a certain thickness that is not easy to break, and will not hurt the hair. The lock tooth design of the anti-slip grip can greatly handle any thick or thin hair. It is suitable for thick, thin, curly or straight hair.\r\nSUITABLE FOR ANY OCCASION: These hair accessories are suitable for daily wear, work, party, yoga, travel, dating, wedding and other occasions. You can also use them when doing yoga, washing face, shower, makeup, and home cleaning. It provides fast casual style and elegant hair style, suitable for women of all ages, and will always keep your hair beautiful!\r\nPERFECT GIFT: Elegant hairpin is the most popular gift for women and girls, and a lovely gift for birthdays, anniversaries and Mother\'s Day',399.0000,1,'fashion','G3wI2g.webp',2),(_binary 'ùQÁ”v\ð‚2C¦ü\0\n','iPhone 16 Pro Max 256 GB: 5G Mobile Phone with Camera Control, 4K 120 fps Dolby Vision and a Huge Leap in Battery Life. Works with AirPods; White Titanium','About this item\r\nSTUNNING TITANIUM DESIGN â€” iPhone 16 Pro Max has a strong and light titanium design with a larger 17.43 cm (6.9â€³) Super Retina XDR display. Itâ€™s remarkably durable with the latest-generation Ceramic Shield material thatâ€™s 2x tougher than any smartphone glass.\r\nBUILT FOR APPLE INTELLIGENCE â€” Apple Intelligence is the personal intelligence system that helps you write, express yourself and get things done effortlessly. With groundbreaking privacy protections, it gives you peace of mind that no one else can access your data â€” not even Apple.\r\nTAKE TOTAL CAMERA CONTROL â€” Camera Control gives you an easier way to quickly access camera tools, like zoom or depth of field, so you can take the perfect shot in record time.\r\nMAGNIFICENT SHOTSâ€” Take your videos to a whole new level with 4K 120 fps Dolby Vision, enabled by the 48MP Fusion camera. The improved 48MP Ultra Wide camera lets you capture mesmerising detail in macro photos and wide-angle shots.\r\nPHOTOGRAPHIC STYLES â€” The latest-generation Photographic Styles give you greater creative flexibility, so you can make every photo even more you. And thanks to advances in the image pipeline, you can now reverse any style, any time.',130900.0000,1,'electronics','K9fZ1u.jpg',2),(_binary 'ùÔˆ\ã”w\ð‚2C¦ü\0\n','Webelkart Premium Wooden Key Holder for Home/Office Decor/Key Hanger for Wall Decor,Decorative Item for Home (Cute Krishna)','About this item\r\nDimensions (Wxdxh) In Cms:- 20.32 Cm X 4 Cm X 25.4 Cm Color - Multicolor\r\nPackage Contains: 1 Unit Of Webelkart Krishna Wooden Key Holder, Material: Wooden Krishna Wood Key Holder\r\nBest For Home Decor, Krishna Designs Home Key Holder , Krishna Print shape key holder\r\nIdeal For Gifting Purposes',249.0000,1,'Home appliances','Y5mN5y.webp',2);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` binary(30) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `quantity` int unsigned DEFAULT NULL,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `item_image` varchar(20) DEFAULT NULL,
  `payment_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`orderid`),
  KEY `payment_by` (`payment_by`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`payment_by`) REFERENCES `userdata` (`userid`) ON DELETE SET NULL,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (_binary 'order_RLPZQB0BWpbgbG\0\0\0\0\0\0\0\0\0\0',_binary 'n-\ö\è”x\ð‚2C¦ü\0\n','Doritos Nacho Chips 75 Gram/82.5G/100 Gram Nacho Cheese Flavour, Crunchy Crispy Chips & Snacks, Big Pack (Weight May Vary )',1,5000.0000,'2025-09-24 16:19:36','R3rH9w.jpg',1);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `review_text` text,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` int unsigned DEFAULT NULL,
  `comment_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `review_title` text,
  PRIMARY KEY (`review_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,'good','4',_binary '4W\ö$”x\ð‚2C¦ü\0\n',1,'2025-09-26 16:36:01','good');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `phone_no` varchar(10) DEFAULT NULL,
  `address` text,
  `usergender` enum('male','female') DEFAULT NULL,
  `useremail` varchar(50) NOT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (1,'dikshitha','1234567890','Vij','female','mareedudikshithagowd@gmail.com',_binary '$2b$12$LDR2r.X/S2hwzGqJQmT2gO7CuUBKVJgjw6dlHqeATpGn3Mz1QZX8.');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-27 15:55:24
