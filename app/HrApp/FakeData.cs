// Fake data only. Never put real employee data in this project.
// Later versions read this data from PostgreSQL.

public record Employee(int Id, string Name, string Department, int HolidayDaysPerYear);

public record HolidayRequest(int Id, int EmployeeId, DateOnly From, DateOnly To, string Status);

public static class FakeData
{
    public static readonly List<Employee> Employees = new()
    {
        new(1, "Ana Popescu", "QA", 21),
        new(2, "Mihai Ionescu", "Development", 21),
        new(3, "Elena Dumitru", "HR", 23),
        new(4, "Radu Stan", "DevOps", 21),
    };

    public static readonly List<HolidayRequest> HolidayRequests = new()
    {
        new(1, 1, new DateOnly(2027, 1, 4), new DateOnly(2027, 1, 8), "Approved"),
        new(2, 2, new DateOnly(2027, 2, 15), new DateOnly(2027, 2, 19), "Pending"),
        new(3, 4, new DateOnly(2027, 3, 1), new DateOnly(2027, 3, 2), "Rejected"),
    };
}
