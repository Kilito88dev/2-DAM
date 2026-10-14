-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema ProyectoPeluqueria
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema ProyectoPeluqueria
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `ProyectoPeluqueria` DEFAULT CHARACTER SET utf8 ;
USE `ProyectoPeluqueria` ;

-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Rol`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Rol` (
  `Id_rol` INT NOT NULL AUTO_INCREMENT,
  `Descripcion` VARCHAR(45) NULL,
  PRIMARY KEY (`Id_rol`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Cliente`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Cliente` (
  `id_Cliente` INT NOT NULL,
  `Nombre` VARCHAR(15) NOT NULL,
  `Apellido1` VARCHAR(15) NOT NULL,
  `Apellido2` VARCHAR(15) NOT NULL,
  `Telefono` DECIMAL(11) NOT NULL,
  `Notas` LONGTEXT NULL,
  `Datos_Bancarios` VARCHAR(45) NULL,
  PRIMARY KEY (`id_Cliente`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Usuario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Usuario` (
  `Id_Usuario` INT NOT NULL AUTO_INCREMENT,
  `Nombre_usuario` VARCHAR(20) NOT NULL,
  `Password` VARCHAR(45) NOT NULL,
  `eMail` VARCHAR(45) NOT NULL,
  `Tipo _ Usuario` INT NOT NULL,
  `Rol_Id_rol` INT NOT NULL,
  `Cliente_idCliente` INT NOT NULL,
  PRIMARY KEY (`Id_Usuario`),
  UNIQUE INDEX `Nombre_usuario_UNIQUE` (`Nombre_usuario` ASC) VISIBLE,
  UNIQUE INDEX `eMail_UNIQUE` (`eMail` ASC) VISIBLE,
  INDEX `fk_Usuario_Rol1_idx` (`Rol_Id_rol` ASC) VISIBLE,
  INDEX `fk_Usuario_Cliente1_idx` (`Cliente_idCliente` ASC) VISIBLE,
  CONSTRAINT `fk_Usuario_Rol1`
    FOREIGN KEY (`Rol_Id_rol`)
    REFERENCES `ProyectoPeluqueria`.`Rol` (`Id_rol`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Usuario_Cliente1`
    FOREIGN KEY (`Cliente_idCliente`)
    REFERENCES `ProyectoPeluqueria`.`Cliente` (`id_Cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Permisos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Permisos` (
  `Id_permisos` INT NOT NULL AUTO_INCREMENT,
  `Descripcion` VARCHAR(45) NULL,
  PRIMARY KEY (`Id_permisos`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Profesional`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Profesional` (
  `idCliente` INT NOT NULL,
  `Nombre_negocio` VARCHAR(10) NOT NULL,
  `CIF / NIF` INT NOT NULL,
  `Dirección` VARCHAR(45) NOT NULL,
  `Telefono` DECIMAL(11) NOT NULL,
  `Horario_Apertura` DATETIME(6) NULL,
  `Descripcion` VARCHAR(150) NULL,
  `Usuario_Id_Usuario` INT NOT NULL,
  PRIMARY KEY (`idCliente`),
  UNIQUE INDEX `CIF / NIF_UNIQUE` (`CIF / NIF` ASC) VISIBLE,
  INDEX `fk_Profesional_Usuario1_idx` (`Usuario_Id_Usuario` ASC) VISIBLE,
  CONSTRAINT `fk_Profesional_Usuario1`
    FOREIGN KEY (`Usuario_Id_Usuario`)
    REFERENCES `ProyectoPeluqueria`.`Usuario` (`Id_Usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Factura`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Factura` (
  `id_Factura` VARCHAR(45) NOT NULL,
  `Fecha` DATE NOT NULL,
  `Total` DECIMAL(2) NOT NULL,
  `Tipo` CHAR(1) NOT NULL,
  PRIMARY KEY (`id_Factura`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Citas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Citas` (
  `id _ Citas` INT NOT NULL,
  `Fecha_Hora` DATETIME(6) NOT NULL,
  `Metodo_Pago` VARCHAR(45) NULL,
  `Estado` CHAR(1) NULL,
  `Factura_id_Factura` VARCHAR(45) NOT NULL,
  `Cliente_id_Cliente` INT NOT NULL,
  PRIMARY KEY (`id _ Citas`),
  INDEX `fk_Citas_Factura1_idx` (`Factura_id_Factura` ASC) VISIBLE,
  INDEX `fk_Citas_Cliente1_idx` (`Cliente_id_Cliente` ASC) VISIBLE,
  CONSTRAINT `fk_Citas_Factura1`
    FOREIGN KEY (`Factura_id_Factura`)
    REFERENCES `ProyectoPeluqueria`.`Factura` (`id_Factura`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Citas_Cliente1`
    FOREIGN KEY (`Cliente_id_Cliente`)
    REFERENCES `ProyectoPeluqueria`.`Cliente` (`id_Cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Permisos_has_Rol`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Permisos_has_Rol` (
  `Permisos_Id_permisos` INT NOT NULL,
  `Rol_Id_rol` INT NOT NULL,
  PRIMARY KEY (`Permisos_Id_permisos`, `Rol_Id_rol`),
  INDEX `fk_Permisos_has_Rol_Rol1_idx` (`Rol_Id_rol` ASC) VISIBLE,
  INDEX `fk_Permisos_has_Rol_Permisos1_idx` (`Permisos_Id_permisos` ASC) VISIBLE,
  CONSTRAINT `fk_Permisos_has_Rol_Permisos1`
    FOREIGN KEY (`Permisos_Id_permisos`)
    REFERENCES `ProyectoPeluqueria`.`Permisos` (`Id_permisos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Permisos_has_Rol_Rol1`
    FOREIGN KEY (`Rol_Id_rol`)
    REFERENCES `ProyectoPeluqueria`.`Rol` (`Id_rol`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Servicio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Servicio` (
  `id _ Servicio` INT NOT NULL,
  `Nombre _ Servicio` VARCHAR(50) NOT NULL,
  `Precio` DECIMAL(2) NULL,
  `Duracion` TIME NULL,
  PRIMARY KEY (`id _ Servicio`),
  UNIQUE INDEX `Nombre _ Servicio_UNIQUE` (`Nombre _ Servicio` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Servicio_has_Profesional`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Servicio_has_Profesional` (
  `Servicio_id _ Servicio` INT NOT NULL,
  `Profesional_idCliente` INT NOT NULL,
  PRIMARY KEY (`Servicio_id _ Servicio`, `Profesional_idCliente`),
  INDEX `fk_Servicio_has_Profesional_Profesional1_idx` (`Profesional_idCliente` ASC) VISIBLE,
  INDEX `fk_Servicio_has_Profesional_Servicio1_idx` (`Servicio_id _ Servicio` ASC) VISIBLE,
  CONSTRAINT `fk_Servicio_has_Profesional_Servicio1`
    FOREIGN KEY (`Servicio_id _ Servicio`)
    REFERENCES `ProyectoPeluqueria`.`Servicio` (`id _ Servicio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Servicio_has_Profesional_Profesional1`
    FOREIGN KEY (`Profesional_idCliente`)
    REFERENCES `ProyectoPeluqueria`.`Profesional` (`idCliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProyectoPeluqueria`.`Servicio_has_Citas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProyectoPeluqueria`.`Servicio_has_Citas` (
  `Servicio_id _ Servicio` INT NOT NULL,
  `Citas_id _ Citas` INT NOT NULL,
  PRIMARY KEY (`Servicio_id _ Servicio`, `Citas_id _ Citas`),
  INDEX `fk_Servicio_has_Citas_Citas1_idx` (`Citas_id _ Citas` ASC) VISIBLE,
  INDEX `fk_Servicio_has_Citas_Servicio1_idx` (`Servicio_id _ Servicio` ASC) VISIBLE,
  CONSTRAINT `fk_Servicio_has_Citas_Servicio1`
    FOREIGN KEY (`Servicio_id _ Servicio`)
    REFERENCES `ProyectoPeluqueria`.`Servicio` (`id _ Servicio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Servicio_has_Citas_Citas1`
    FOREIGN KEY (`Citas_id _ Citas`)
    REFERENCES `ProyectoPeluqueria`.`Citas` (`id _ Citas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
