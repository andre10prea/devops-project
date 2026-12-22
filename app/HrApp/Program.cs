using System.Net;
using System.Text;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

// Health check: monitoring, Docker and Kubernetes use it to see if the app is alive.
app.MapGet("/health", () => "OK");

// JSON endpoints: other programs (and tests) read the data here.
app.MapGet("/api/employees", () => FakeData.Employees);
app.MapGet("/api/holiday-requests", () => FakeData.HolidayRequests);

// Home page: a simple HTML page for people.
app.MapGet("/", () =>
{
    var html = new StringBuilder();
    html.Append("<!doctype html><html><head><meta charset=\"utf-8\"><title>HR app</title></head><body>");
    html.Append("<h1>HR app v0.1</h1>");

    html.Append("<h2>Employees</h2><table border=\"1\"><tr><th>Name</th><th>Department</th><th>Holiday days per year</th></tr>");
    foreach (var e in FakeData.Employees)
    {
        html.Append($"<tr><td>{Enc(e.Name)}</td><td>{Enc(e.Department)}</td><td>{e.HolidayDaysPerYear}</td></tr>");
    }
    html.Append("</table>");

    html.Append("<h2>Holiday requests</h2><table border=\"1\"><tr><th>Employee</th><th>From</th><th>To</th><th>Status</th></tr>");
    foreach (var r in FakeData.HolidayRequests)
    {
        var name = FakeData.Employees.FirstOrDefault(e => e.Id == r.EmployeeId)?.Name ?? "Unknown";
        html.Append($"<tr><td>{Enc(name)}</td><td>{r.From:yyyy-MM-dd}</td><td>{r.To:yyyy-MM-dd}</td><td>{Enc(r.Status)}</td></tr>");
    }
    html.Append("</table></body></html>");

    return Results.Content(html.ToString(), "text/html");
});

app.Run();

static string Enc(string text) => WebUtility.HtmlEncode(text);
