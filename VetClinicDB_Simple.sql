-- MySQL Database Schema for VetClinicDB
-- Simplified version for MySQL Workbench compatibility

CREATE DATABASE IF NOT EXISTS VetClinicDB;
USE VetClinicDB;

-- Users table
CREATE TABLE Users (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(255) UNIQUE NOT NULL,
    PasswordHash VARCHAR(500) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Phone VARCHAR(20),
    Role INT NOT NULL,
    CreatedAt DATETIME,
    IsActive INT
);

-- Veterinarians table
CREATE TABLE Veterinarians (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Specialization VARCHAR(255),
    Phone VARCHAR(20),
    Email VARCHAR(255),
    Bio LONGTEXT,
    ImageUrl VARCHAR(500),
    IsActive INT
);

-- VetServices table
CREATE TABLE VetServices (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255),
    Description LONGTEXT,
    Price VARCHAR(50),
    DurationMinutes INT,
    IsActive INT
);

-- Animals table
CREATE TABLE Animals (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255),
    Species VARCHAR(100),
    Breed VARCHAR(100),
    DateOfBirth DATE,
    Gender INT,
    Weight VARCHAR(50),
    Color VARCHAR(100),
    Notes LONGTEXT,
    OwnerId INT
);

-- Appointments table
CREATE TABLE Appointments (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentDate DATETIME,
    Status INT,
    Notes LONGTEXT,
    OwnerId INT,
    AnimalId INT,
    VeterinarianId INT,
    ServiceId INT,
    CreatedAt DATETIME
);

-- MedicalRecords table
CREATE TABLE MedicalRecords (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    AnimalId INT,
    VeterinarianId INT,
    RecordDate DATE,
    Diagnosis LONGTEXT,
    Treatment LONGTEXT,
    Prescription LONGTEXT,
    Notes LONGTEXT,
    FollowUpDate DATE,
    CreatedAt DATETIME
);

-- Vaccinations table
CREATE TABLE Vaccinations (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    AnimalId INT,
    VaccineName VARCHAR(255),
    VaccineDate DATE,
    NextDueDate DATE,
    VeterinarianId INT,
    Notes LONGTEXT,
    BatchNumber VARCHAR(100),
    CreatedAt DATETIME
);

-- Add Foreign Keys
ALTER TABLE Animals ADD FOREIGN KEY (OwnerId) REFERENCES Users(Id);

ALTER TABLE Appointments ADD FOREIGN KEY (AnimalId) REFERENCES Animals(Id);
ALTER TABLE Appointments ADD FOREIGN KEY (OwnerId) REFERENCES Users(Id);
ALTER TABLE Appointments ADD FOREIGN KEY (VeterinarianId) REFERENCES Veterinarians(Id);
ALTER TABLE Appointments ADD FOREIGN KEY (ServiceId) REFERENCES VetServices(Id);

ALTER TABLE MedicalRecords ADD FOREIGN KEY (AnimalId) REFERENCES Animals(Id);
ALTER TABLE MedicalRecords ADD FOREIGN KEY (VeterinarianId) REFERENCES Veterinarians(Id);

ALTER TABLE Vaccinations ADD FOREIGN KEY (AnimalId) REFERENCES Animals(Id);
ALTER TABLE Vaccinations ADD FOREIGN KEY (VeterinarianId) REFERENCES Veterinarians(Id);

-- Sample data
INSERT INTO Users VALUES (1, 'admin', 'stPFLesbOzporPLL0RZCkw==:NgbKt3ZzrdQKCbL296xyGTX+rfwx9y4+gjdxRV0mT9E=', 'admin@vetclinic.bg', 'Admin', 'User', '0888123456', 0, '2026-03-20 15:17:26', 1);
INSERT INTO Users VALUES (2, 'owner1', 'Rcp513cdzkoghYSWbpGTgA==:0UZR4fao2a06vdZM7RAhCW8VbYRhh+Mt1JiwacM0iXw=', 'owner1@mail.bg', 'Petar', 'Stoianov', '0888555666', 2, '2026-03-20 15:17:26', 1);
INSERT INTO Users VALUES (3, 'owner2', 'QLQSldsSiQ0TCNlHoHp+nA==:8Oa3Gm8EH+KlcXSANfkf9JYE2zTLlh6/npGAJ1MZ/uc=', 'owner2@mail.bg', 'Elena', 'Vasileva', '0888777888', 2, '2026-03-20 15:17:26', 1);
INSERT INTO Users VALUES (4, 'marinova123', 'YCRPDiY1cP3YYyQw7WqPeQ==:4r7PBw8NAP2amIWv4wnJxWgQ8VICPFlgWG/tNdm+FgE=', 'marinova@gmail.com', 'Jana', 'Marinova', '077777770', 2, '2026-03-20 15:20:01', 1);

INSERT INTO Veterinarians VALUES (1, 'Ivan', 'Petrov', 'General Practice', '0888111111', 'ivan@vetclinic.com', 'Experienced veterinarian with 10 years of practice', NULL, 1);
INSERT INTO Veterinarians VALUES (2, 'Maria', 'Ivanova', 'Surgery', '0888222222', 'maria@vetclinic.com', 'Specialized in surgical procedures', NULL, 1);

INSERT INTO VetServices VALUES (1, 'Routine Checkup', 'General health examination', '50.00', 30, 1);
INSERT INTO VetServices VALUES (2, 'Vaccination', 'Annual vaccination shots', '35.00', 20, 1);
INSERT INTO VetServices VALUES (3, 'Dental Cleaning', 'Professional teeth cleaning', '100.00', 45, 1);
INSERT INTO VetServices VALUES (4, 'Surgery', 'Surgical procedures', '300.00', 120, 1);

INSERT INTO Animals VALUES (1, 'Max', 'Dog', 'German Shepherd', NULL, 1, NULL, NULL, NULL, 2);
INSERT INTO Animals VALUES (2, 'Luna', 'Cat', 'Siamese', NULL, 2, NULL, NULL, NULL, 2);
INSERT INTO Animals VALUES (3, 'Buddy', 'Dog', 'Labrador Retriever', NULL, 1, NULL, NULL, NULL, 3);

INSERT INTO Appointments VALUES (1, '2026-04-01 10:00:00', 0, NULL, 2, 1, 1, 1, '2026-03-25 14:30:00');
INSERT INTO Appointments VALUES (2, '2026-04-02 14:00:00', 0, NULL, 3, 3, 2, 2, '2026-03-25 15:00:00');
