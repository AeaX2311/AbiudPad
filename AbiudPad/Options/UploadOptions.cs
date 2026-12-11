using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Options;

/// <summary>Bound from the "Uploads" section.</summary>
public class UploadOptions
{
    public const string Section = "Uploads";

    /// <summary>Folder for uploaded covers, served at /uploads/covers. Relative paths start at the content root.</summary>
    [Required]
    public string CoversPath { get; set; } = "";
}
