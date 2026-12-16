using System.Text;
using AbiudPad.Data;
using AbiudPad.Errors;
using AbiudPad.Options;
using AbiudPad.Services;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.FileProviders;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;

var builder = WebApplication.CreateBuilder(args);

// Secrets come from User Secrets (Development) or environment variables (JWT__key, ConnectionStrings__DBconnection).
builder.Services.AddOptions<JwtOptions>()
    .BindConfiguration(JwtOptions.Section)
    .ValidateDataAnnotations()
    .ValidateOnStart();
builder.Services.AddOptions<UploadOptions>()
    .BindConfiguration(UploadOptions.Section)
    .PostConfigure<IHostEnvironment>((o, env) =>
    {
        if (!string.IsNullOrWhiteSpace(o.CoversPath))
            o.CoversPath = Path.GetFullPath(o.CoversPath, env.ContentRootPath);
    })
    .ValidateDataAnnotations()
    .ValidateOnStart();

var connectionString = builder.Configuration.GetConnectionString("DBconnection");
if (string.IsNullOrEmpty(connectionString))
    throw new InvalidOperationException(
        "ConnectionStrings:DBconnection is missing. " +
        "Set it with `dotnet user-secrets set \"ConnectionStrings:DBconnection\" \"<value>\"` or the ConnectionStrings__DBconnection environment variable.");

builder.Services.AddControllers();
builder.Services.AddProblemDetails();
builder.Services.AddExceptionHandler<ProblemExceptionHandler>();
builder.Services.AddDbContext<AbiudPadContext>(o => o.UseSqlServer(connectionString));
builder.Services.AddScoped<AuthService>();
builder.Services.AddScoped<UserService>();
builder.Services.AddScoped<BookService>();
builder.Services.AddScoped<CategoryService>();

builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme).AddJwtBearer();
builder.Services.AddOptions<JwtBearerOptions>(JwtBearerDefaults.AuthenticationScheme)
    .Configure<IOptions<JwtOptions>>((options, jwtOptions) =>
    {
        var jwt = jwtOptions.Value;
        options.RequireHttpsMetadata = !builder.Environment.IsDevelopment();
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = jwt.Issuer,
            ValidAudience = jwt.Audience,
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwt.Key))
        };
    });

var app = builder.Build();

// ProblemException -> ProblemDetails with its status; anything else -> bare 500 without the exception message.
app.UseExceptionHandler();
if (!app.Environment.IsDevelopment())
    app.UseHsts();

app.UseStaticFiles();

var coversPath = app.Services.GetRequiredService<IOptions<UploadOptions>>().Value.CoversPath;
Directory.CreateDirectory(coversPath);
app.UseStaticFiles(new StaticFileOptions
{
    FileProvider = new PhysicalFileProvider(coversPath),
    RequestPath = "/uploads/covers",
    OnPrepareResponse = ctx => ctx.Context.Response.Headers.XContentTypeOptions = "nosniff"
});

app.UseRouting();
app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();
app.MapFallbackToFile("index.html");

app.Run();
