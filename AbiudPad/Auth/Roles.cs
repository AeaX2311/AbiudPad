using System.Security.Claims;

namespace AbiudPad.Auth;

public static class Roles
{
    public const string Writer = "Writer";
    public const string Reader = "Reader";
}

public static class MembershipTiers
{
    public const int Basic = 1;
    public const int Premium = 2;
    public const int PremiumPlus = 3;
}

public static class AppClaims
{
    /// <summary>Membership tier id, in its own claim type so the Role claim only carries the role.</summary>
    public const string MembershipTier = "membership_tier";
}

/// <summary>The caller as services see it: enough to check role and ownership.</summary>
public record CurrentUser(int Id, string Role)
{
    public bool IsWriter => Role == Roles.Writer;
}

public static class ClaimsPrincipalExtensions
{
    // Only called on [Authorize] endpoints, where the token (signed by AuthService) always carries both claims.
    public static int GetUserId(this ClaimsPrincipal principal) =>
        int.Parse(principal.FindFirstValue(ClaimTypes.NameIdentifier)!);

    public static CurrentUser ToCurrentUser(this ClaimsPrincipal principal) =>
        new(principal.GetUserId(), principal.FindFirstValue(ClaimTypes.Role) ?? "");
}
