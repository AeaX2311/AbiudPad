namespace AbiudPad.Entities;

public class User
{
    public int Id { get; set; }
    public required string Name { get; set; }
    public required string Email { get; set; }
    public DateOnly BirthDate { get; set; }
    public required string PasswordHash { get; set; }

    /// <summary><see cref="Auth.Roles.Writer"/> or <see cref="Auth.Roles.Reader"/>.</summary>
    public required string Role { get; set; }

    /// <summary>Id in membership_tiers (see <see cref="Auth.MembershipTiers"/>).</summary>
    public int MembershipTier { get; set; }

    public List<Book> Books { get; set; } = [];
}
