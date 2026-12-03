using FerreteriaValdivia.Data;
using FerreteriaValdivia.Models;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddControllersWithViews();

var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")
    ?? throw new InvalidOperationException("No se encontró la cadena de conexión 'DefaultConnection' en appsettings.json.");

builder.Services.AddDbContext<AplicationDbContext>(options =>
    options.UseMySQL(connectionString));

builder.Services.AddAuthentication(CookieAuthenticationDefaults.AuthenticationScheme)
    .AddCookie(options =>
    {
        options.LoginPath = "/Account/Login";
        options.AccessDeniedPath = "/Account/AccessDenied";
        options.ExpireTimeSpan = TimeSpan.FromHours(8);
        options.SlidingExpiration = true;
    });

var app = builder.Build();

using (var scope = app.Services.CreateScope())
{
    var context = scope.ServiceProvider.GetRequiredService<AplicationDbContext>();

    if (!context.Usuarios.Any())
    {
        var hasher = new PasswordHasher<Usuario>();
        var empleados = context.Empleados.ToList();

        foreach (var emp in empleados)
        {
            var baseUser = emp.Nombre.Trim().ToLower().Replace(" ", ".");
            var username = $"{baseUser}@ferreteria.com";
            var tempUser = new Usuario
            {
                NombreCompleto = emp.Nombre,
                Username = username,
                IdEmpleado = emp.IdEmpleado,
                Activo = true
            };
            var passwordHash = hasher.HashPassword(tempUser, "Clave123*");

            context.Database.ExecuteSqlRaw(
                "INSERT INTO `Usuarios` (`IdEmpleado`, `NombreCompleto`, `Username`, `Activo`, `PasswordHash`) VALUES ({0}, {1}, {2}, {3}, {4})",
                emp.IdEmpleado,
                emp.Nombre,
                username,
                true,
                passwordHash
            );
        }
    }
}

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseRouting();

app.UseAuthentication();
app.UseAuthorization();

app.MapStaticAssets();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Account}/{action=Login}/{id?}")
    .WithStaticAssets();

app.Run();