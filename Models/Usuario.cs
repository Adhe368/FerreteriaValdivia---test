using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace FerreteriaValdivia.Models
{
    [Table("Usuarios")]
    public class Usuario
    {
        [Key]
        public int IdUsuario { get; set; }

        [Column("IdEmpleado")]
        public int? IdEmpleado { get; set; }

        [NotMapped]
        public Empleado? Empleado { get; set; }

        [Required]
        [StringLength(100)]
        [Column("NombreCompleto")]
        public string NombreCompleto { get; set; } = string.Empty;

        [Required]
        [StringLength(100)]
        [Column("Username")]
        public string Username { get; set; } = string.Empty;

        [Column("Activo")]
        public bool Activo { get; set; }

        [Required]
        [StringLength(255)]
        [Column("PasswordHash")]
        public string PasswordHash { get; set; } = string.Empty;

        public Usuario() { }

        public Usuario(string nombreCompleto, string username, string passwordHash, int? idEmpleado = null, bool activo = true)
        {
            NombreCompleto = nombreCompleto;
            Username = username;
            PasswordHash = passwordHash;
            IdEmpleado = idEmpleado;
            Activo = activo;
        }
    }
}