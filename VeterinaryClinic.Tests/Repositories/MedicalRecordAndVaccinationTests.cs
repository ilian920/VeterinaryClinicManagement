using Microsoft.EntityFrameworkCore;
using VeterinaryClinic.Data;
using VeterinaryClinic.Data.Entities;
using VeterinaryClinic.Data.Repositories;
using VeterinaryClinic.Services.Helpers;
using VeterinaryClinic.Shared.Enums;

namespace VeterinaryClinic.Tests.Repositories;

public class MedicalRecordRepositoryTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly MedicalRecordRepository _repository;
    private User _owner = null!;
    private Animal _animal = null!;
    private Veterinarian _vet = null!;

    public MedicalRecordRepositoryTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);
        _repository = new MedicalRecordRepository(_context);
    }

    public void Dispose() => _context.Dispose();

    private async Task SeedTestDataAsync()
    {
        _owner = new User { Username = "owner", Email = "owner@test.bg", FirstName = "O", LastName = "O", PasswordHash = "hash", Role = UserRole.Owner, CreatedAt = DateTime.Now, IsActive = true };
        _animal = new Animal { Name = "Животно", Species = "Куче", Gender = AnimalGender.Male };
        _vet = new Veterinarian { FirstName = "В", LastName = "В", Specialization = "S", Phone = "1", Email = "v@v.bg", IsActive = true };

        _context.Users.Add(_owner);
        _context.SaveChanges();
        _animal.OwnerId = _owner.Id;
        
        _context.Animals.Add(_animal);
        _context.Veterinarians.Add(_vet);
        await _context.SaveChangesAsync();
    }

    [Fact]
    public async Task AddAsync_AddsMedicalRecord()
    {
        await SeedTestDataAsync();
        var record = new MedicalRecord
        {
            AnimalId = _animal.Id,
            VeterinarianId = _vet.Id,
            Diagnosis = "Болест",
            Treatment = "Лечение",
            RecordDate = DateTime.Now,
            Notes = "Забележки"
        };

        await _repository.AddAsync(record);
        await _repository.SaveChangesAsync();

        Assert.Equal(1, _context.MedicalRecords.Count());
    }

    [Fact]
    public async Task GetByIdAsync_ReturnsMedicalRecord()
    {
        await SeedTestDataAsync();
        var record = new MedicalRecord
        {
            AnimalId = _animal.Id,
            VeterinarianId = _vet.Id,
            Diagnosis = "Болест",
            Treatment = "Лечение",
            RecordDate = DateTime.Now,
            Notes = "Забележки"
        };
        _context.MedicalRecords.Add(record);
        await _context.SaveChangesAsync();

        var result = await _repository.GetByIdAsync(record.Id);

        Assert.NotNull(result);
        Assert.Equal("Болест", result.Diagnosis);
    }

    [Fact]
    public async Task GetByAnimalIdAsync_ReturnsAnimalRecords()
    {
        await SeedTestDataAsync();
        var record1 = new MedicalRecord { AnimalId = _animal.Id, VeterinarianId = _vet.Id, Diagnosis = "Д1", Treatment = "Л1", RecordDate = DateTime.Now, Notes = "З1" };
        var record2 = new MedicalRecord { AnimalId = _animal.Id, VeterinarianId = _vet.Id, Diagnosis = "Д2", Treatment = "Л2", RecordDate = DateTime.Now, Notes = "З2" };
        _context.MedicalRecords.AddRange(record1, record2);
        await _context.SaveChangesAsync();

        var result = await _repository.GetByAnimalIdAsync(_animal.Id);

        Assert.Equal(2, result.Count());
    }

    [Fact]
    public async Task UpdateAsync_UpdatesMedicalRecord()
    {
        await SeedTestDataAsync();
        var record = new MedicalRecord
        {
            AnimalId = _animal.Id,
            VeterinarianId = _vet.Id,
            Diagnosis = "Първоначална болест",
            Treatment = "Първоначално лечение",
            RecordDate = DateTime.Now,
            Notes = "Първоначални забележки"
        };
        _context.MedicalRecords.Add(record);
        await _context.SaveChangesAsync();

        record.Diagnosis = "Обновена болест";
        await _repository.UpdateAsync(record);
        await _repository.SaveChangesAsync();

        var updated = await _context.MedicalRecords.FindAsync(record.Id);
        Assert.Equal("Обновена болест", updated!.Diagnosis);
    }

    [Fact]
    public async Task DeleteAsync_RemovesMedicalRecord()
    {
        await SeedTestDataAsync();
        var record = new MedicalRecord
        {
            AnimalId = _animal.Id,
            VeterinarianId = _vet.Id,
            Diagnosis = "Болест за бриене",
            Treatment = "Лечение за бриене",
            RecordDate = DateTime.Now,
            Notes = "За бриене"
        };
        _context.MedicalRecords.Add(record);
        await _context.SaveChangesAsync();

        await _repository.DeleteAsync(record);
        await _repository.SaveChangesAsync();

        Assert.Equal(0, _context.MedicalRecords.Count());
    }
}

