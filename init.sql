-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema idojaras
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `idojaras` ;

-- -----------------------------------------------------
-- Schema idojaras
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `idojaras` DEFAULT CHARACTER SET utf8 ;
USE `idojaras` ;

-- -----------------------------------------------------
-- Table `idojaras`.`varos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `idojaras`.`varos` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `varosnev` VARCHAR(45) NULL,
  `lakossag` DOUBLE NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `idojaras`.`naplobej`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `idojaras`.`naplobej` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `datum` DATE NULL,
  `hom` DOUBLE NULL,
  `varos_id` INT NOT NULL,
  PRIMARY KEY (`id`, `varos_id`),
  INDEX `fk_naplobej_varos_idx` (`varos_id` ASC),
  CONSTRAINT `fk_naplobej_varos`
    FOREIGN KEY (`varos_id`)
    REFERENCES `idojaras`.`varos` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- -----------------------------------------------------
-- Data for table `idojaras`.`varos`
-- -----------------------------------------------------
START TRANSACTION;
USE `idojaras`;
INSERT INTO `idojaras`.`varos` (`id`, `varosnev`, `lakossag`) VALUES (1, 'London', 8.9);
INSERT INTO `idojaras`.`varos` (`id`, `varosnev`, `lakossag`) VALUES (2, 'Párizs', 2.1);
INSERT INTO `idojaras`.`varos` (`id`, `varosnev`, `lakossag`) VALUES (3, 'Budapest', 1.7);

COMMIT;


-- -----------------------------------------------------
-- Data for table `idojaras`.`naplobej`
-- -----------------------------------------------------
START TRANSACTION;
USE `idojaras`;
INSERT INTO `idojaras`.`naplobej` (`id`, `datum`, `hom`, `varos_id`) VALUES (1, '2024-11-18', 10, 1);
INSERT INTO `idojaras`.`naplobej` (`id`, `datum`, `hom`, `varos_id`) VALUES (2, '2024-11-20', 9, 1);
INSERT INTO `idojaras`.`naplobej` (`id`, `datum`, `hom`, `varos_id`) VALUES (3, '2024-11-18', 5, 3);
INSERT INTO `idojaras`.`naplobej` (`id`, `datum`, `hom`, `varos_id`) VALUES (4, '2024-11-19', 7, 3);
INSERT INTO `idojaras`.`naplobej` (`id`, `datum`, `hom`, `varos_id`) VALUES (5, '2024-11-20', 6, 3);

COMMIT;

