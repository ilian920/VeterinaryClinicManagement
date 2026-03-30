using Microsoft.EntityFrameworkCore;
using VeterinaryClinic.Data;
using VeterinaryClinic.Data.Entities;
using VeterinaryClinic.Data.Repositories;
using VeterinaryClinic.Services.Helpers;
using VeterinaryClinic.Shared.Enums;

namespace VeterinaryClinic.Tests.Repositories;

public class UserRepositoryTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly UserRepository _repository;

    public UserRepositoryTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);
        _repository = new UserRepository(_context);
    }

    public void Dispose() => _context.Dispose();

    [Fact]
    public async Task AddAsync_AddsUserToContext()
    {
        var user = new User
        {
            Username = "testuser",
            Email = "test@test.bg",
            FirstName = "Test",
            LastName = "User",
            PasswordHash = PasswordHelper.HashPassword("password"),
            Role = UserRole.Owner,
            CreatedAt = DateTime.Now,
            IsActive = true
        };

        await _repository.AddAsync(user);
        await _repository.SaveChangesAsync();

        Assert.Equal(1, _context.Users.Count());
    }

    [Fact]
    public async Task GetByIdAsync_ReturnsUser()
    {
        var user = new User
        {
            Username = "ivan",
            Email = "ivan@test.bg",
            FirstName = "Ivan",
            LastName = "Ivanov",
            PasswordHash = PasswordHelper.HashPassword("password"),
            Role = UserRole.Owner,
            CreatedAt = DateTime.Now,
            IsActive = true
        };
        _context.Users.Add(user);
        await _context.SaveChangesAsync();

        var result = await _repository.GetByIdAsync(user.Id);

        Assert.NotNull(result);
        Assert.Equal("ivan", result.Username);
    }

    [Fact]
    public async Task GetAllAsync_ReturnsAllUsers()
    {
        var user1 = new User { Username = "user1", Email = "u1@test.bg", FirstName = "U1", LastName = "U1", PasswordHash = "hash", Role = UserRole.Owner, CreatedAt = DateTime.Now, IsActive = true };
        var user2 = new User { Username = "user2", Email = "u2@test.bg", FirstName = "U2", LastName = "U2", PasswordHash = "hash", Role = UserRole.Owner, CreatedAt = DateTime.Now, IsActive = true };
        _context.Users.AddRange(user1, user2);
        await _context.SaveChangesAsync();

        var result = await _repository.GetAllAsync();

        Assert.Equal(2, result.Count());
    }

    [Fact]
    public async Task UpdateAsync_UpdatesUser()
    {
        var user = new User
        {
            Username = "petar",
            Email = "petar@test.bg",
            FirstName = "Petar",
            LastName = "Petrov",
            PasswordHash = PasswordHelper.HashPassword("password"),
            Role = UserRole.Owner,
            CreatedAt = DateTime.Now,
            IsActive = true
        };
        _context.Users.Add(user);
        await _context.SaveChangesAsync();

        user.Email = "newemail@test.bg";
        await _repository.UpdateAsync(user);
        await _repository.SaveChangesAsync();

        var updated = await _context.Users.FindAsync(user.Id);
        Assert.Equal("newemail@test.bg", updated!.Email);
    }

    [Fact]
    public async Task DeleteAsync_RemovesUser()
    {
        var user = new User
        {
            Username = "remove",
            Email = "remove@test.bg",
            FirstName = "Remove",
            LastName = "Me",
            PasswordHash = PasswordHelper.HashPassword("password"),
            Role = UserRole.Owner,
            CreatedAt = DateTime.Now,
            IsActive = true
        };
        _context.Users.Add(user);
        await _context.SaveChangesAsync();

        await _repository.DeleteAsync(user);
        await _repository.SaveChangesAsync();

        Assert.Equal(0, _context.Users.Count());
    }
}

