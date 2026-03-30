CREATE TABLE "Users" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Users" PRIMARY KEY AUTOINCREMENT,
    "Username" TEXT NOT NULL,
    "PasswordHash" TEXT NOT NULL,
    "Email" TEXT NOT NULL,
    "FirstName" TEXT NOT NULL,
    "LastName" TEXT NOT NULL,
    "Phone" TEXT NULL,
    "Role" INTEGER NOT NULL,
    "CreatedAt" TEXT NOT NULL,
    "IsActive" INTEGER NOT NULL
);


CREATE TABLE "Veterinarians" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Veterinarians" PRIMARY KEY AUTOINCREMENT,
    "FirstName" TEXT NOT NULL,
    "LastName" TEXT NOT NULL,
    "Specialization" TEXT NOT NULL,
    "Phone" TEXT NOT NULL,
    "Email" TEXT NOT NULL,
    "Bio" TEXT NOT NULL,
    "ImageUrl" TEXT NULL,
    "IsActive" INTEGER NOT NULL
);


CREATE TABLE "VetServices" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_VetServices" PRIMARY KEY AUTOINCREMENT,
    "Name" TEXT NOT NULL,
    "Description" TEXT NOT NULL,
    "Price" TEXT NOT NULL,
    "DurationMinutes" INTEGER NOT NULL,
    "IsActive" INTEGER NOT NULL
);


CREATE TABLE "Animals" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Animals" PRIMARY KEY AUTOINCREMENT,
    "Name" TEXT NOT NULL,
    "Species" TEXT NOT NULL,
    "Breed" TEXT NULL,
    "DateOfBirth" TEXT NULL,
    "Gender" INTEGER NOT NULL,
    "Weight" TEXT NULL,
    "Color" TEXT NULL,
    "Notes" TEXT NULL,
    "OwnerId" INTEGER NOT NULL,
    CONSTRAINT "FK_Animals_Users_OwnerId" FOREIGN KEY ("OwnerId") REFERENCES "Users" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "Appointments" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Appointments" PRIMARY KEY AUTOINCREMENT,
    "AppointmentDate" TEXT NOT NULL,
    "Status" INTEGER NOT NULL,
    "Notes" TEXT NULL,
    "OwnerId" INTEGER NOT NULL,
    "AnimalId" INTEGER NOT NULL,
    "VeterinarianId" INTEGER NOT NULL,
    "ServiceId" INTEGER NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Appointments_Animals_AnimalId" FOREIGN KEY ("AnimalId") REFERENCES "Animals" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Appointments_Users_OwnerId" FOREIGN KEY ("OwnerId") REFERENCES "Users" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_Appointments_VetServices_ServiceId" FOREIGN KEY ("ServiceId") REFERENCES "VetServices" ("Id") ON DELETE SET NULL,
    CONSTRAINT "FK_Appointments_Veterinarians_VeterinarianId" FOREIGN KEY ("VeterinarianId") REFERENCES "Veterinarians" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "MedicalRecords" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_MedicalRecords" PRIMARY KEY AUTOINCREMENT,
    "AnimalId" INTEGER NOT NULL,
    "VeterinarianId" INTEGER NOT NULL,
    "RecordDate" TEXT NOT NULL,
    "Diagnosis" TEXT NOT NULL,
    "Treatment" TEXT NOT NULL,
    "Prescription" TEXT NULL,
    "Notes" TEXT NULL,
    "FollowUpDate" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_MedicalRecords_Animals_AnimalId" FOREIGN KEY ("AnimalId") REFERENCES "Animals" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_MedicalRecords_Veterinarians_VeterinarianId" FOREIGN KEY ("VeterinarianId") REFERENCES "Veterinarians" ("Id") ON DELETE RESTRICT
);


CREATE TABLE "Vaccinations" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Vaccinations" PRIMARY KEY AUTOINCREMENT,
    "AnimalId" INTEGER NOT NULL,
    "VaccineName" TEXT NOT NULL,
    "VaccineDate" TEXT NOT NULL,
    "NextDueDate" TEXT NULL,
    "VeterinarianId" INTEGER NULL,
    "Notes" TEXT NULL,
    "BatchNumber" TEXT NULL,
    "CreatedAt" TEXT NOT NULL,
    CONSTRAINT "FK_Vaccinations_Animals_AnimalId" FOREIGN KEY ("AnimalId") REFERENCES "Animals" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_Vaccinations_Veterinarians_VeterinarianId" FOREIGN KEY ("VeterinarianId") REFERENCES "Veterinarians" ("Id") ON DELETE SET NULL
);


CREATE INDEX "IX_Animals_OwnerId" ON "Animals" ("OwnerId");


CREATE INDEX "IX_Appointments_AnimalId" ON "Appointments" ("AnimalId");


CREATE INDEX "IX_Appointments_OwnerId" ON "Appointments" ("OwnerId");


CREATE INDEX "IX_Appointments_ServiceId" ON "Appointments" ("ServiceId");


CREATE INDEX "IX_Appointments_VeterinarianId" ON "Appointments" ("VeterinarianId");


CREATE INDEX "IX_MedicalRecords_AnimalId" ON "MedicalRecords" ("AnimalId");


CREATE INDEX "IX_MedicalRecords_VeterinarianId" ON "MedicalRecords" ("VeterinarianId");


CREATE UNIQUE INDEX "IX_Users_Email" ON "Users" ("Email");


CREATE UNIQUE INDEX "IX_Users_Username" ON "Users" ("Username");


CREATE INDEX "IX_Vaccinations_AnimalId" ON "Vaccinations" ("AnimalId");


CREATE INDEX "IX_Vaccinations_VeterinarianId" ON "Vaccinations" ("VeterinarianId");


