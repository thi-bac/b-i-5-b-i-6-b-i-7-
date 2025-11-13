SELECT Name, Salary
FROM Employee
WHERE Salary > 5000;
SELECT COUNT(*) AS SoLuongNhanVien, AVG(Salary) AS LuongTrungBinh
FROM Employee;
SELECT DepartmentID, COUNT(*) AS SoLuongNhanVien, AVG(Salary) AS LuongTrungBinh
FROM Employee
GROUP BY DepartmentID;
SELECT d.DepartmentName, COUNT(e.EmployeeID) AS SoLuongNhanVien, AVG(e.Salary) AS LuongTrungBinh
FROM Employee e
JOIN Department d ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
HAVING AVG(e.Salary) > 5000;