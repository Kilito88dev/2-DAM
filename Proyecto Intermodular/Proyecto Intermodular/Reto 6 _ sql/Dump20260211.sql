CREATE DATABASE  IF NOT EXISTS `proyectopeluqueria` /*!40100 DEFAULT CHARACTER SET utf8 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `proyectopeluqueria`;
-- MySQL dump 10.13  Distrib 8.0.25, for Win64 (x86_64)
--
-- Host: localhost    Database: proyectopeluqueria
-- ------------------------------------------------------
-- Server version	8.0.25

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
-- Table structure for table `citas`
--

DROP TABLE IF EXISTS `citas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `citas` (
  `id _ Citas` int NOT NULL,
  `Fecha_Hora` datetime(6) NOT NULL,
  `Metodo_Pago` varchar(45) DEFAULT NULL,
  `Estado` char(1) DEFAULT NULL,
  `Factura_id_Factura` varchar(45) NOT NULL,
  `Cliente_id_Cliente` int NOT NULL,
  PRIMARY KEY (`id _ Citas`),
  KEY `fk_Citas_Factura1_idx` (`Factura_id_Factura`),
  KEY `fk_Citas_Cliente1_idx` (`Cliente_id_Cliente`),
  CONSTRAINT `fk_Citas_Cliente1` FOREIGN KEY (`Cliente_id_Cliente`) REFERENCES `cliente` (`id_Cliente`),
  CONSTRAINT `fk_Citas_Factura1` FOREIGN KEY (`Factura_id_Factura`) REFERENCES `factura` (`id_Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `citas`
--

LOCK TABLES `citas` WRITE;
/*!40000 ALTER TABLE `citas` DISABLE KEYS */;
/*!40000 ALTER TABLE `citas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_Cliente` int NOT NULL,
  `Nombre` varchar(15) NOT NULL,
  `Apellido1` varchar(15) NOT NULL,
  `Apellido2` varchar(15) NOT NULL,
  `Telefono` decimal(11,0) NOT NULL,
  `Notas` longtext,
  `Datos_Bancarios` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_Cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Jose','Saez','Garcia',600111222,'Corte clásico, siempre por la mañana','ES11-1111'),(2,'Maria','Lopez','Saez',600111223,'Mechas rubias cada 2 meses','ES11-2222'),(3,'Juan','Garcia','Perez',600111224,'Rapado lateral, barba','ES11-3333'),(4,'Laura','Perez','Lopez',600111225,'Corte bob, tardes','ES11-4444'),(5,'Carlos','Martinez','Ruiz',600111226,'Degradado alto','ES11-5555'),(6,'Ana','Ruiz','Saez',600111227,'Color cobrizo','ES11-6666'),(7,'David','Moreno','Gil',600111228,'Corte clásico','ES11-7777'),(8,'Sara','Gil','Moreno',600111229,'Mechas balayage','ES11-8888'),(9,'Miguel','Torres','Lopez',600111230,'Corte rápido','ES11-9999'),(10,'Paula','Hernandez','Diaz',600111231,'Prefiere sábados','ES11-1010'),(11,'Adrian','Sanchez','Ruiz',600111232,'Barba larga','ES11-1112'),(12,'Cristina','Diaz','Lopez',600111233,'Corte recto','ES11-1113'),(13,'Raul','Navarro','Perez',600111234,'Fade medio','ES11-1114'),(14,'Elena','Vidal','Saez',600111235,'Mechas suaves','ES11-1115'),(15,'Javi','Romero','Torres',600111236,'Corte juvenil','ES11-1116'),(16,'Noelia','Castro','Martinez',600111237,'Color fantasía','ES11-1117'),(17,'Pablo','Ortega','Gil',600111238,'Corte militar','ES11-1118'),(18,'Isabel','Molina','Perez',600111239,'Recogidos','ES11-1119'),(19,'Alfonso','Cano','Ruiz',600111240,'Siempre lunes','ES11-1120'),(20,'Lucia','Benitez','Saez',600111241,'Flequillo','ES11-1121');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factura`
--

DROP TABLE IF EXISTS `factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura` (
  `id_Factura` varchar(45) NOT NULL,
  `Fecha` date NOT NULL,
  `Total` decimal(2,0) NOT NULL,
  `Tipo` char(1) NOT NULL,
  PRIMARY KEY (`id_Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura`
--

LOCK TABLES `factura` WRITE;
/*!40000 ALTER TABLE `factura` DISABLE KEYS */;
/*!40000 ALTER TABLE `factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permisos`
--

DROP TABLE IF EXISTS `permisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permisos` (
  `Id_permisos` int NOT NULL AUTO_INCREMENT,
  `Descripcion` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Id_permisos`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permisos`
--

LOCK TABLES `permisos` WRITE;
/*!40000 ALTER TABLE `permisos` DISABLE KEYS */;
INSERT INTO `permisos` VALUES (1,'Acceso total'),(2,'Gestion usuarios'),(3,'Gestion clientes'),(4,'Gestion citas'),(5,'Gestion servicios'),(6,'Ver facturas'),(7,'Crear facturas'),(8,'Modificar facturas'),(9,'Eliminar citas'),(10,'Acceso parcial'),(11,'Ver agenda'),(12,'Modificar agenda'),(13,'Gestion empleados'),(14,'Ver estadisticas'),(15,'Exportar datos'),(16,'Importar datos'),(17,'Configurar sistema'),(18,'Acceso contable'),(19,'Acceso marketing'),(20,'Solo lectura');
/*!40000 ALTER TABLE `permisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permisos_has_rol`
--

DROP TABLE IF EXISTS `permisos_has_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permisos_has_rol` (
  `Permisos_Id_permisos` int NOT NULL,
  `Rol_Id_rol` int NOT NULL,
  PRIMARY KEY (`Permisos_Id_permisos`,`Rol_Id_rol`),
  KEY `fk_Permisos_has_Rol_Rol1_idx` (`Rol_Id_rol`),
  KEY `fk_Permisos_has_Rol_Permisos1_idx` (`Permisos_Id_permisos`),
  CONSTRAINT `fk_Permisos_has_Rol_Permisos1` FOREIGN KEY (`Permisos_Id_permisos`) REFERENCES `permisos` (`Id_permisos`),
  CONSTRAINT `fk_Permisos_has_Rol_Rol1` FOREIGN KEY (`Rol_Id_rol`) REFERENCES `rol` (`Id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permisos_has_rol`
--

LOCK TABLES `permisos_has_rol` WRITE;
/*!40000 ALTER TABLE `permisos_has_rol` DISABLE KEYS */;
/*!40000 ALTER TABLE `permisos_has_rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profesional`
--

DROP TABLE IF EXISTS `profesional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profesional` (
  `idCliente` int NOT NULL,
  `Nombre_negocio` varchar(10) NOT NULL,
  `CIF / NIF` int NOT NULL,
  `Dirección` varchar(45) NOT NULL,
  `Telefono` decimal(11,0) NOT NULL,
  `Horario_Apertura` datetime(6) DEFAULT NULL,
  `Descripcion` varchar(150) DEFAULT NULL,
  `Usuario_Id_Usuario` int NOT NULL,
  PRIMARY KEY (`idCliente`),
  UNIQUE KEY `CIF / NIF_UNIQUE` (`CIF / NIF`),
  KEY `fk_Profesional_Usuario1_idx` (`Usuario_Id_Usuario`),
  CONSTRAINT `fk_Profesional_Usuario1` FOREIGN KEY (`Usuario_Id_Usuario`) REFERENCES `usuario` (`Id_Usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profesional`
--

LOCK TABLES `profesional` WRITE;
/*!40000 ALTER TABLE `profesional` DISABLE KEYS */;
/*!40000 ALTER TABLE `profesional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `Id_rol` int NOT NULL AUTO_INCREMENT,
  `Descripcion` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'Administrador'),(2,'Usuario'),(3,'Trabajador'),(4,'Jefe de Salon'),(5,'Recepcion'),(6,'Estilista'),(7,'Colorista'),(8,'Barbero'),(9,'Aprendiz'),(10,'Invitado'),(11,'Supervisor'),(12,'Contable'),(13,'Marketing'),(14,'RRHH'),(15,'Tecnico'),(16,'Gerente'),(17,'Proveedor'),(18,'Auditor'),(19,'Cliente Premium'),(20,'Cliente Normal');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicio`
--

DROP TABLE IF EXISTS `servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio` (
  `id _ Servicio` int NOT NULL,
  `Nombre _ Servicio` varchar(50) NOT NULL,
  `Precio` decimal(2,0) DEFAULT NULL,
  `Duracion` time DEFAULT NULL,
  PRIMARY KEY (`id _ Servicio`),
  UNIQUE KEY `Nombre _ Servicio_UNIQUE` (`Nombre _ Servicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio`
--

LOCK TABLES `servicio` WRITE;
/*!40000 ALTER TABLE `servicio` DISABLE KEYS */;
/*!40000 ALTER TABLE `servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicio_has_citas`
--

DROP TABLE IF EXISTS `servicio_has_citas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio_has_citas` (
  `Servicio_id _ Servicio` int NOT NULL,
  `Citas_id _ Citas` int NOT NULL,
  PRIMARY KEY (`Servicio_id _ Servicio`,`Citas_id _ Citas`),
  KEY `fk_Servicio_has_Citas_Citas1_idx` (`Citas_id _ Citas`),
  KEY `fk_Servicio_has_Citas_Servicio1_idx` (`Servicio_id _ Servicio`),
  CONSTRAINT `fk_Servicio_has_Citas_Citas1` FOREIGN KEY (`Citas_id _ Citas`) REFERENCES `citas` (`id _ Citas`),
  CONSTRAINT `fk_Servicio_has_Citas_Servicio1` FOREIGN KEY (`Servicio_id _ Servicio`) REFERENCES `servicio` (`id _ Servicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio_has_citas`
--

LOCK TABLES `servicio_has_citas` WRITE;
/*!40000 ALTER TABLE `servicio_has_citas` DISABLE KEYS */;
/*!40000 ALTER TABLE `servicio_has_citas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicio_has_profesional`
--

DROP TABLE IF EXISTS `servicio_has_profesional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio_has_profesional` (
  `Servicio_id _ Servicio` int NOT NULL,
  `Profesional_idCliente` int NOT NULL,
  PRIMARY KEY (`Servicio_id _ Servicio`,`Profesional_idCliente`),
  KEY `fk_Servicio_has_Profesional_Profesional1_idx` (`Profesional_idCliente`),
  KEY `fk_Servicio_has_Profesional_Servicio1_idx` (`Servicio_id _ Servicio`),
  CONSTRAINT `fk_Servicio_has_Profesional_Profesional1` FOREIGN KEY (`Profesional_idCliente`) REFERENCES `profesional` (`idCliente`),
  CONSTRAINT `fk_Servicio_has_Profesional_Servicio1` FOREIGN KEY (`Servicio_id _ Servicio`) REFERENCES `servicio` (`id _ Servicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio_has_profesional`
--

LOCK TABLES `servicio_has_profesional` WRITE;
/*!40000 ALTER TABLE `servicio_has_profesional` DISABLE KEYS */;
/*!40000 ALTER TABLE `servicio_has_profesional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `Id_Usuario` int NOT NULL AUTO_INCREMENT,
  `Nombre_usuario` varchar(20) NOT NULL,
  `Password` varchar(45) NOT NULL,
  `eMail` varchar(45) NOT NULL,
  `Tipo _ Usuario` int NOT NULL,
  `Rol_Id_rol` int NOT NULL,
  `Cliente_idCliente` int NOT NULL,
  PRIMARY KEY (`Id_Usuario`),
  UNIQUE KEY `Nombre_usuario_UNIQUE` (`Nombre_usuario`),
  UNIQUE KEY `eMail_UNIQUE` (`eMail`),
  KEY `fk_Usuario_Rol1_idx` (`Rol_Id_rol`),
  KEY `fk_Usuario_Cliente1_idx` (`Cliente_idCliente`),
  CONSTRAINT `fk_Usuario_Cliente1` FOREIGN KEY (`Cliente_idCliente`) REFERENCES `cliente` (`id_Cliente`),
  CONSTRAINT `fk_Usuario_Rol1` FOREIGN KEY (`Rol_Id_rol`) REFERENCES `rol` (`Id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'admin','admin123','admin@pelu.com',1,1,1),(2,'jose','1234','jose@mail.com',2,2,1),(3,'maria','1234','maria@mail.com',2,2,2),(4,'juan','1234','juan@mail.com',2,2,3),(5,'laura','1234','laura@mail.com',2,2,4),(6,'carlos','1234','carlos@mail.com',2,2,5),(7,'ana','1234','ana@mail.com',2,2,6),(8,'david','1234','david@mail.com',2,2,7),(9,'sara','1234','sara@mail.com',2,2,8),(10,'miguel','1234','miguel@mail.com',2,2,9),(11,'paula','1234','paula@mail.com',2,2,10),(12,'adrian','1234','adrian@mail.com',2,3,11),(13,'cristina','1234','cris@mail.com',2,3,12),(14,'raul','1234','raul@mail.com',2,3,13),(15,'elena','1234','elena@mail.com',2,3,14),(16,'javi','1234','javi@mail.com',2,3,15),(17,'noelia','1234','noelia@mail.com',2,3,16),(18,'pablo','1234','pablo@mail.com',2,3,17),(19,'isabel','1234','isa@mail.com',2,3,18),(20,'alfonso','1234','alfonso@mail.com',2,4,19);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-11 10:17:24
