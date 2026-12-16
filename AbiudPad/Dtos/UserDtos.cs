using System.ComponentModel.DataAnnotations;
using AbiudPad.Auth;
using AbiudPad.Entities;

namespace AbiudPad.Dtos;

public record LoginRequest(
    [Required, MaxLength(200)] string Email,
    [Required, MaxLength(100)] string Password);

public record TokenResponse(string Token);

/// <summary>Sign-up. The membership always starts at Basic.</summary>
public record RegisterRequest(
    [Required, MaxLength(100)] string Name,
    [Required, EmailAddress, MaxLength(200)] string Email,
    [Required] DateOnly? BirthDate,
    // Upper bound only limits hashing cost.
    [Required, MinLength(6), MaxLength(100)] string Password,
    [Required, AllowedValues(Roles.Reader, Roles.Writer)] string Role);

/// <summary>Self update. Role and membership cannot be changed here.</summary>
public record UpdateUserRequest(
    [Required, MaxLength(100)] string Name,
    [Required, EmailAddress, MaxLength(200)] string Email,
    [Required] DateOnly? BirthDate);

public record MembershipRequest(
    [Required, Range(MembershipTiers.Basic, MembershipTiers.PremiumPlus)] int? MembershipTier);

/// <summary>User data returned by the API. Never carries the password hash.</summary>
public record UserResponse(int Id, string Name, string Email, DateOnly BirthDate, string Role, int MembershipTier)
{
    public static UserResponse From(User u) => new(u.Id, u.Name, u.Email, u.BirthDate, u.Role, u.MembershipTier);
}