public class AnimalRepositoryTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly AnimalRepository _repository;
    private User _owner = null!;

    public AnimalRepositoryTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);
        _repository = new AnimalRepository(_context);
    }

    public void Dispose() => _context.Dispose();

    private async Task SeedOwnerAsync()
    {
        _owner = new User
        {
            Username = "owner",
            Email = "owner@test.bg",
            FirstName = "Owner",
            LastName = "Test",
            PasswordHash = PasswordHelper.HashPassword("password"),
            Role = UserRole.Owner,
            CreatedAt = DateTime.Now,
            IsActive = true
        };
        _context.Users.Add(_owner);
        await _context.SaveChangesAsync();
    }

    [Fact]
    public async Task AddAsync_AddsAnimal()
    {
        await SeedOwnerAsync();
        var animal = new Animal
        {
            Name = "Рекс",
            Species = "Куче",
            Breed = "Лабрадор",
            Gender = AnimalGender.Male,
            OwnerId = _owner.Id
        };

        await _repository.AddAsync(animal);
        await _repository.SaveChangesAsync();

        Assert.Equal(1, _context.Animals.Count());
    }

    [Fact]
    public async Task GetByOwnerIdAsync_ReturnsOwnerAnimals()
    {
        await SeedOwnerAsync();
        var animal1 = new Animal { Name = "Рекс", Species = "Куче", Breed = "Лабрадор", Gender = AnimalGender.Male, OwnerId = _owner.Id };
        var animal2 = new Animal { Name = "Луна", Species = "Котка", Breed = "Персийска", Gender = AnimalGender.Female, OwnerId = _owner.Id };
        _context.Animals.AddRange(animal1, animal2);
        await _context.SaveChangesAsync();

        var result = await _repository.GetByOwnerIdAsync(_owner.Id);

        Assert.Equal(2, result.Count());
    }

    [Fact]
    public async Task UpdateAsync_UpdatesAnimal()
    {
        await SeedOwnerAsync();
        var animal = new Animal { Name = "Шарко", Species = "Куче", Breed = "Немска овчарка", Gender = AnimalGender.Male, OwnerId = _owner.Id };
        _context.Animals.Add(animal);
        await _context.SaveChangesAsync();

        animal.Breed = "Австралийска овчарка";
        await _repository.UpdateAsync(animal);
        await _repository.SaveChangesAsync();

        var updated = await _context.Animals.FindAsync(animal.Id);
        Assert.Equal("Австралийска овчарка", updated!.Breed);
    }
}

public class VeterinarianRepositoryTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly VeterinarianRepository _repository;

    public VeterinarianRepositoryTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);
        _repository = new VeterinarianRepository(_context);
    }

    public void Dispose() => _context.Dispose();

    [Fact]
    public async Task AddAsync_AddsVeterinarian()
    {
        var vet = new Veterinarian
        {
            FirstName = "Иван",
            LastName = "Петров",
            Specialization = "Хирургия",
            Phone = "0888123456",
            Email = "ivan@vet.bg",
            IsActive = true
        };

        await _repository.AddAsync(vet);
        await _repository.SaveChangesAsync();

        Assert.Equal(1, _context.Veterinarians.Count());
    }

    [Fact]
    public async Task GetAllActiveAsync_ReturnsOnlyActive()
    {
        var vet1 = new Veterinarian { FirstName = "А", LastName = "А", Specialization = "S", Phone = "1", Email = "a@a.bg", IsActive = true };
        var vet2 = new Veterinarian { FirstName = "Б", LastName = "Б", Specialization = "S", Phone = "2", Email = "b@b.bg", IsActive = false };
        _context.Veterinarians.AddRange(vet1, vet2);
        await _context.SaveChangesAsync();

        var result = await _repository.GetAllActiveAsync();

        Assert.Single(result);
    }

    [Fact]
    public async Task UpdateAsync_UpdatesVeterinarian()
    {
        var vet = new Veterinarian { FirstName = "Петър", LastName = "Стефанов", Specialization = "Дерматология", Phone = "0888999999", Email = "petar@vet.bg", IsActive = true };
        _context.Veterinarians.Add(vet);
        await _context.SaveChangesAsync();

        vet.Specialization = "Ортопедия";
        await _repository.UpdateAsync(vet);
        await _repository.SaveChangesAsync();

        var updated = await _context.Veterinarians.FindAsync(vet.Id);
        Assert.Equal("Ортопедия", updated!.Specialization);
    }
}

