using AbiudPad.Auth;
using AbiudPad.Dtos;
using AbiudPad.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AbiudPad.Controllers;

[ApiController]
[Route("api/books/{bookId:int}/chapters")]
[Authorize]
public class ChaptersController(BookService books) : ControllerBase
{
    [HttpGet]
    public Task<List<ChapterSummary>> List(int bookId, CancellationToken ct) => books.ListChaptersAsync(bookId, ct);

    [HttpGet("{chapterId:int}")]
    public Task<ChapterResponse> Get(int bookId, int chapterId, CancellationToken ct) =>
        books.GetChapterAsync(bookId, chapterId, ct);

    [HttpPost]
    [Authorize(Roles = Roles.Writer)]
    public async Task<ActionResult<ChapterResponse>> Create(int bookId, ChapterRequest request, CancellationToken ct)
    {
        var chapter = await books.AddChapterAsync(User.ToCurrentUser(), bookId, request, ct);
        return CreatedAtAction(nameof(Get), new { bookId, chapterId = chapter.Id }, chapter);
    }

    [HttpPut("{chapterId:int}")]
    [Authorize(Roles = Roles.Writer)]
    public async Task<IActionResult> Update(int bookId, int chapterId, ChapterRequest request, CancellationToken ct)
    {
        await books.UpdateChapterAsync(User.ToCurrentUser(), bookId, chapterId, request, ct);
        return NoContent();
    }

    [HttpDelete("{chapterId:int}")]
    [Authorize(Roles = Roles.Writer)]
    public async Task<IActionResult> Delete(int bookId, int chapterId, CancellationToken ct)
    {
        await books.DeleteChapterAsync(User.ToCurrentUser(), bookId, chapterId, ct);
        return NoContent();
    }
}
