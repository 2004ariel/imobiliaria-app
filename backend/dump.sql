-- MySQL dump 10.13  Distrib 9.7.1, for macos26.6 (arm64)
--
-- Host: localhost    Database: restaurante (dados mínimos de exemplo: bairros, tipos e imóveis)
-- ------------------------------------------------------
-- Server version	9.7.1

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
-- Table structure for table `bairros`
--

DROP TABLE IF EXISTS `bairros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bairros` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cep_inicial` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cidade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nome` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cep_final` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bairros`
--

LOCK TABLES `bairros` WRITE;
/*!40000 ALTER TABLE `bairros` DISABLE KEYS */;
INSERT INTO `bairros` VALUES (1,'98280-000','Panambi','RS','Centro',NULL,'2026-09-29 21:20:01.888593','2026-09-29 21:20:01.888593');
INSERT INTO `bairros` VALUES (5,'98280-000','Panambi','RS','Jardim das Flores',NULL,'2026-11-10 19:47:48.553578','2026-11-10 19:47:48.553590');
INSERT INTO `bairros` VALUES (6,'98280-000','Panambi','RS','Vila Nova',NULL,'2026-11-10 19:47:48.571019','2026-11-10 19:47:48.571029');
INSERT INTO `bairros` VALUES (7,'98280-000','Panambi','RS','Bela Vista',NULL,'2026-11-10 19:47:48.587955','2026-11-10 19:47:48.587973');
/*!40000 ALTER TABLE `bairros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contratos`
--

DROP TABLE IF EXISTS `contratos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `caminho_pdf` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `data_aprovacao` datetime(6) DEFAULT NULL,
  `data_assinatura` datetime(6) DEFAULT NULL,
  `status` enum('AGUARDANDO_ASSINATURA','ASSINADO','CANCELADO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `oferta_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKiaeme61hk3iji24m00oy8nwwk` (`oferta_id`),
  CONSTRAINT `FKiaeme61hk3iji24m00oy8nwwk` FOREIGN KEY (`oferta_id`) REFERENCES `ofertas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contratos`
--

LOCK TABLES `contratos` WRITE;
/*!40000 ALTER TABLE `contratos` DISABLE KEYS */;
/*!40000 ALTER TABLE `contratos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favoritos`
--

DROP TABLE IF EXISTS `favoritos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favoritos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `imovel_id` int NOT NULL,
  `usuario_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKaucadettp4w9xloja2h94v0v1` (`usuario_id`,`imovel_id`),
  KEY `FK8mmgjkewbwb9gxu7xm5a1nli` (`imovel_id`),
  CONSTRAINT `FK8mmgjkewbwb9gxu7xm5a1nli` FOREIGN KEY (`imovel_id`) REFERENCES `imoveis` (`id`),
  CONSTRAINT `FKq9wif2hcqfxj8t49wo613wm0h` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favoritos`
--

LOCK TABLES `favoritos` WRITE;
/*!40000 ALTER TABLE `favoritos` DISABLE KEYS */;
/*!40000 ALTER TABLE `favoritos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fotos_imoveis`
--

DROP TABLE IF EXISTS `fotos_imoveis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fotos_imoveis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `caminho_arquivo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capa` bit(1) DEFAULT NULL,
  `nome_arquivo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ordem` int DEFAULT NULL,
  `imovel_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKlxjlrrwj621jii9i201qr6x3d` (`imovel_id`),
  CONSTRAINT `FKlxjlrrwj621jii9i201qr6x3d` FOREIGN KEY (`imovel_id`) REFERENCES `imoveis` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fotos_imoveis`
--

LOCK TABLES `fotos_imoveis` WRITE;
/*!40000 ALTER TABLE `fotos_imoveis` DISABLE KEYS */;
/*!40000 ALTER TABLE `fotos_imoveis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imoveis`
--

DROP TABLE IF EXISTS `imoveis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imoveis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `area_construida` decimal(15,2) DEFAULT NULL,
  `area_total` decimal(15,2) DEFAULT NULL,
  `banheiros` int DEFAULT NULL,
  `caracteristicas` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cep` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `complemento` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `descricao` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `destaque` bit(1) DEFAULT NULL,
  `dormitorios` int DEFAULT NULL,
  `endereco` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `finalidade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `garagem` int DEFAULT NULL,
  `numero` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `preco_aluguel` decimal(15,2) DEFAULT NULL,
  `preco_venda` decimal(15,2) DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titulo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime(6) NOT NULL,
  `bairro_id` int DEFAULT NULL,
  `tipo_imovel_id` int DEFAULT NULL,
  `usuario_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKlbe75ud15gr1jhci27a5febtj` (`bairro_id`),
  KEY `FK8l4n1619tyasatoa0a7051ins` (`tipo_imovel_id`),
  KEY `FK2ay3ugbb29heqhnjceltmh8ay` (`usuario_id`),
  CONSTRAINT `FK2ay3ugbb29heqhnjceltmh8ay` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `FK8l4n1619tyasatoa0a7051ins` FOREIGN KEY (`tipo_imovel_id`) REFERENCES `tipos_imoveis` (`id`),
  CONSTRAINT `FKlbe75ud15gr1jhci27a5febtj` FOREIGN KEY (`bairro_id`) REFERENCES `bairros` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imoveis`
--

LOCK TABLES `imoveis` WRITE;
/*!40000 ALTER TABLE `imoveis` DISABLE KEYS */;
INSERT INTO `imoveis` VALUES (1,180.75,300.50,2,'Piscina, Churrasqueira, Jardim','12345-678','Casa 02','2026-09-29 21:20:11.828087','Excelente casa em bairro tranquilo, próximo a escolas e comércios.',_binary '',3,'Rua das Flores','VENDA',2,'123',3500.00,850000.00,'DISPONIVEL','Casa ampla com piscina','2026-09-29 21:20:11.828135',1,1,NULL);
INSERT INTO `imoveis` VALUES (13,220.00,220.00,2,NULL,'98280-000',NULL,'2026-11-10 19:48:21.772609','Casa de 3 dormitórios, pátio gramado e churrasqueira.',_binary '',3,'Rua de Teste','VENDA',2,'100',NULL,480000.00,'DISPONIVEL','Casa térrea com pátio amplo','2026-11-10 19:48:21.772620',5,1,NULL);
INSERT INTO `imoveis` VALUES (14,78.00,78.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:21.794729','2 dormitórios, sacada com vista e elevador.',_binary '\0',2,'Rua de Teste','VENDA',1,'100',NULL,320000.00,'DISPONIVEL','Apartamento central com sacada','2026-11-10 19:48:21.794738',1,2,NULL);
INSERT INTO `imoveis` VALUES (15,450.00,450.00,0,NULL,'98280-000',NULL,'2026-11-10 19:48:21.815038','Terreno de 450 m², pronto para construir.',_binary '\0',0,'Rua de Teste','VENDA',0,'100',NULL,150000.00,'DISPONIVEL','Terreno plano de esquina','2026-11-17 19:59:55.114714',6,3,NULL);
INSERT INTO `imoveis` VALUES (16,310.00,310.00,3,NULL,'98280-000',NULL,'2026-11-10 19:48:21.835447','4 dormitórios, suíte master e espaço gourmet.',_binary '\0',4,'Rua de Teste','VENDA',2,'100',NULL,1200000.00,'DISPONIVEL','Sobrado moderno com suíte','2026-11-17 20:44:12.371815',7,1,NULL);
INSERT INTO `imoveis` VALUES (17,45.00,45.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:21.855103','Ideal para estudantes, perto do comércio.',_binary '\0',1,'Rua de Teste','VENDA',0,'100',NULL,185000.00,'DISPONIVEL','Apartamento de 1 dormitório','2026-11-10 19:48:21.855112',1,2,NULL);
INSERT INTO `imoveis` VALUES (18,40.00,40.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:21.874604','Sala de 40 m² com banheiro e copa.',_binary '\0',0,'Rua de Teste','VENDA',1,'100',NULL,260000.00,'DISPONIVEL','Sala comercial no centro','2026-11-17 21:00:14.058478',1,4,NULL);
INSERT INTO `imoveis` VALUES (19,120.00,120.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:21.895073','2 dormitórios, terreno arborizado.',_binary '\0',2,'Rua de Teste','VENDA',1,'100',NULL,210000.00,'DISPONIVEL','Casa de madeira aconchegante','2026-11-10 19:48:21.895083',6,1,NULL);
INSERT INTO `imoveis` VALUES (20,190.00,190.00,3,NULL,'98280-000',NULL,'2026-11-10 19:48:21.915721','3 dormitórios, terraço e duas vagas.',_binary '\0',3,'Rua de Teste','VENDA',2,'100',NULL,890000.00,'DISPONIVEL','Cobertura duplex','2026-11-10 19:48:21.915730',7,2,NULL);
INSERT INTO `imoveis` VALUES (21,260.00,260.00,2,NULL,'98280-000',NULL,'2026-11-10 19:48:21.936226','3 dormitórios, piscina e área de festas.',_binary '\0',3,'Rua de Teste','VENDA',2,'100',NULL,650000.00,'DISPONIVEL','Casa com piscina e jardim','2026-11-10 19:48:21.936235',5,1,NULL);
INSERT INTO `imoveis` VALUES (22,42.00,42.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:21.957262','1 dormitório, mobiliado, condomínio incluso.',_binary '\0',1,'Rua de Teste','ALUGUEL',0,'100',900.00,NULL,'DISPONIVEL','Apartamento mobiliado','2026-11-10 19:48:21.957272',1,2,NULL);
INSERT INTO `imoveis` VALUES (23,180.00,180.00,2,NULL,'98280-000',NULL,'2026-11-10 19:48:21.976689','3 dormitórios, pátio fechado e garagem coberta.',_binary '',3,'Rua de Teste','ALUGUEL',2,'100',2800.00,NULL,'DISPONIVEL','Casa para família com garagem','2026-11-10 19:48:21.976699',5,1,NULL);
INSERT INTO `imoveis` VALUES (24,60.00,60.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:21.996790','Sala de frente para a rua, 60 m².',_binary '\0',0,'Rua de Teste','ALUGUEL',0,'100',4500.00,NULL,'DISPONIVEL','Sala comercial térrea','2026-11-10 19:48:21.996799',1,4,NULL);
INSERT INTO `imoveis` VALUES (25,65.00,65.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:22.016208','Próximo à escola, com área de serviço.',_binary '\0',2,'Rua de Teste','ALUGUEL',1,'100',1400.00,NULL,'DISPONIVEL','Apartamento de 2 dormitórios','2026-11-10 19:48:22.016218',6,2,NULL);
INSERT INTO `imoveis` VALUES (26,150.00,150.00,1,NULL,'98280-000',NULL,'2026-11-10 19:48:22.036602','2 dormitórios e edícula nos fundos.',_binary '\0',2,'Rua de Teste','ALUGUEL',1,'100',1900.00,NULL,'DISPONIVEL','Casa com edícula','2026-11-10 19:48:22.036612',7,1,NULL);
/*!40000 ALTER TABLE `imoveis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ofertas`
--

DROP TABLE IF EXISTS `ofertas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ofertas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data_criacao` datetime(6) NOT NULL,
  `mensagem` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('ACEITA','CANCELADA','EM_ESPERA','PENDENTE','RECUSADA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('ALUGUEL','VENDA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_proposto` decimal(15,2) NOT NULL,
  `imovel_id` int NOT NULL,
  `usuario_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK45qxoglntnt4fgdu3b8gdohj5` (`imovel_id`),
  KEY `FK9okk5sq8kbrf9nucsuu5rx0mq` (`usuario_id`),
  CONSTRAINT `FK45qxoglntnt4fgdu3b8gdohj5` FOREIGN KEY (`imovel_id`) REFERENCES `imoveis` (`id`),
  CONSTRAINT `FK9okk5sq8kbrf9nucsuu5rx0mq` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ofertas`
--

LOCK TABLES `ofertas` WRITE;
/*!40000 ALTER TABLE `ofertas` DISABLE KEYS */;
/*!40000 ALTER TABLE `ofertas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos_imoveis`
--

DROP TABLE IF EXISTS `tipos_imoveis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos_imoveis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nome` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_imoveis`
--

LOCK TABLES `tipos_imoveis` WRITE;
/*!40000 ALTER TABLE `tipos_imoveis` DISABLE KEYS */;
INSERT INTO `tipos_imoveis` VALUES (1,'Casa residencial','Casa','2026-09-29 21:20:01.928745','2026-09-29 21:20:01.928745');
INSERT INTO `tipos_imoveis` VALUES (2,'Apartamento residencial','Apartamento','2026-11-10 19:47:48.496568','2026-11-10 19:47:48.496599');
INSERT INTO `tipos_imoveis` VALUES (3,'Terreno urbano','Terreno','2026-11-10 19:47:48.516196','2026-11-10 19:47:48.516207');
INSERT INTO `tipos_imoveis` VALUES (4,'Sala para escritório ou comércio','Sala comercial','2026-11-10 19:47:48.533972','2026-11-10 19:47:48.533983');
/*!40000 ALTER TABLE `tipos_imoveis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nome` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `senha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` enum('COMPRADOR','VENDEDOR','ADMIN','USER') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USER',
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
