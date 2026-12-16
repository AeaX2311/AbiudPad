using AbiudPad.Auth;
using AbiudPad.Dtos;
using AbiudPad.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AbiudPad.Controllers;

[ApiController]
[Route("api/users")]
public class UsersController(UserService users) : ControllerBase
{
    [HttpPost]
    public async Task<ActionResult<UserResponse>> Register(RegisterRequest request, CancellationToken ct) =>
        CreatedAtAction(nameof(GetMe), await users.RegisterAsync(request, ct));

    [Authorize]
    [HttpGet("me")]
    public Task<UserResponse> GetMe(CancellationToken ct) => users.GetAsync(User.GetUserId(), ct);

    [Authorize]
    [HttpPut("me")]
    public Task<TokenResponse> UpdateMe(UpdateUserRequest request, CancellationToken ct) =>
        users.UpdateAsync(User.GetUserId(), request, ct);

    [Authorize]
    [HttpPut("me/membership")]
    public Task<TokenResponse> SetMembership(MembershipRequest request, CancellationToken ct) =>
        users.SetMembershipAsync(User.GetUserId(), request, ct);
}