public class VetServiceRepositoryTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly VetServiceRepository _repository;

    public VetServiceRepositoryTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);
        _repository = new VetServiceRepository(_context);
    }

    public void Dispose() => _context.Dispose();

    [Fact]
    public async Task AddAsync_AddsService()
    {
        var service = new VetService
        {
            Name = "Консултация",
            Description = "Общ преглед",
            Price = 50.00m,
            DurationMinutes = 30,
            IsActive = true
        };

        await _repository.AddAsync(service);
        await _repository.SaveChangesAsync();

        Assert.Equal(1, _context.VetServices.Count());
    }

    [Fact]
    public async Task GetAllActiveAsync_ReturnsOnlyActive()
    {
        var service1 = new VetService { Name = "Ваксинация", Description = "Ваксинация", Price = 40.00m, DurationMinutes = 20, IsActive = true };
        var service2 = new VetService { Name = "Хирургия", Description = "Операция", Price = 500.00m, DurationMinutes = 120, IsActive = false };
        _context.VetServices.AddRange(service1, service2);
        await _context.SaveChangesAsync();

        var result = await _repository.GetAllActiveAsync();

        Assert.Single(result);
    }

    [Fact]
    public async Task UpdateAsync_UpdatesService()
    {
        var service = new VetService { Name = "Почистка", Description = "Зъбарска почистка", Price = 80.00m, DurationMinutes = 45, IsActive = true };
        _context.VetServices.Add(service);
        await _context.SaveChangesAsync();

        service.Price = 100.00m;
        await _repository.UpdateAsync(service);
        await _repository.SaveChangesAsync();

        var updated = await _context.VetServices.FindAsync(service.Id);
        Assert.Equal(100.00m, updated!.Price);
    }
}

public class AppointmentRepositoryTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly AppointmentRepository _repository;
    private User _owner = null!;
    private Animal _animal = null!;
    private Veterinarian _vet = null!;

    public AppointmentRepositoryTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);
        _repository = new AppointmentRepository(_context);
    }

    public void Dispose() => _context.Dispose();

    private async Task SeedTestDataAsync()
    {
        _owner = new User { Username = "owner", Email = "owner@test.bg", FirstName = "O", LastName = "O", PasswordHash = "hash", Role = UserRole.Owner, CreatedAt = DateTime.Now, IsActive = true };
        _animal = new Animal { Name = "Животно", Species = "Куче", OwnerId = 0, Gender = AnimalGender.Male };
        _vet = new Veterinarian { FirstName = "В", LastName = "В", Specialization = "S", Phone = "1", Email = "v@v.bg", IsActive = true };

        _context.Users.Add(_owner);
        _context.SaveChanges();
        _animal.OwnerId = _owner.Id;
        
        _context.Animals.Add(_animal);
        _context.Veterinarians.Add(_vet);
        await _context.SaveChangesAsync();
    }

    [Fact]
    public async Task AddAsync_AddsAppointment()
    {
        await SeedTestDataAsync();
        var appointment = new Appointment
        {
            AppointmentDate = DateTime.Now.AddDays(1),
            Status = AppointmentStatus.Scheduled,
            OwnerId = _owner.Id,
            AnimalId = _animal.Id,
            VeterinarianId = _vet.Id,
            CreatedAt = DateTime.Now
        };

        await _repository.AddAsync(appointment);
        await _repository.SaveChangesAsync();

        Assert.Equal(1, _context.Appointments.Count());
    }

    [Fact]
    public async Task GetByIdAsync_ReturnsAppointment()
    {
        await SeedTestDataAsync();
        var appointment = new Appointment
        {
            AppointmentDate = DateTime.Now.AddDays(1),
            Status = AppointmentStatus.Scheduled,
            OwnerId = _owner.Id,
            AnimalId = _animal.Id,
            VeterinarianId = _vet.Id,
            CreatedAt = DateTime.Now
        };
        _context.Appointments.Add(appointment);
        await _context.SaveChangesAsync();

        var result = await _repository.GetByIdAsync(appointment.Id);

        Assert.NotNull(result);
        Assert.Equal(AppointmentStatus.Scheduled, result.Status);
    }

    [Fact]
    public async Task UpdateAsync_UpdatesAppointment()
    {
        await SeedTestDataAsync();
        var appointment = new Appointment
        {
            AppointmentDate = DateTime.Now.AddDays(1),
            Status = AppointmentStatus.Scheduled,
            OwnerId = _owner.Id,
            AnimalId = _animal.Id,
            VeterinarianId = _vet.Id,
            CreatedAt = DateTime.Now
        };
        _context.Appointments.Add(appointment);
        await _context.SaveChangesAsync();

        appointment.Status = AppointmentStatus.Completed;
        await _repository.UpdateAsync(appointment);
        await _repository.SaveChangesAsync();

        var updated = await _context.Appointments.FindAsync(appointment.Id);
        Assert.Equal(AppointmentStatus.Completed, updated!.Status);
    }
}
