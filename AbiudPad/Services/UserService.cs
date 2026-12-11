using AbiudPad.Auth;
using AbiudPad.Data;
using AbiudPad.Dtos;
using AbiudPad.Entities;
using AbiudPad.Errors;
using Microsoft.EntityFrameworkCore;

namespace AbiudPad.Services;

/// <summary>Sign-up and the logged-in user's own account. Nobody can read or change another user.</summary>
public class UserService(AbiudPadContext db, AuthService auth)
{
    public async Task<UserResponse> RegisterAsync(RegisterRequest request, CancellationToken ct)
    {
        await EnsureEmailIsFreeAsync(request.Email, exceptUserId: null, ct);

        var user = new User
        {
            Name = request.Name,
            Email = request.Email,
            BirthDate = request.BirthDate!.Value,
            PasswordHash = AuthService.HashPassword(request.Password),
            Role = request.Role,
            MembershipTier = MembershipTiers.Basic
        };
        db.Users.Add(user);
        await db.SaveChangesAsync(ct);

        return UserResponse.From(user);
    }

    public async Task<UserResponse> GetAsync(int userId, CancellationToken ct)
    {
        var user = await db.Users.AsNoTracking().SingleOrDefaultAsync(u => u.Id == userId, ct)
            ?? throw ProblemException.NotFound("User");
        return UserResponse.From(user);
    }

    /// <summary>Returns a new token, because the name is one of its claims.</summary>
    public async Task<TokenResponse> UpdateAsync(int userId, UpdateUserRequest request, CancellationToken ct)
    {
        var user = await FindAsync(userId, ct);
        await EnsureEmailIsFreeAsync(request.Email, userId, ct);

        user.Name = request.Name;
        user.Email = request.Email;
        user.BirthDate = request.BirthDate!.Value;
        await db.SaveChangesAsync(ct);

        return new TokenResponse(auth.CreateToken(user));
    }

    /// <summary>Simulated plan change (no payment). Returns a new token with the new membership claim.</summary>
    public async Task<TokenResponse> SetMembershipAsync(int userId, MembershipRequest request, CancellationToken ct)
    {
        var user = await FindAsync(userId, ct);
        user.MembershipTier = request.MembershipTier!.Value;
        await db.SaveChangesAsync(ct);

        return new TokenResponse(auth.CreateToken(user));
    }

    private async Task<User> FindAsync(int userId, CancellationToken ct) =>
        await db.Users.SingleOrDefaultAsync(u => u.Id == userId, ct) ?? throw ProblemException.NotFound("User");

    private async Task EnsureEmailIsFreeAsync(string email, int? exceptUserId, CancellationToken ct)
    {
        if (await db.Users.AnyAsync(u => u.Email == email && u.Id != exceptUserId, ct))
            throw new ProblemException(StatusCodes.Status409Conflict, "A user with that e-mail already exists.");
    }
}
