using System.ComponentModel.DataAnnotations.Schema;

namespace AbiudPad.Models;

public partial class WLibro {
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int? IdLibro { get; set; }

    public string Nombre { get; set; } = null!;

    public string? PortadaNombreImagen { get; set; }

    public string Descripcion { get; set; } = null!;

    public DateTime? FechaModifica { get; set; } = null!;

    public int Vistas { get; set; }

    public decimal Estrellas { get; set; }

    public decimal HorasLecturaEstimadas { get; set; }

    public int IdUsuarioAutor { get; set; }

    public bool EsHistoriaPagada { get; set; }

    public virtual WUsuario UsuarioAutor { get; set; } = null!;

    public virtual List<WCategoria> Categorias { get; set; } = new List<WCategoria>();

    public virtual List<WCapitulo> Capitulos { get; set; } = new List<WCapitulo>();
}