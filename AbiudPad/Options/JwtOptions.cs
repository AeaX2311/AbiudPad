using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Options;

/// <summary>Bound from the "JWT" section. The key comes from User Secrets or the JWT__key environment variable.</summary>
public class JwtOptions
{
    public const string Section = "JWT";

    // 32 characters are at least 32 UTF-8 bytes, the 256-bit minimum for HS256.
    [Required(ErrorMessage = KeyHelp), MinLength(32, ErrorMessage = KeyHelp)]
    public string Key { get; set; } = "";

    [Required]
    public string Issuer { get; set; } = "";

    [Required]
    public string Audience { get; set; } = "";

    private const string KeyHelp =
        "JWT:key is missing or shorter than 32 characters. Set it with `dotnet user-secrets set \"JWT:key\" \"<random value>\"` or the JWT__key environment variable.";
}
