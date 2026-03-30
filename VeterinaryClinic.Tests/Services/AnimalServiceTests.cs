using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging.Abstractions;
using VeterinaryClinic.Data;
using VeterinaryClinic.Data.Entities;
using VeterinaryClinic.Data.Repositories;
using VeterinaryClinic.Services;
using VeterinaryClinic.Services.DTOs;
using VeterinaryClinic.Services.Helpers;
using VeterinaryClinic.Services.Implementations;
using VeterinaryClinic.Shared.Enums;

namespace VeterinaryClinic.Tests.Services;

public class AnimalServiceTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly IMapper _mapper;
    private readonly AnimalService _service;

    public AnimalServiceTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);

        var config = new MapperConfiguration(cfg => cfg.AddProfile<MappingProfile>(), NullLoggerFactory.Instance);
        _mapper = config.CreateMapper();

        var animalRepo = new AnimalRepository(_context);
        var userRepo = new UserRepository(_context);
        _service = new AnimalService(animalRepo, userRepo, _mapper);
    }

    public void Dispose() => _context.Dispose();

    private async Task SeedOwnerAsync()
    {
        var owner = new User
        {
            Username = "testowner",
            Email = "owner@test.bg",
            FirstName = "Test",
            LastName = "Owner",
            PasswordHash = PasswordHelper.HashPassword("test123"),
            Role = UserRole.Owner,
            CreatedAt = DateTime.Now,
            IsActive = true
        };
        _context.Users.Add(owner);
        await _context.SaveChangesAsync();
    }

    [Fact]
    public async Task CreateAnimalAsync_AddsNewAnimal()
    {
        await SeedOwnerAsync();
        var owner = await _context.Users.FirstAsync();

        var dto = new AnimalDto
        {
            Name = "Мачак",
            Species = "Котка",
            Breed = "Персийска",
            Gender = AnimalGender.Male,
            OwnerId = owner.Id
        };

        var id = await _service.CreateAnimalAsync(dto);

        Assert.True(id > 0);
        Assert.Equal(1, _context.Animals.Count());
    }

    [Fact]
    public async Task GetAnimalsByOwnerIdAsync_ReturnsOwnerAnimals()
    {
        await SeedOwnerAsync();
        var owner = await _context.Users.FirstAsync();

        var animal1 = new Animal { Name = "Рекс", Species = "Куче", Breed = "Лабрадор", Gender = AnimalGender.Male, OwnerId = owner.Id };
        var animal2 = new Animal { Name = "Луна", Species = "Котка", Breed = "Персийска", Gender = AnimalGender.Female, OwnerId = owner.Id };
        _context.Animals.AddRange(animal1, animal2);
        await _context.SaveChangesAsync();

        var result = await _service.GetAnimalsByOwnerIdAsync(owner.Id);

        Assert.Equal(2, result.Count());
    }

    [Fact]
    public async Task UpdateAnimalAsync_UpdatesAnimalData()
    {
        await SeedOwnerAsync();
        var owner = await _context.Users.FirstAsync();

        var animal = new Animal
        {
            Name = "Шарко",
            Species = "Куче",
            Breed = "Немска овчарка",
            Gender = AnimalGender.Male,
            OwnerId = owner.Id
        };
        _context.Animals.Add(animal);
        await _context.SaveChangesAsync();

        var dto = new AnimalDto
        {
            Id = animal.Id,
            Name = "Шарко",
            Species = "Куче",
            Breed = "Австралийска овчарка",
            Gender = AnimalGender.Male,
            OwnerId = owner.Id
        };

        var result = await _service.UpdateAnimalAsync(dto);

        Assert.True(result);
        var updated = await _context.Animals.FindAsync(animal.Id);
        Assert.Equal("Австралийска овчарка", updated!.Breed);
    }

    [Fact]
    public async Task DeleteAnimalAsync_RemovesAnimal()
    {
        await SeedOwnerAsync();
        var owner = await _context.Users.FirstAsync();

        var animal = new Animal { Name = "Белка", Species = "Котка", Breed = "Биколор", Gender = AnimalGender.Female, OwnerId = owner.Id };
        _context.Animals.Add(animal);
        await _context.SaveChangesAsync();

        var result = await _service.DeleteAnimalAsync(animal.Id);

        Assert.True(result);
        Assert.Equal(0, _context.Animals.Count());
    }
}

public class VetServiceServiceTests : IDisposable
{
    private readonly VetClinicDbContext _context;
    private readonly IMapper _mapper;
    private readonly VetServiceService _service;

    public VetServiceServiceTests()
    {
        var options = new DbContextOptionsBuilder<VetClinicDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        _context = new VetClinicDbContext(options);

        var config = new MapperConfiguration(cfg => cfg.AddProfile<MappingProfile>(), NullLoggerFactory.Instance);
        _mapper = config.CreateMapper();

        var repo = new VetServiceRepository(_context);
        _service = new VetServiceService(repo, _mapper);
    }

    public void Dispose() => _context.Dispose();

    [Fact]
    public async Task CreateServiceAsync_AddsNewService()
    {
        var dto = new VetServiceDto
        {
            Name = "Консултация",
            Description = "Общ преглед",
            Price = 50.00m,
            DurationMinutes = 30,
            IsActive = true
        };

        var id = await _service.CreateServiceAsync(dto);

        Assert.True(id > 0);
        Assert.Equal(1, _context.VetServices.Count());
    }

    [Fact]
    public async Task GetAllActiveServicesAsync_ReturnsOnlyActiveServices()
    {
        var service1 = new VetService { Name = "Ваксинация", Description = "Ваксинация", Price = 40.00m, DurationMinutes = 20, IsActive = true };
        var service2 = new VetService { Name = "Хирургия", Description = "Операция", Price = 500.00m, DurationMinutes = 120, IsActive = false };
        _context.VetServices.AddRange(service1, service2);
        await _context.SaveChangesAsync();

        var result = await _service.GetActiveServicesAsync();

        Assert.Single(result);
    }

    [Fact]
    public async Task UpdateServiceAsync_UpdatesServiceData()
    {
        var service = new VetService { Name = "Зъбарска почистка", Description = "Почистване на зъби", Price = 80.00m, DurationMinutes = 45, IsActive = true };
        _context.VetServices.Add(service);
        await _context.SaveChangesAsync();

        var dto = new VetServiceDto
        {
            Id = service.Id,
            Name = "Зъбарска почистка",
            Description = "Професионална почистване на зъби",
            Price = 100.00m,
            DurationMinutes = 45,
            IsActive = true
        };

        var result = await _service.UpdateServiceAsync(dto);

        Assert.True(result);
        var updated = await _context.VetServices.FindAsync(service.Id);
        Assert.Equal(100.00m, updated!.Price);
    }

    [Fact]
    public async Task DeleteServiceAsync_SetsIsActiveFalse()
    {
        var service = new VetService { Name = "UltraSound", Description = "УЗ преглед", Price = 150.00m, DurationMinutes = 30, IsActive = true };
        _context.VetServices.Add(service);
        await _context.SaveChangesAsync();

        var result = await _service.DeleteServiceAsync(service.Id);

        Assert.True(result);
        var updated = await _context.VetServices.FindAsync(service.Id);
        Assert.False(updated!.IsActive);
    }
}
