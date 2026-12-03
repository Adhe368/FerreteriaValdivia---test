using System.ComponentModel.DataAnnotations;

namespace FerreteriaValdivia.Models;

public class LoginViewModel
{
    [Required(ErrorMessage = "Ingresa tu usuario o correo.")]
    [Display(Name = "Usuario o correo")]
    public string Username { get; set; } = string.Empty;

    [Required(ErrorMessage = "Ingresa tu contraseña.")]
    [DataType(DataType.Password)]
    [Display(Name = "Contraseña")]
    public string Password { get; set; } = string.Empty;

    public string? ReturnUrl { get; set; }
}