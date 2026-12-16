using AbiudPad.Auth;
using AbiudPad.Dtos;
using AbiudPad.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AbiudPad.Controllers;

[ApiController]
[Route("api/books")]
[Authorize]
public class BooksController(BookService books) : ControllerBase
{
    [HttpGet]
    public Task<List<BookResponse>> List(CancellationToken ct) => books.ListAsync(ct);

    [HttpGet("{id:int}")]
    public Task<BookResponse> Get(int id, CancellationToken ct) => books.GetAsync(id, ct);

    [HttpPost]
    [Authorize(Roles = Roles.Writer)]
    public async Task<ActionResult<BookResponse>> Create(BookRequest request, CancellationToken ct)
    {
        var book = await books.CreateAsync(User.ToCurrentUser(), request, ct);
        return CreatedAtAction(nameof(Get), new { id = book.Id }, book);
    }

    [HttpPut("{id:int}")]
    [Authorize(Roles = Roles.Writer)]
    public async Task<IActionResult> Update(int id, BookRequest request, CancellationToken ct)
    {
        await books.UpdateAsync(User.ToCurrentUser(), id, request, ct);
        return NoContent();
    }

    [HttpDelete("{id:int}")]
    [Authorize(Roles = Roles.Writer)]
    public async Task<IActionResult> Delete(int id, CancellationToken ct)
    {
        await books.DeleteAsync(User.ToCurrentUser(), id, ct);
        return NoContent();
    }

    /// <summary>Multipart field "file": jpg, jpeg, png or webp up to 2 MB.</summary>
    [HttpPost("{id:int}/cover")]
    [Authorize(Roles = Roles.Writer)]
    [RequestSizeLimit(BookService.MaxCoverBytes + 64 * 1024)] // + multipart overhead
    public Task<CoverResponse> UploadCover(int id, IFormFile file, CancellationToken ct) =>
        books.UploadCoverAsync(User.ToCurrentUser(), id, file, ct);
}
