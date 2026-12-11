using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using AbiudPad.Auth;
using AbiudPad.Data;
using AbiudPad.Dtos;
using AbiudPad.Entities;
using AbiudPad.Errors;
using AbiudPad.Options;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;

namespace AbiudPad.Services;

/// <summary>Password hashing (PBKDF2 via PasswordHasher) and access tokens.</summary>
public class AuthService(AbiudPadContext db, IOptions<JwtOptions> jwtOptions, ILogger<AuthService> logger)
{
    private static readonly TimeSpan TokenLifetime = TimeSpan.FromHours(1);
    private static readonly PasswordHasher<User> Hasher = new();

    // Checked when the e-mail is unknown, so both login failures cost one PBKDF2 run (no timing difference).
    private static readonly string DummyHash = HashPassword("not-a-real-password");

    // The default PasswordHasher ignores its user argument.
    public static string HashPassword(string password) => Hasher.HashPassword(null!, password);

    /// <summary>Returns a token, or throws 401 with the same message for an unknown e-mail and a wrong password.</summary>
    public async Task<string> LoginAsync(LoginRequest request, CancellationToken ct)
    {
        var user = await db.Users.SingleOrDefaultAsync(u => u.Email == request.Email, ct);
        var result = Hasher.VerifyHashedPassword(null!, user?.PasswordHash ?? DummyHash, request.Password);

        if (user is null || result == PasswordVerificationResult.Failed)
        {
            logger.LogWarning("Failed login for {Email}", request.Email);
            throw new ProblemException(StatusCodes.Status401Unauthorized, "Wrong e-mail or password.");
        }

        if (result == PasswordVerificationResult.SuccessRehashNeeded)
        {
            user.PasswordHash = HashPassword(request.Password);
            await db.SaveChangesAsync(ct);
        }

        return CreateToken(user);
    }

    public string CreateToken(User user)
    {
        var jwt = jwtOptions.Value;
        Claim[] claims =
        [
            new(ClaimTypes.NameIdentifier, user.Id.ToString()),
            new(ClaimTypes.Name, user.Name),
            new(ClaimTypes.Role, user.Role),
            new(AppClaims.MembershipTier, user.MembershipTier.ToString())
        ];

        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwt.Key));
        var token = new JwtSecurityToken(
            jwt.Issuer,
            jwt.Audience,
            claims,
            expires: DateTime.UtcNow.Add(TokenLifetime),
            signingCredentials: new SigningCredentials(key, SecurityAlgorithms.HmacSha256));

        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}
