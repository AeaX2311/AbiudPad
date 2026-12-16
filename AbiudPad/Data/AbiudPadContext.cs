using System.Text.RegularExpressions;
using AbiudPad.Entities;
using Microsoft.EntityFrameworkCore;

namespace AbiudPad.Data;

/// <summary>
/// Mapped to the hand-written schema in database/create-schema.sql (no EF migrations):
/// keep both in sync when either changes.
/// </summary>
public class AbiudPadContext(DbContextOptions<AbiudPadContext> options) : DbContext(options)
{
    public DbSet<User> Users => Set<User>();
    public DbSet<Book> Books => Set<Book>();
    public DbSet<Chapter> Chapters => Set<Chapter>();
    public DbSet<Category> Categories => Set<Category>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<User>(e =>
        {
            e.ToTable("users");
            e.Property(u => u.Name).HasMaxLength(100).IsUnicode(false);
            e.Property(u => u.Email).HasMaxLength(200).IsUnicode(false);
            e.Property(u => u.PasswordHash).HasMaxLength(255).IsUnicode(false);
            e.Property(u => u.Role).HasMaxLength(10).IsUnicode(false);
            e.Property(u => u.MembershipTier).HasColumnName("membership_tier_id");
        });

        modelBuilder.Entity<Category>(e =>
        {
            e.ToTable("categories");
            e.Property(c => c.Name).HasMaxLength(100).IsUnicode(false);
        });

        modelBuilder.Entity<Book>(e =>
        {
            e.ToTable("books");
            e.Property(b => b.Title).HasMaxLength(100).IsUnicode(false);
            e.Property(b => b.CoverFileName).HasMaxLength(200).IsUnicode(false);
            e.Property(b => b.Description).HasMaxLength(500).IsUnicode(false);
            e.Property(b => b.Rating).HasPrecision(2, 1);
            e.Property(b => b.EstimatedReadingHours).HasPrecision(6, 1);
            e.Property(b => b.UpdatedAt).HasColumnType("datetime");
            e.HasOne(b => b.Author).WithMany(u => u.Books).HasForeignKey(b => b.AuthorId);
            e.HasMany(b => b.Categories).WithMany(c => c.Books).UsingEntity(
                "book_categories",
                r => r.HasOne(typeof(Category)).WithMany().HasForeignKey("category_id"),
                l => l.HasOne(typeof(Book)).WithMany().HasForeignKey("book_id"));
        });

        modelBuilder.Entity<Chapter>(e =>
        {
            e.ToTable("chapters");
            e.HasKey(c => new { c.Id, c.BookId });
            e.Property(c => c.Title).HasMaxLength(50).IsUnicode(false);
            e.Property(c => c.Content).HasColumnType("varchar(max)");
            e.HasOne(c => c.Book).WithMany(b => b.Chapters).HasForeignKey(c => c.BookId);
        });

        // Every other column is the snake_case form of its property (EstimatedReadingHours -> estimated_reading_hours).
        foreach (var entity in modelBuilder.Model.GetEntityTypes().Where(t => !t.HasSharedClrType))
            foreach (var property in entity.GetProperties().Where(p => p.GetColumnName() == p.Name))
                property.SetColumnName(Regex.Replace(property.Name, "(?<=[a-z0-9])([A-Z])", "_$1").ToLowerInvariant());
    }
}
