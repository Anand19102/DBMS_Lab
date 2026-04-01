1. Join Queries (Explicit Joins)
In previous experiments, we linked tables together in the WHERE clause (e.g., WHERE a.id = b.id). That is called an "Implicit Join." Experiment 6 introduces the modern, explicit JOIN keyword, which is much cleaner and more powerful.

INNER JOIN: Returns only the rows where there is a match in both tables. (e.g., Only students who have actually borrowed a book).

LEFT JOIN: Returns all rows from the left table, and the matched rows from the right table. If there is no match, it returns NULL for the right side. (e.g., All students, regardless of whether they borrowed a book or not).

2. Nested Queries (Subqueries)
A nested query is simply a query placed inside another query. The "inner" query runs first, and its result is used by the "outer" query.

Why use it? If you want to find students who haven't borrowed books, you can first write an inner query to get the IDs of everyone who did borrow a book. Then, the outer query selects members whose IDs are NOT IN that first list.

3. Set Operators (UNION, INTERSECT, EXCEPT)
While JOIN combines columns side-by-side, Set Operators combine rows top-to-bottom. They stack the results of two different SELECT statements on top of each other.

UNION: Combines the results of two queries and removes duplicates. (Requires both queries to have the same number of columns and matching data types).

INTERSECT: Returns only the rows that exist in both query results.

MINUS / EXCEPT: Returns rows from the first query that do not appear in the second query.

Note for Lab: Older versions of MySQL do not support INTERSECT or EXCEPT directly, so we use Subqueries or LEFT JOIN as workarounds. MySQL heavily relies on UNION.



et the total fine collected for the current month and current quarter 
Concept: Aggregate functions combined with date-filtering functions (MONTH(), QUARTER(), CURDATE()).

Code: Let's write two separate queries to keep it clean. (Assuming our Fine_Amount column tracks collected fines upon return).

SQL

-- Query 1: Total fine for the current month
SELECT SUM(Fine_Amount) AS Total_Fine_This_Month
FROM Book_Issue
WHERE MONTH(Return_Date) = MONTH(CURDATE()) 
  AND YEAR(Return_Date) = YEAR(CURDATE());

-- Query 2: Total fine for the current quarter
SELECT SUM(Fine_Amount) AS Total_Fine_This_Quarter
FROM Book_Issue
WHERE QUARTER(Return_Date) = QUARTER(CURDATE()) 
  AND YEAR(Return_Date) = YEAR(CURDATE());

g. 
Get the list of students who have overdue (not returned the books even on due date) 
Concept: INNER JOIN to connect the student names with their issue records, combined with date math. A book is overdue if it is not returned (Return_Date IS NULL) AND today's date is greater than the issue date plus 14 days.

Code:

SQL

SELECT m.Name, b.Title, bi.Issue_Date
FROM Member m
INNER JOIN Book_Issue bi ON m.Member_Id = bi.Member_Id
INNER JOIN Book b ON bi.Book_Id = b.Book_Id
WHERE bi.Return_Date IS NULL 
  AND CURDATE() > DATE_ADD(bi.Issue_Date, INTERVAL 14 DAY);


h. 
Calculate the fine (as of today) to be collected from each overdue book. 
Concept: We will calculate the number of overdue days by subtracting the Due Date (Issue_Date + 14) from Today (CURDATE()), and multiply that difference by our ₹2 fine rate.

Code:

SQL

SELECT 
    m.Name AS Student_Name, 
    b.Title AS Book_Title,
    DATEDIFF(CURDATE(), DATE_ADD(bi.Issue_Date, INTERVAL 14 DAY)) AS Days_Overdue,
    DATEDIFF(CURDATE(), DATE_ADD(bi.Issue_Date, INTERVAL 14 DAY)) * 2 AS Fine_Amount_Rupees
FROM Member m
INNER JOIN Book_Issue bi ON m.Member_Id = bi.Member_Id
INNER JOIN Book b ON bi.Book_Id = b.Book_Id
WHERE bi.Return_Date IS NULL 
  AND CURDATE() > DATE_ADD(bi.Issue_Date, INTERVAL 14 DAY);


i. 
Members who joined after Jan 1 2021 but has not taken any books 
Concept: This is the perfect scenario for a Nested Query (Subquery). It also acts as the MySQL workaround for the EXCEPT/MINUS set operator.
Code: The inner query finds everyone who has borrowed a book. The outer query pulls members who joined after the date AND whose IDs are NOT IN that inner list.

SQL

SELECT Name, Join_Date
FROM Member
WHERE Join_Date > '2021-01-01'
  AND Member_Id NOT IN (
      SELECT DISTINCT Member_Id 
      FROM Book_Issue
  );



Goal: Create a single, combined directory list of everyone involved with the library—both Students and Authors.
Concept: We will select the names from the Member table and stack them on top of the names from the Author table using UNION.

Code:

SQL
SELECT Name AS Library_People, 'Student' AS Role 
FROM Member
UNION
SELECT Auth_Name AS Library_People, 'Author' AS Role 
FROM Author;



/*
SUM(column_name): An aggregate function that adds up all the numeric values in a specific column and returns the total.

CURDATE(): A crucial function for any real-time system. It looks at the server's clock and returns today's exact date in YYYY-MM-DD format.

MONTH(date), YEAR(date), QUARTER(date): These are extraction functions. If you feed them a full date, they slice out just the number you want.

Example: If a book was returned on 2026-03-15, MONTH() returns 3, and QUARTER() returns 1 (since March is in the first quarter of the year).

DATE_ADD(start_date, INTERVAL amount unit): This is how you do "time travel" in SQL. You give it a starting date, and tell it to jump forward by a certain interval (like 14 DAY or 2 MONTH).

DATEDIFF(date1, date2): This calculates the exact number of days between two dates. It subtracts the second date from the first date (date1 - date2). */