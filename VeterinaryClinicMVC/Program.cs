using Microsoft.EntityFrameworkCore;
using VeterinaryClinic.Data;
using VeterinaryClinic.Services;
using VeterinaryClinicMVC.Data;
using Microsoft.Extensions.Logging;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddControllersWithViews();

// Add DbContext – SQLite (dev) or MySQL (prod) based on Provider config key
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")!;
var provider = builder.Configuration["DatabaseProvider"] ?? "MySQL";

builder.Services.AddDbContext<VetClinicDbContext>(options =>
{
    if (provider.Equals("SQLite", StringComparison.OrdinalIgnoreCase))
        options.UseSqlite(connectionString);
    else
        options.UseMySql(connectionString, ServerVersion.AutoDetect(connectionString));
});

// Register Data and Services layers
builder.Services.AddDataServices();
builder.Services.AddServicesLayer();

// Add Session
builder.Services.AddDistributedMemoryCache();
builder.Services.AddSession(options =>
{
    options.IdleTimeout = TimeSpan.FromMinutes(30);
    options.Cookie.HttpOnly = true;
    options.Cookie.IsEssential = true;
});

// Add HTTP Context Accessor
builder.Services.AddHttpContextAccessor();

var app = builder.Build();

// Initialize and seed the database
using (var scope = app.Services.CreateScope())
{
    var services = scope.ServiceProvider;
    var logger = services.GetRequiredService<ILogger<Program>>();
    try
    {
        var context = services.GetRequiredService<VetClinicDbContext>();
        logger.LogInformation("Ensuring database schema is created...");
        context.Database.EnsureCreated();
        logger.LogInformation("Database schema ready.");
        await DbSeeder.SeedAsync(context);
        logger.LogInformation("Database seeding completed.");
    }
    catch (Exception ex)
    {
        logger.LogError(ex, "An error occurred while initializing the database.");
    }
}

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseStaticFiles();
app.UseRouting();

app.UseSession();
app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
