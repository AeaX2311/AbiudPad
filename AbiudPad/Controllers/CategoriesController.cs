using AbiudPad.Dtos;
using AbiudPad.Services;
using Microsoft.AspNetCore.Mvc;

namespace AbiudPad.Controllers;

[ApiController]
[Route("api/categories")]
public class CategoriesController(CategoryService categories) : ControllerBase
{
    [HttpGet]
    public Task<List<CategoryResponse>> List(CancellationToken ct) => categories.ListAsync(ct);
}
