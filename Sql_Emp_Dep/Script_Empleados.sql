-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Departamentos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Departamentos` (
  `ID_Departamento` INT NOT NULL,
  `NombreDepartamento` VARCHAR(50) NULL,
  PRIMARY KEY (`ID_Departamento`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Empleados`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Empleados` (
  `ID_Empleado` INT NOT NULL,
  `Nombre_Empleado` VARCHAR(100) NULL,
  `Cargo` VARCHAR(50) NULL,
  `Salario` DECIMAL(10,2) NULL,
  `ID_Departamento` INT NOT NULL,
  PRIMARY KEY (`ID_Empleado`, `ID_Departamento`),
  INDEX `fk_Empleados_Departamentos_idx` (`ID_Departamento` ASC) VISIBLE,
  CONSTRAINT `fk_Empleados_Departamentos`
    FOREIGN KEY (`ID_Departamento`)
    REFERENCES `mydb`.`Departamentos` (`ID_Departamento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
