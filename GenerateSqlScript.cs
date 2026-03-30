using Microsoft.EntityFrameworkCore;
using VeterinaryClinic.Data;

// This script generates SQL for the database
var builder = WebApplication.CreateBuilder();

// Configure SQLite for data source
var sqliteConnection = "Data Source=vetclinic_dev.db;";

builder.Services.AddDbContext<VetClinicDbContext>(options =>
    options.UseSqlite(sqliteConnection)
);

var app = builder.Build();

using (var scope = app.Services.CreateScope())
{
    var context = scope.ServiceProvider.GetRequiredService<VetClinicDbContext>();
    
    // Generate SQL script
    var sql = context.Database.GenerateCreateScript();
    
    // Save to file
    var filePath = "database_schema.sql";
    File.WriteAllText(filePath, sql);
    
    Console.WriteLine($"SQL script generated: {filePath}");
}
