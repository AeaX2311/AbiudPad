using Microsoft.AspNetCore.Diagnostics;

namespace AbiudPad.Errors;

/// <summary>
/// A business error raised by a service. <see cref="ProblemExceptionHandler"/> turns it into a ProblemDetails
/// response with this status code; the title is written for API clients, so it must not contain internals.
/// </summary>
public class ProblemException(int statusCode, string title) : Exception(title)
{
    public int StatusCode { get; } = statusCode;

    public static ProblemException NotFound(string what) => new(StatusCodes.Status404NotFound, $"{what} not found.");
    public static ProblemException Forbidden() => new(StatusCodes.Status403Forbidden, "You cannot modify this resource.");
}

public class ProblemExceptionHandler(IProblemDetailsService problemDetails) : IExceptionHandler
{
    public async ValueTask<bool> TryHandleAsync(HttpContext httpContext, Exception exception, CancellationToken cancellationToken)
    {
        // Anything else falls through to the default handler: a bare 500 without the exception message.
        if (exception is not ProblemException problem)
            return false;

        httpContext.Response.StatusCode = problem.StatusCode;
        return await problemDetails.TryWriteAsync(new ProblemDetailsContext
        {
            HttpContext = httpContext,
            ProblemDetails = { Status = problem.StatusCode, Title = problem.Message }
        });
    }
}
