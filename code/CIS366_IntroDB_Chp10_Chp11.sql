-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema if26clayr_sales
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `if26clayr_sales` ;

-- -----------------------------------------------------
-- Schema if26clayr_sales
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `if26clayr_sales` DEFAULT CHARACTER SET utf8 ;
USE `if26clayr_sales` ;

-- -----------------------------------------------------
-- Table `if26clayr_sales`.`gender`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`gender` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`gender` (
  `id` TINYINT UNSIGNED NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_description` (`description` ASC))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`country`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`country` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`country` (
  `id` SMALLINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `description_UNIQUE` (`name` ASC))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`store`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`store` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`store` (
  `id` SMALLINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `address_line1` VARCHAR(255) NOT NULL,
  `address_line2` VARCHAR(255) NULL,
  `city` VARCHAR(255) NOT NULL,
  `state` VARCHAR(255) NOT NULL,
  `zip` VARCHAR(255) NOT NULL,
  `country_id` SMALLINT UNSIGNED NOT NULL,
  `phone_number` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `store_name` (`name` ASC),
  INDEX `store_city` (`city` ASC),
  INDEX `store_state` (`state` ASC),
  INDEX `fk_store_country1_idx` (`country_id` ASC),
  CONSTRAINT `fk_store_country1`
    FOREIGN KEY (`country_id`)
    REFERENCES `if26clayr_sales`.`country` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`employee`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`employee` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`employee` (
  `id` INT UNSIGNED NOT NULL,
  `store_id` SMALLINT UNSIGNED NOT NULL,
  `first_name` VARCHAR(255) NOT NULL,
  `last_name` VARCHAR(255) NOT NULL,
  `middle_initial` VARCHAR(255) NULL,
  `address_line1` VARCHAR(255) NOT NULL,
  `address_line2` VARCHAR(255) NULL,
  `city` VARCHAR(255) NOT NULL,
  `state` VARCHAR(255) NOT NULL,
  `zip` VARCHAR(255) NOT NULL,
  `country_id` SMALLINT UNSIGNED NOT NULL,
  `phone_number` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `start_date` DATE NOT NULL,
  `end_date` DATE NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `employee_first_name` (`first_name` ASC),
  INDEX `employee_last_name` (`last_name` ASC),
  INDEX `employee_city` (`city` ASC),
  INDEX `employee_state` (`state` ASC),
  INDEX `employee_start_date` (`start_date` ASC),
  INDEX `employee_end_date` (`end_date` ASC),
  INDEX `fk_employee_country1_idx` (`country_id` ASC),
  INDEX `fk_employee_store1_idx` (`store_id` ASC),
  CONSTRAINT `fk_employee_country1`
    FOREIGN KEY (`country_id`)
    REFERENCES `if26clayr_sales`.`country` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_employee_store1`
    FOREIGN KEY (`store_id`)
    REFERENCES `if26clayr_sales`.`store` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`category`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`category` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`category` (
  `id` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `description` VARCHAR(255) NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_description` (`description` ASC))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`color`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`color` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`color` (
  `id` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `description` VARCHAR(255) NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `description_UNIQUE` (`description` ASC))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`size`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`size` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`size` (
  `id` SMALLINT UNSIGNED NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `country_id` SMALLINT UNSIGNED NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_description` (`description` ASC),
  INDEX `idx_fk_size_country1` (`country_id` ASC),
  CONSTRAINT `fk_size_country1`
    FOREIGN KEY (`country_id`)
    REFERENCES `if26clayr_sales`.`country` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`item`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`item` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`item` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(255) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `category_id` SMALLINT UNSIGNED NOT NULL,
  `gender_id` TINYINT UNSIGNED NOT NULL,
  `color_id` SMALLINT UNSIGNED NULL,
  `size_id` SMALLINT UNSIGNED NOT NULL,
  `price` DECIMAL(10,2) UNSIGNED NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `code_UNIQUE` (`code` ASC),
  INDEX `idx_description` (`description` ASC),
  INDEX `fk_item_category1_idx` (`category_id` ASC),
  INDEX `fk_item_color1_idx` (`color_id` ASC),
  INDEX `fk_item_size1_idx` (`size_id` ASC),
  INDEX `fk_item_gender1_idx` (`gender_id` ASC),
  CONSTRAINT `fk_item_category1`
    FOREIGN KEY (`category_id`)
    REFERENCES `if26clayr_sales`.`category` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_item_color1`
    FOREIGN KEY (`color_id`)
    REFERENCES `if26clayr_sales`.`color` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_item_size1`
    FOREIGN KEY (`size_id`)
    REFERENCES `if26clayr_sales`.`size` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_item_gender1`
    FOREIGN KEY (`gender_id`)
    REFERENCES `if26clayr_sales`.`gender` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`customer`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`customer` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`customer` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(255) NOT NULL,
  `last_name` VARCHAR(255) NOT NULL,
  `middle_initial` VARCHAR(255) NULL,
  `address_line1` VARCHAR(255) NOT NULL,
  `address_line2` VARCHAR(255) NULL,
  `city` VARCHAR(255) NOT NULL,
  `state` VARCHAR(255) NOT NULL,
  `zip` VARCHAR(255) NOT NULL,
  `country_id` SMALLINT UNSIGNED NOT NULL,
  `phone_number` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `audit_userid` INT UNSIGNED NOT NULL,
  `audit_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `customer_first_name` (`first_name` ASC),
  INDEX `customer_last_name` (`last_name` ASC),
  INDEX `customer_city` (`city` ASC),
  INDEX `customer_state` (`state` ASC),
  INDEX `fk_customer_country1_idx` (`country_id` ASC),
  CONSTRAINT `fk_customer_country1`
    FOREIGN KEY (`country_id`)
    REFERENCES `if26clayr_sales`.`country` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`transaction`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`transaction` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`transaction` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `store_id` SMALLINT UNSIGNED NOT NULL,
  `salesperson_id` INT UNSIGNED NULL,
  `cashier_id` INT UNSIGNED NULL,
  `customer_id` INT UNSIGNED NOT NULL,
  `register` TINYINT NULL,
  `trans_datetime` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `audit_userid` INT UNSIGNED NOT NULL,
  `update_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `fk_transaction_store1_idx` (`store_id` ASC),
  INDEX `fk_transaction_customer1_idx` (`customer_id` ASC),
  INDEX `fk_transaction_employee2_idx` (`salesperson_id` ASC),
  INDEX `fk_transaction_employee3_idx` (`cashier_id` ASC),
  CONSTRAINT `fk_transaction_store1`
    FOREIGN KEY (`store_id`)
    REFERENCES `if26clayr_sales`.`store` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_transaction_customer1`
    FOREIGN KEY (`customer_id`)
    REFERENCES `if26clayr_sales`.`customer` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_transaction_employee2`
    FOREIGN KEY (`salesperson_id`)
    REFERENCES `if26clayr_sales`.`employee` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_transaction_employee3`
    FOREIGN KEY (`cashier_id`)
    REFERENCES `if26clayr_sales`.`employee` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `if26clayr_sales`.`transaction_item`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `if26clayr_sales`.`transaction_item` ;

CREATE TABLE IF NOT EXISTS `if26clayr_sales`.`transaction_item` (
  `id` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `transaction_id` INT UNSIGNED NOT NULL,
  `item_id` INT UNSIGNED NOT NULL,
  `price` DECIMAL(10,2) UNSIGNED NOT NULL,
  `qty` SMALLINT UNSIGNED NOT NULL,
  `discount` DECIMAL(10,2) UNSIGNED NOT NULL DEFAULT 0,
  `audit_userid` INT UNSIGNED NOT NULL,
  `update_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `fk_transaction_item_item1_idx` (`item_id` ASC),
  INDEX `fk_transaction_item_transaction1_idx` (`transaction_id` ASC),
  CONSTRAINT `fk_transaction_item_item1`
    FOREIGN KEY (`item_id`)
    REFERENCES `if26clayr_sales`.`item` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_transaction_item_transaction1`
    FOREIGN KEY (`transaction_id`)
    REFERENCES `if26clayr_sales`.`transaction` (`id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
