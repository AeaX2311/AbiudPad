using AbiudPad.Dtos;
using AbiudPad.Services;
using Microsoft.AspNetCore.Mvc;

namespace AbiudPad.Controllers;

[ApiController]
[Route("api/auth")]
public class AuthController(AuthService auth) : ControllerBase
{
    /// <summary>Exchanges e-mail and password for an access token (1 hour).</summary>
    [HttpPost("login")]
    public async Task<TokenResponse> Login(LoginRequest request, CancellationToken ct) =>
        new(await auth.LoginAsync(request, ct));
}
