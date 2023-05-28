using Microsoft.EntityFrameworkCore;

namespace Wattpad.Models;

public partial class WattpadContext : DbContext {
    public WattpadContext() { }
    public WattpadContext(DbContextOptions<WattpadContext> options) : base(options) { }

    private readonly IConfiguration configuration = new ConfigurationBuilder().AddJsonFile("appsettings.json", optional: false, reloadOnChange: false).Build();
    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        => optionsBuilder.UseSqlServer(configuration.GetSection("ConnectionStrings")["DBconnection"]);

    public virtual DbSet<WCategoria> WCategorias { get; set; } = null!;
    public virtual DbSet<WLibro> WLibros { get; set; } = null!;
    public virtual DbSet<WUsuario> WUsuarios { get; set; } = null!;
    public virtual DbSet<WCapitulo> WCapitulos { get; set; } = null!;

    protected override void OnModelCreating(ModelBuilder modelBuilder) {
        modelBuilder.Entity<WCategoria>(entity => {
            entity.HasKey(e => e.IdCategoria).HasName("PK_WCategoria");

            entity.ToTable("w_categorias");

            entity.Property(e => e.IdCategoria).HasColumnName("id_categoria").ValueGeneratedOnAdd();
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("nombre");
        });

        modelBuilder.Entity<WCapitulo>(entity => {
            entity.HasKey(e => new { e.IdLibro, e.IdCapitulo }).HasName("PK_capitulos");

            entity.ToTable("w_capitulos");

            entity.Property(e => e.IdLibro).HasColumnName( "id_libro");
            entity.Property(e => e.IdCapitulo).HasColumnName("id_capitulo");
            entity.Property(e => e.Titulo)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("titulo");
            entity.Property(e => e.Contenido)
                .HasColumnType("text")
                .HasColumnName("contenido");
        });

        modelBuilder.Entity<WLibro>(entity => {
            entity.HasKey(e => e.IdLibro).HasName("PK_WLibro");

            entity.ToTable("w_libros");

            entity.Property(e => e.IdLibro).HasColumnName("id_libro").ValueGeneratedOnAdd();
            entity.Property(e => e.Descripcion)
                .HasMaxLength(500)
                .IsUnicode(false)
                .HasColumnName("descripcion");
            entity.Property(e => e.Estrellas)
                .HasColumnType("decimal(2, 1)")
                .HasColumnName("estrellas");
            entity.Property(e => e.HorasLecturaEstimadas)
                .HasDefaultValueSql("((1))")
                .HasColumnType("decimal(6, 1)")
                .HasColumnName("horas_lectura_estimadas");
            entity.Property(e => e.FechaModifica)
                .HasColumnType("datetime")
                .HasColumnName("fecha_modifica");
            entity.Property(e => e.IdUsuarioAutor).HasColumnName("id_usuario_autor");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("nombre");
            entity.Property(e => e.PortadaNombreImagen)
                .HasMaxLength(200)
                .IsUnicode(false)
                .HasColumnName("portada_nombre_imagen");
            entity.Property(e => e.Vistas).HasColumnName("vistas");
            entity.Property(e => e.EsHistoriaPagada)
                .HasColumnName("es_historia_pagada")
                .HasDefaultValueSql("((0))");

            entity.HasOne(d => d.UsuarioAutor).WithMany(p => p.WLibros)
                .HasForeignKey(d => d.IdUsuarioAutor)
                .HasConstraintName("FK_IdUsuarioAutor");

            entity.HasMany(d => d.Categorias).WithMany(p => p.Libros)
                .UsingEntity<Dictionary<string, object>>(
                    "WLibroCategoriaR",
                    r => r.HasOne<WCategoria>().WithMany()
                        .HasForeignKey("IdCategoria")
                        .HasConstraintName("FK_Categoria"),
                    l => l.HasOne<WLibro>().WithMany()
                        .HasForeignKey("IdLibro")
                        .HasConstraintName("FK_Libro"),
                    j => {
                        j.HasKey("IdLibro", "IdCategoria").HasName("PK_LibroCategoria");
                        j.ToTable("w_libro_categoria_r");
                        j.IndexerProperty<int>("IdLibro").HasColumnName("id_libro");
                        j.IndexerProperty<int>("IdCategoria").HasColumnName("id_categoria");
                    });
            
            entity.HasMany(d => d.Capitulos).WithOne(p => p.Libro)
                .HasForeignKey(d => d.IdLibro)
                .HasConstraintName("FK_LibroCapitulos");
        });

        modelBuilder.Entity<WUsuario>(entity => {
            entity.HasKey(e => e.IdUsuario).HasName("PK_WUsuario");

            entity.ToTable("w_usuarios");

            entity.Property(e => e.IdUsuario).HasColumnName("id_usuario").ValueGeneratedOnAdd();
            entity.Property(e => e.Contrasenia)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("contrasenia");
            entity.Property(e => e.CorreoElectronico)
                .HasMaxLength(200)
                .IsUnicode(false)
                .HasColumnName("correo_electronico");
            entity.Property(e => e.FechaNacimiento)
                .HasColumnType("date")
                .HasColumnName("fecha_nacimiento");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("nombre");
            entity.Property(e => e.TipoUsuario)
                .HasMaxLength(1)
                .IsUnicode(false)
                .HasColumnName("tipo_usuario")
                .HasDefaultValue("L");
            entity.Property(e => e.IdTipoMembresia).HasColumnName("id_tipo_membresia");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
