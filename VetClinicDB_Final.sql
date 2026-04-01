-- MySQL Database Schema for VetClinicDB
-- Exported from SQLite with actual data
-- Character set: UTF-8

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create database if not exists
CREATE DATABASE IF NOT EXISTS VetClinicDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE VetClinicDB;

-- Drop existing tables if needed
DROP TABLE IF EXISTS `Vaccinations`;
DROP TABLE IF EXISTS `MedicalRecords`;
DROP TABLE IF EXISTS `Appointments`;
DROP TABLE IF EXISTS `Animals`;
DROP TABLE IF EXISTS `VetServices`;
DROP TABLE IF EXISTS `Veterinarians`;
DROP TABLE IF EXISTS `Users`;

-- Create Users table
CREATE TABLE `Users` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Username` VARCHAR(255) NOT NULL UNIQUE,
    `PasswordHash` VARCHAR(500) NOT NULL,
    `Email` VARCHAR(255) NOT NULL UNIQUE,
    `FirstName` VARCHAR(100),
    `LastName` VARCHAR(100),
    `Phone` VARCHAR(20),
    `Role` INT NOT NULL,
    `CreatedAt` DATETIME,
    `IsActive` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Veterinarians table
CREATE TABLE `Veterinarians` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `FirstName` VARCHAR(100),
    `LastName` VARCHAR(100),
    `Specialization` VARCHAR(255),
    `Phone` VARCHAR(20),
    `Email` VARCHAR(255),
    `Bio` LONGTEXT,
    `ImageUrl` VARCHAR(500),
    `IsActive` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create VetServices table
CREATE TABLE `VetServices` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Name` VARCHAR(255),
    `Description` LONGTEXT,
    `Price` VARCHAR(50),
    `DurationMinutes` INT,
    `IsActive` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Animals table
CREATE TABLE `Animals` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Name` VARCHAR(255),
    `Species` VARCHAR(100),
    `Breed` VARCHAR(100),
    `DateOfBirth` DATE,
    `Gender` INT,
    `Weight` VARCHAR(50),
    `Color` VARCHAR(100),
    `Notes` LONGTEXT,
    `OwnerId` INT,
    CONSTRAINT `FK_Animals_Users` FOREIGN KEY (`OwnerId`) REFERENCES `Users` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Appointments table
CREATE TABLE `Appointments` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `AppointmentDate` DATETIME,
    `Status` INT,
    `Notes` LONGTEXT,
    `OwnerId` INT,
    `AnimalId` INT,
    `VeterinarianId` INT,
    `ServiceId` INT,
    `CreatedAt` DATETIME,
    CONSTRAINT `FK_Appointments_Animals` FOREIGN KEY (`AnimalId`) REFERENCES `Animals` (`Id`),
    CONSTRAINT `FK_Appointments_Users` FOREIGN KEY (`OwnerId`) REFERENCES `Users` (`Id`),
    CONSTRAINT `FK_Appointments_Veterinarians` FOREIGN KEY (`VeterinarianId`) REFERENCES `Veterinarians` (`Id`),
    CONSTRAINT `FK_Appointments_VetServices` FOREIGN KEY (`ServiceId`) REFERENCES `VetServices` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create MedicalRecords table
CREATE TABLE `MedicalRecords` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `AnimalId` INT,
    `VeterinarianId` INT,
    `RecordDate` DATE,
    `Diagnosis` LONGTEXT,
    `Treatment` LONGTEXT,
    `Prescription` LONGTEXT,
    `Notes` LONGTEXT,
    `FollowUpDate` DATE,
    `CreatedAt` DATETIME,
    CONSTRAINT `FK_MedicalRecords_Animals` FOREIGN KEY (`AnimalId`) REFERENCES `Animals` (`Id`),
    CONSTRAINT `FK_MedicalRecords_Veterinarians` FOREIGN KEY (`VeterinarianId`) REFERENCES `Veterinarians` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Vaccinations table
CREATE TABLE `Vaccinations` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `AnimalId` INT,
    `VaccineName` VARCHAR(255),
    `VaccineDate` DATE,
    `NextDueDate` DATE,
    `VeterinarianId` INT,
    `Notes` LONGTEXT,
    `BatchNumber` VARCHAR(100),
    `CreatedAt` DATETIME,
    CONSTRAINT `FK_Vaccinations_Animals` FOREIGN KEY (`AnimalId`) REFERENCES `Animals` (`Id`),
    CONSTRAINT `FK_Vaccinations_Veterinarians` FOREIGN KEY (`VeterinarianId`) REFERENCES `Veterinarians` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- User Data
INSERT INTO Users (Id, Username, PasswordHash, Email, FirstName, LastName, Phone, Role, CreatedAt, IsActive) VALUES (1, 'admin', 'stPFLesbOzporPLL0RZCkw==:NgbKt3ZzrdQKCbL296xyGTX+rfwx9y4+gjdxRV0mT9E=', 'admin@vetclinic.bg', 'Admin', 'User', '0888123456', 0, '2026-03-20 15:17:26', 1);
INSERT INTO Users (Id, Username, PasswordHash, Email, FirstName, LastName, Phone, Role, CreatedAt, IsActive) VALUES (2, 'owner1', 'Rcp513cdzkoghYSWbpGTgA==:0UZR4fao2a06vdZM7RAhCW8VbYRhh+Mt1JiwacM0iXw=', 'owner1@mail.bg', 'Petar', 'Stoianov', '0888555666', 2, '2026-03-20 15:17:26', 1);
INSERT INTO Users (Id, Username, PasswordHash, Email, FirstName, LastName, Phone, Role, CreatedAt, IsActive) VALUES (3, 'owner2', 'QLQSldsSiQ0TCNlHoHp+nA==:8Oa3Gm8EH+KlcXSANfkf9JYE2zTLlh6/npGAJ1MZ/uc=', 'owner2@mail.bg', 'Elena', 'Vasileva', '0888777888', 2, '2026-03-20 15:17:26', 1);
INSERT INTO Users (Id, Username, PasswordHash, Email, FirstName, LastName, Phone, Role, CreatedAt, IsActive) VALUES (4, 'marinova123', 'YCRPDiY1cP3YYyQw7WqPeQ==:4r7PBw8NAP2amIWv4wnJxWgQ8VICPFlgWG/tNdm+FgE=', 'marinova@gmail.com', 'Jana', 'Marinova', '077777770', 2, '2026-03-20 15:20:01', 1);