public class VaccinationRepositoryTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly VaccinationRepository _repository;
    private Animal _animal = null!;
    private Veterinarian _vet = null!;

    public VaccinationRepositoryTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);
        _repository = new VaccinationRepository(_context);
    }

    public void Dispose() => _context.Dispose();

    private async Task SeedTestDataAsync()
    {
        var owner = new User { Username = "owner", Email = "owner@test.bg", FirstName = "O", LastName = "O", PasswordHash = "hash", Role = UserRole.Owner, CreatedAt = DateTime.Now, IsActive = true };
        _animal = new Animal { Name = "Животно", Species = "Куче", Gender = AnimalGender.Male };
        _vet = new Veterinarian { FirstName = "В", LastName = "В", Specialization = "S", Phone = "1", Email = "v@v.bg", IsActive = true };

        _context.Users.Add(owner);
        _context.SaveChanges();
        _animal.OwnerId = owner.Id;
        
        _context.Animals.Add(_animal);
        _context.Veterinarians.Add(_vet);
        await _context.SaveChangesAsync();
    }

    [Fact]
    public async Task AddAsync_AddsVaccination()
    {
        await SeedTestDataAsync();
        var vaccination = new Vaccination
        {
            AnimalId = _animal.Id,
            VaccineName = "Рабия",
            VaccineDate = DateTime.Now,
            VeterinarianId = _vet.Id,
            BatchNumber = "BATCH123"
        };

        await _repository.AddAsync(vaccination);
        await _repository.SaveChangesAsync();

        Assert.Equal(1, _context.Vaccinations.Count());
    }

    [Fact]
    public async Task GetByIdAsync_ReturnsVaccination()
    {
        await SeedTestDataAsync();
        var vaccination = new Vaccination
        {
            AnimalId = _animal.Id,
            VaccineName = "DHPP",
            VaccineDate = DateTime.Now,
            VeterinarianId = _vet.Id,
            BatchNumber = "BATCH456"
        };
        _context.Vaccinations.Add(vaccination);
        await _context.SaveChangesAsync();

        var result = await _repository.GetByIdAsync(vaccination.Id);

        Assert.NotNull(result);
        Assert.Equal("DHPP", result.VaccineName);
    }

    [Fact]
    public async Task GetByAnimalIdAsync_ReturnsAnimalVaccinations()
    {
        await SeedTestDataAsync();
        var vac1 = new Vaccination { AnimalId = _animal.Id, VaccineName = "В1", VaccineDate = DateTime.Now, VeterinarianId = _vet.Id, BatchNumber = "B1" };
        var vac2 = new Vaccination { AnimalId = _animal.Id, VaccineName = "В2", VaccineDate = DateTime.Now, VeterinarianId = _vet.Id, BatchNumber = "B2" };
        _context.Vaccinations.AddRange(vac1, vac2);
        await _context.SaveChangesAsync();

        var result = await _repository.GetByAnimalIdAsync(_animal.Id);

        Assert.Equal(2, result.Count());
    }

    [Fact]
    public async Task UpdateAsync_UpdatesVaccination()
    {
        await SeedTestDataAsync();
        var vaccination = new Vaccination
        {
            AnimalId = _animal.Id,
            VaccineName = "Старо име",
            VaccineDate = DateTime.Now,
            VeterinarianId = _vet.Id,
            BatchNumber = "OLDBATCH"
        };
        _context.Vaccinations.Add(vaccination);
        await _context.SaveChangesAsync();

        vaccination.VaccineName = "Ново име";
        await _repository.UpdateAsync(vaccination);
        await _repository.SaveChangesAsync();

        var updated = await _context.Vaccinations.FindAsync(vaccination.Id);
        Assert.Equal("Ново име", updated!.VaccineName);
    }

    [Fact]
    public async Task DeleteAsync_RemovesVaccination()
    {
        await SeedTestDataAsync();
        var vaccination = new Vaccination
        {
            AnimalId = _animal.Id,
            VaccineName = "За бриене",
            VaccineDate = DateTime.Now,
            VeterinarianId = _vet.Id,
            BatchNumber = "DELETE"
        };
        _context.Vaccinations.Add(vaccination);
        await _context.SaveChangesAsync();

        await _repository.DeleteAsync(vaccination);
        await _repository.SaveChangesAsync();

        Assert.Equal(0, _context.Vaccinations.Count());
    }

    [Fact]
    public async Task GetOverdueAsync_ReturnsOverdueVaccinations()
    {
        await SeedTestDataAsync();
        var overdueVac = new Vaccination { AnimalId = _animal.Id, VaccineName = "Просрочена", VaccineDate = DateTime.Now.AddDays(-60), NextDueDate = DateTime.Now.AddDays(-10), VeterinarianId = _vet.Id, BatchNumber = "OVERDUE" };
        var upToDateVac = new Vaccination { AnimalId = _animal.Id, VaccineName = "В ред", VaccineDate = DateTime.Now, NextDueDate = DateTime.Now.AddDays(30), VeterinarianId = _vet.Id, BatchNumber = "UPTODATE" };
        _context.Vaccinations.AddRange(overdueVac, upToDateVac);
        await _context.SaveChangesAsync();

        var result = await _repository.GetOverdueAsync();

        Assert.Single(result);
        Assert.Equal("Просрочена", result.First().VaccineName);
    }
}
