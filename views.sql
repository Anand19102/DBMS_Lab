CREATE VIEW View_Name AS
SELECT column1, column2
FROM Table_Name
WHERE condition;


1. 
Create a view that shows student name, book title, and issue date for all issued books. 
Concept: We need to join three tables (Member, Book, Book_Issue) and save the output as a virtual table.

The Code:

SQL

CREATE VIEW Student_Issue_Details AS
SELECT m.Name AS Student_Name, b.Title AS Book_Title, bi.Issue_Date
FROM Member m, Book b, Book_Issue bi
WHERE m.Member_Id = bi.Member_Id 
  AND b.Book_Id = bi.Book_Id;
  
How to use it: Now, instead of writing that big query, you just type: SELECT * FROM Student_Issue_Details;


2. 
Create a view to list departments with more than 5 employees. 
The Curveball: Notice something weird? We don't have Department or Employee tables in our Library database! This is a classic textbook question thrown into the syllabus. To run this in the lab, you will quickly need to create dummy tables.

The Setup & Code:

SQL

-- 1. Quick dummy setup
CREATE TABLE Department (Dept_Id INT PRIMARY KEY, Dept_Name VARCHAR(50));
CREATE TABLE Employee (Emp_Id INT PRIMARY KEY, Dept_Id INT);

-- 2. The Actual View Query
CREATE VIEW Large_Departments AS
SELECT d.Dept_Name, COUNT(e.Emp_Id) AS Total_Employees
FROM Department d, Employee e
WHERE d.Dept_Id = e.Dept_Id
GROUP BY d.Dept_Name
HAVING COUNT(e.Emp_Id) > 5;


3. 
Create a database view 'Available_Books', which will list out books that are currently available in the library. 
Concept: An available book is one that exists in the Book inventory, but is NOT currently sitting in the Book_Issue table with an unreturned status. We use a nested subquery for this.

The Code:

SQL

CREATE VIEW Available_Books AS
SELECT Book_Id, Title 
FROM Book 
WHERE Book_Id NOT IN (
    SELECT Book_Id 
    FROM Book_Issue 
    WHERE Return_Date IS NULL
);