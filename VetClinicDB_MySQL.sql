-- MySQL Database Schema for VetClinicDB
-- Generated from Entity Framework Core Model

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
    `PasswordHash` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(255) NOT NULL UNIQUE,
    `FirstName` VARCHAR(100) NOT NULL,
    `LastName` VARCHAR(100) NOT NULL,
    `Phone` VARCHAR(20) NULL,
    `Role` INT NOT NULL,
    `CreatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `IsActive` TINYINT(1) NOT NULL DEFAULT 1,
    INDEX `idx_Username` (`Username`),
    INDEX `idx_Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Veterinarians table
CREATE TABLE `Veterinarians` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `FirstName` VARCHAR(100) NOT NULL,
    `LastName` VARCHAR(100) NOT NULL,
    `Specialization` VARCHAR(255) NOT NULL,
    `Phone` VARCHAR(20) NOT NULL,
    `Email` VARCHAR(255) NOT NULL UNIQUE,
    `Bio` TEXT NOT NULL,
    `ImageUrl` VARCHAR(500) NULL,
    `IsActive` TINYINT(1) NOT NULL DEFAULT 1,
    INDEX `idx_Email` (`Email`),
    INDEX `idx_Active` (`IsActive`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create VetServices table
CREATE TABLE `VetServices` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Name` VARCHAR(255) NOT NULL,
    `Description` TEXT NOT NULL,
    `Price` DECIMAL(10,2) NOT NULL,
    `DurationMinutes` INT NOT NULL,
    `IsActive` TINYINT(1) NOT NULL DEFAULT 1,
    INDEX `idx_Active` (`IsActive`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Animals table
CREATE TABLE `Animals` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Name` VARCHAR(255) NOT NULL,
    `Species` VARCHAR(100) NOT NULL,
    `Breed` VARCHAR(100) NULL,
    `DateOfBirth` DATE NULL,
    `Gender` INT NOT NULL,
    `Weight` DECIMAL(10,2) NULL,
    `Color` VARCHAR(100) NULL,
    `Notes` TEXT NULL,
    `OwnerId` INT NOT NULL,
    CONSTRAINT `FK_Animals_Users_OwnerId` FOREIGN KEY (`OwnerId`) 
        REFERENCES `Users` (`Id`) ON DELETE RESTRICT,
    INDEX `idx_OwnerId` (`OwnerId`),
    INDEX `idx_Species` (`Species`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Appointments table
CREATE TABLE `Appointments` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `AppointmentDate` DATETIME NOT NULL,
    `Status` INT NOT NULL,
    `Notes` TEXT NULL,
    `OwnerId` INT NOT NULL,
    `AnimalId` INT NOT NULL,
    `VeterinarianId` INT NOT NULL,
    `ServiceId` INT NULL,
    `CreatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `FK_Appointments_Animals_AnimalId` FOREIGN KEY (`AnimalId`) 
        REFERENCES `Animals` (`Id`) ON DELETE RESTRICT,
    CONSTRAINT `FK_Appointments_Users_OwnerId` FOREIGN KEY (`OwnerId`) 
        REFERENCES `Users` (`Id`) ON DELETE RESTRICT,
    CONSTRAINT `FK_Appointments_VetServices_ServiceId` FOREIGN KEY (`ServiceId`) 
        REFERENCES `VetServices` (`Id`) ON DELETE SET NULL,
    CONSTRAINT `FK_Appointments_Veterinarians_VeterinarianId` FOREIGN KEY (`VeterinarianId`) 
        REFERENCES `Veterinarians` (`Id`) ON DELETE RESTRICT,
    INDEX `idx_AppointmentDate` (`AppointmentDate`),
    INDEX `idx_Status` (`Status`),
    INDEX `idx_OwnerId` (`OwnerId`),
    INDEX `idx_AnimalId` (`AnimalId`),
    INDEX `idx_VeterinarianId` (`VeterinarianId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create MedicalRecords table
CREATE TABLE `MedicalRecords` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `AnimalId` INT NOT NULL,
    `VeterinarianId` INT NOT NULL,
    `RecordDate` DATE NOT NULL,
    `Diagnosis` TEXT NOT NULL,
    `Treatment` TEXT NOT NULL,
    `Prescription` TEXT NULL,
    `Notes` TEXT NULL,
    `FollowUpDate` DATE NULL,
    `CreatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `FK_MedicalRecords_Animals_AnimalId` FOREIGN KEY (`AnimalId`) 
        REFERENCES `Animals` (`Id`) ON DELETE CASCADE,
    CONSTRAINT `FK_MedicalRecords_Veterinarians_VeterinarianId` FOREIGN KEY (`VeterinarianId`) 
        REFERENCES `Veterinarians` (`Id`) ON DELETE RESTRICT,
    INDEX `idx_AnimalId` (`AnimalId`),
    INDEX `idx_VeterinarianId` (`VeterinarianId`),
    INDEX `idx_RecordDate` (`RecordDate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Vaccinations table
CREATE TABLE `Vaccinations` (
    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `AnimalId` INT NOT NULL,
    `VaccineName` VARCHAR(255) NOT NULL,
    `VaccineDate` DATE NOT NULL,
    `NextDueDate` DATE NULL,
    `VeterinarianId` INT NULL,
    `Notes` TEXT NULL,
    `BatchNumber` VARCHAR(100) NULL,
    `CreatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `FK_Vaccinations_Animals_AnimalId` FOREIGN KEY (`AnimalId`) 
        REFERENCES `Animals` (`Id`) ON DELETE CASCADE,
    CONSTRAINT `FK_Vaccinations_Veterinarians_VeterinarianId` FOREIGN KEY (`VeterinarianId`) 
        REFERENCES `Veterinarians` (`Id`) ON DELETE SET NULL,
    INDEX `idx_AnimalId` (`AnimalId`),
    INDEX `idx_VeterinarianId` (`VeterinarianId`),
    INDEX `idx_VaccineDate` (`VaccineDate`),
    INDEX `idx_NextDueDate` (`NextDueDate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Optional: Insert sample data
-- Users (roles: 0=Admin, 1=Veterinarian, 2=Owner)
INSERT INTO `Users` (`Username`, `PasswordHash`, `Email`, `FirstName`, `LastName`, `Phone`, `Role`, `IsActive`) VALUES
('admin', 'hashed_password_admin', 'admin@vetclinic.com', 'Admin', 'User', '+359888123456', 0, 1),
('owner1', 'hashed_password_owner', 'owner@example.com', 'John', 'Owner', '+359888654321', 2, 1);

-- Veterinarians
INSERT INTO `Veterinarians` (`FirstName`, `LastName`, `Specialization`, `Phone`, `Email`, `Bio`, `IsActive`) VALUES
('Dr. Ivan', 'Petrov', 'General Practice', '+359888111111', 'ivan@vetclinic.com', 'Experienced veterinarian with 10 years of practice', 1),
('Dr. Maria', 'Ivanova', 'Surgery', '+359888222222', 'maria@vetclinic.com', 'Specialized in surgical procedures', 1);

-- VetServices
INSERT INTO `VetServices` (`Name`, `Description`, `Price`, `DurationMinutes`, `IsActive`) VALUES
('Routine Checkup', 'General health examination', 50.00, 30, 1),
('Vaccination', 'Annual vaccination shots', 35.00, 20, 1),
('Dental Cleaning', 'Professional teeth cleaning', 100.00, 45, 1),
('Surgery', 'Surgical procedures', 300.00, 120, 1);

