using AbiudPad.Data;
using AbiudPad.Dtos;
using Microsoft.EntityFrameworkCore;

namespace AbiudPad.Services;

public class CategoryService(AbiudPadContext db)
{
    /// <summary>Categories a writer can pick; internal ones (community book) are left out.</summary>
    public Task<List<CategoryResponse>> ListAsync(CancellationToken ct) =>
        db.Categories.AsNoTracking()
            .Where(c => !c.IsInternal)
            .OrderBy(c => c.Id)
            .Select(c => new CategoryResponse(c.Id, c.Name))
            .ToListAsync(ct);
}
