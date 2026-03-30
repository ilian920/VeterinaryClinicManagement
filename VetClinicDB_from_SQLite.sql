-- MySQL Database Schema for VetClinicDB
-- Exported from SQLite

-- Drop existing tables if needed
DROP TABLE IF EXISTS `Users`;
DROP TABLE IF EXISTS `sqlite_sequence`;
DROP TABLE IF EXISTS `Veterinarians`;
DROP TABLE IF EXISTS `VetServices`;
DROP TABLE IF EXISTS `Animals`;
DROP TABLE IF EXISTS `Appointments`;
DROP TABLE IF EXISTS `MedicalRecords`;
DROP TABLE IF EXISTS `Vaccinations`;

CREATE TABLE `Users` (
    `Id` INTEGER NOT NULL CONSTRAINT `PK_Users` PRIMARY KEY AUTO_INCREMENT,
    `Username` VARCHAR(255) NOT NULL,
    `PasswordHash` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(255) NOT NULL,
    `FirstName` VARCHAR(255) NOT NULL,
    `LastName` VARCHAR(255) NOT NULL,
    `Phone` VARCHAR(255) NULL,
    `Role` INTEGER NOT NULL,
    `CreatedAt` VARCHAR(255) NOT NULL,
    `IsActive` INTEGER NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `Users` (`Id`, `Username`, `PasswordHash`, `Email`, `FirstName`, `LastName`, `Phone`, `Role`, `CreatedAt`, `IsActive`) VALUES
(1, 'admin', 'stPFLesbOzporPLL0RZCkw==:NgbKt3ZzrdQKCbL296xyGTX+rfwx9y4+gjdxRV0mT9E=', 'admin@vetclinic.bg', 'Admin', 'User', '0888123456', 0, '2026-03-20 15:17:26.478464', 1),
(2, 'owner1', 'Rcp513cdzkoghYSWbpGTgA==:0UZR4fao2a06vdZM7RAhCW8VbYRhh+Mt1JiwacM0iXw=', 'owner1@mail.bg', 'Петър', 'Стоянов', '0888555666', 2, '2026-03-20 15:17:26.55179', 1),
(3, 'owner2', 'QLQSldsSiQ0TCNlHoHp+nA==:8Oa3Gm8EH+KlcXSANfkf9JYE2zTLlh6/npGAJ1MZ/uc=', 'owner2@mail.bg', 'Елена', 'Василева', '0888777888', 2, '2026-03-20 15:17:26.566517', 1),
(4, 'marinova123', 'YCRPDiY1cP3YYyQw7WqPeQ==:4r7PBw8NAP2amIWv4wnJxWgQ8VICPFlgWG/tNdm+FgE=', 'marinova@gmail.com', 'Яна', 'Маринова', '077777770', 2, '2026-03-20 15:20:01.208379', 1);

CREATE TABLE sqlite_sequence(name,seq) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `sqlite_sequence` (`name`, `seq`) VALUES
('Users', 4),
('VetServices', 5),
('Veterinarians', 3),
('Animals', 4),
('Appointments', 2);

CREATE TABLE `Veterinarians` (
    `Id` INTEGER NOT NULL CONSTRAINT `PK_Veterinarians` PRIMARY KEY AUTO_INCREMENT,
    `FirstName` VARCHAR(255) NOT NULL,
    `LastName` VARCHAR(255) NOT NULL,
    `Specialization` VARCHAR(255) NOT NULL,
    `Phone` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(255) NOT NULL,
    `Bio` VARCHAR(255) NOT NULL,
    `ImageUrl` VARCHAR(255) NULL,
    `IsActive` INTEGER NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `Veterinarians` (`Id`, `FirstName`, `LastName`, `Specialization`, `Phone`, `Email`, `Bio`, `ImageUrl`, `IsActive`) VALUES
(1, 'Иван', 'Петров', 'Хирургия', '0888111222', 'ivan.petrov@vetclinic.bg', 'Специалист по малки животни с 15 години опит в ветеринарната хирургия.', '/images/vet-placeholder.jpg', 1),
(2, 'Мария', 'Иванова', 'Дерматология', '0888222333', 'maria.ivanova@vetclinic.bg', 'Експерт по кожни заболявания при домашни любимци.', '/images/vet-placeholder.jpg', 1),
(3, 'Георги', 'Димитров', 'Ортопедия', '0888333444', 'georgi.dimitrov@vetclinic.bg', 'Специалист по ортопедия и рехабилитация на животни.', '/images/vet-placeholder.jpg', 1);

CREATE TABLE `VetServices` (
    `Id` INTEGER NOT NULL CONSTRAINT `PK_VetServices` PRIMARY KEY AUTO_INCREMENT,
    `Name` VARCHAR(255) NOT NULL,
    `Description` VARCHAR(255) NOT NULL,
    `Price` VARCHAR(255) NOT NULL,
    `DurationMinutes` INTEGER NOT NULL,
    `IsActive` INTEGER NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `VetServices` (`Id`, `Name`, `Description`, `Price`, `DurationMinutes`, `IsActive`) VALUES
(1, 'Консултация', 'Общ преглед и консултация', '50.0', 30, 1),
(2, 'Ваксинация', 'Ваксинация срещу основни заболявания', '80.0', 20, 1),
(3, 'Хирургия', 'Хирургична интервенция', '300.0', 120, 1),
(4, 'Дентална процедура', 'Почистване на зъби и дентални процедури', '150.0', 60, 1),
(5, 'Грижа за козина', 'Професионална грижа за козина', '60.0', 45, 1);

CREATE TABLE `Animals` (
    `Id` INTEGER NOT NULL CONSTRAINT `PK_Animals` PRIMARY KEY AUTO_INCREMENT,
    `Name` VARCHAR(255) NOT NULL,
    `Species` VARCHAR(255) NOT NULL,
    `Breed` VARCHAR(255) NULL,
    `DateOfBirth` VARCHAR(255) NULL,
    `Gender` INTEGER NOT NULL,
    `Weight` VARCHAR(255) NULL,
    `Color` VARCHAR(255) NULL,
    `Notes` VARCHAR(255) NULL,
    `OwnerId` INTEGER NOT NULL,
    CONSTRAINT `FK_Animals_Users_OwnerId` FOREIGN KEY (`OwnerId`) REFERENCES `Users` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `Animals` (`Id`, `Name`, `Species`, `Breed`, `DateOfBirth`, `Gender`, `Weight`, `Color`, `Notes`, `OwnerId`) VALUES
(1, 'Макс', 'Куче', 'Лабрадор', '2020-05-15 00:00:00', 0, '30.5', 'Жълт', 'Много приятелски настроен', 2),
(2, 'Луна', 'Котка', 'Персийска', '2021-03-10 00:00:00', 1, '4.2', 'Бяла', 'Нуждае се от специална диета', 2),
(3, 'Рекс', 'Куче', 'Немска овчарка', '2019-08-22 00:00:00', 0, '35.0', 'Черно и кафяво', 'Добре обучен', 3),
(4, 'Рекс', 'Куче', 'йорки', '2024-03-20 00:00:00', 0, '3.0', 'кафяв', NULL, 4);

CREATE TABLE `Appointments` (
    `Id` INTEGER NOT NULL CONSTRAINT `PK_Appointments` PRIMARY KEY AUTO_INCREMENT,
    `AppointmentDate` VARCHAR(255) NOT NULL,
    `Status` INTEGER NOT NULL,
    `Notes` VARCHAR(255) NULL,
    `OwnerId` INTEGER NOT NULL,
    `AnimalId` INTEGER NOT NULL,
    `VeterinarianId` INTEGER NOT NULL,
    `ServiceId` INTEGER NULL,
    `CreatedAt` VARCHAR(255) NOT NULL,
    CONSTRAINT `FK_Appointments_Animals_AnimalId` FOREIGN KEY (`AnimalId`) REFERENCES `Animals` (`Id`) ON DELETE RESTRICT,
    CONSTRAINT `FK_Appointments_Users_OwnerId` FOREIGN KEY (`OwnerId`) REFERENCES `Users` (`Id`) ON DELETE RESTRICT,
    CONSTRAINT `FK_Appointments_VetServices_ServiceId` FOREIGN KEY (`ServiceId`) REFERENCES `VetServices` (`Id`) ON DELETE SET NULL,
    CONSTRAINT `FK_Appointments_Veterinarians_VeterinarianId` FOREIGN KEY (`VeterinarianId`) REFERENCES `Veterinarians` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `Appointments` (`Id`, `AppointmentDate`, `Status`, `Notes`, `OwnerId`, `AnimalId`, `VeterinarianId`, `ServiceId`, `CreatedAt`) VALUES
(1, '2026-03-25 16:23:00', 0, 'има съмнителни обриви', 4, 4, 2, 5, '2026-03-20 15:24:01.595262'),
(2, '2026-03-28 18:31:00', 0, 'преглед', 2, 1, 3, 1, '2026-03-25 17:32:09.086358');

CREATE TABLE `MedicalRecords` (
    `Id` INTEGER NOT NULL CONSTRAINT `PK_MedicalRecords` PRIMARY KEY AUTO_INCREMENT,
    `AnimalId` INTEGER NOT NULL,
    `VeterinarianId` INTEGER NOT NULL,
    `RecordDate` VARCHAR(255) NOT NULL,
    `Diagnosis` VARCHAR(255) NOT NULL,
    `Treatment` VARCHAR(255) NOT NULL,
    `Prescription` VARCHAR(255) NULL,
    `Notes` VARCHAR(255) NULL,
    `FollowUpDate` VARCHAR(255) NULL,
    `CreatedAt` VARCHAR(255) NOT NULL,
    CONSTRAINT `FK_MedicalRecords_Animals_AnimalId` FOREIGN KEY (`AnimalId`) REFERENCES `Animals` (`Id`) ON DELETE CASCADE,
    CONSTRAINT `FK_MedicalRecords_Veterinarians_VeterinarianId` FOREIGN KEY (`VeterinarianId`) REFERENCES `Veterinarians` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `Vaccinations` (
    `Id` INTEGER NOT NULL CONSTRAINT `PK_Vaccinations` PRIMARY KEY AUTO_INCREMENT,
    `AnimalId` INTEGER NOT NULL,
    `VaccineName` VARCHAR(255) NOT NULL,
    `VaccineDate` VARCHAR(255) NOT NULL,
    `NextDueDate` VARCHAR(255) NULL,
    `VeterinarianId` INTEGER NULL,
    `Notes` VARCHAR(255) NULL,
    `BatchNumber` VARCHAR(255) NULL,
    `CreatedAt` VARCHAR(255) NOT NULL,
    CONSTRAINT `FK_Vaccinations_Animals_AnimalId` FOREIGN KEY (`AnimalId`) REFERENCES `Animals` (`Id`) ON DELETE CASCADE,
    CONSTRAINT `FK_Vaccinations_Veterinarians_VeterinarianId` FOREIGN KEY (`VeterinarianId`) REFERENCES `Veterinarians` (`Id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

