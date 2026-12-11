using System.Text;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using AbiudPad.Models;

var builder = WebApplication.CreateBuilder(args);

// Secrets come from User Secrets (Development) or environment variables (JWT__key, ConnectionStrings__DBconnection).
var jwtKey = builder.Configuration["JWT:key"];
if (string.IsNullOrEmpty(jwtKey) || Encoding.UTF8.GetByteCount(jwtKey) < 32)
    throw new InvalidOperationException(
        "JWT:key is missing or shorter than 32 bytes (HS256 needs at least 256 bits). " +
        "Set it with `dotnet user-secrets set \"JWT:key\" \"<random value>\"` or the JWT__key environment variable.");

var connectionString = builder.Configuration.GetConnectionString("DBconnection");
if (string.IsNullOrEmpty(connectionString))
    throw new InvalidOperationException(
        "ConnectionStrings:DBconnection is missing. " +
        "Set it with `dotnet user-secrets set \"ConnectionStrings:DBconnection\" \"<value>\"` or the ConnectionStrings__DBconnection environment variable.");

// Add services to the container.
builder.Services.AddControllersWithViews();
builder.Services.AddDbContext<AbiudPadContext>(o => o.UseSqlServer(connectionString));
builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.RequireHttpsMetadata = !builder.Environment.IsDevelopment();
        options.SaveToken = true;
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = builder.Configuration["JWT:issuer"],
            ValidAudience = builder.Configuration["JWT:audience"],
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey))
        };
    });

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    // shortcut: AddProblemDetails() is .NET 7+, so the ProblemDetails body is written here until the Stage 3 upgrade.
    app.UseExceptionHandler(e => e.Run(context =>
        Results.Problem(statusCode: StatusCodes.Status500InternalServerError).ExecuteAsync(context)));
    app.UseHsts();
}

app.UseStaticFiles();
app.UseRouting();
app.UseAuthentication();
app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller}/{action=Index}/{id?}"
);

app.MapFallbackToFile("index.html");

app.Run();
