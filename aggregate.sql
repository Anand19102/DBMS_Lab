/*Gemini said
This is where SQL gets really powerful. Experiment 5 is all about taking raw rows of data and summarizing them to answer actual business (or library) questions. According to your syllabus, this experiment covers Aggregate functions, Order By, Group By & Having clauses.

Fire up your MySQL terminal on your Pop!_OS setup, because we are going to use the exact data we inserted and updated in Experiments 3 and 4 to run these queries.

The Theory: How Grouping and Aggregation Work
Before we write the code, you need to understand the "Big Four" concepts of this experiment:

Aggregate Functions (COUNT, SUM, AVG, MAX, MIN): These take multiple rows of data and crush them down into a single value. For example, counting how many books exist, or summing up total fines.

GROUP BY: Imagine dealing a deck of cards into separate piles based on their suit (Hearts, Spades, etc.). GROUP BY does exactly this with your data rows. It groups identical data into summary rows so you can run an aggregate function on each pile (e.g., counting the number of cards in each suit pile).

HAVING: This is exactly like a WHERE clause, but it is applied after the data has been grouped. WHERE filters individual rows; HAVING filters the grouped piles.

ORDER BY: Simply sorts your final result set alphabetically or numerically, either Ascending (ASC) or Descending (DESC).
(Note: Because your questions require fetching names from one table and counts from another, we will use basic implicit joins—e.g., WHERE Table1.id = Table2.id—to bridge the gap between tables).
*/

Executing Questions (a) through (e)
a. 
Get the number of books written by a given author 
Concept: Using the COUNT() aggregate function with a basic WHERE filter.

Code: Let's find out how many books author 101 (Abraham Silberschatz) has written.

SQL
SELECT COUNT(Book_Id) AS Number_Of_Books 
FROM Book_Author 
WHERE Auth_Id = 101;


b. 
Get the list of publishers and the number of books published by each publisher 
Concept: This is the classic use case for GROUP BY. We group the books by publisher, and then COUNT() the books in each group.

Code:

SQL
SELECT p.Pub_Name, COUNT(b.Book_Id) AS Total_Books
FROM Publisher p, Book b
WHERE p.Pub_Id = b.Pub_Id
GROUP BY p.Pub_Name;

c. 
Get the names of authors who jointly wrote more than one book. 
Concept: Here we use GROUP BY to pile the books by author, use COUNT() to see how many books are in each pile, and then use the HAVING clause to filter out any author whose pile isn't greater than 1.

Code:

SQL
SELECT a.Auth_Name, COUNT(ba.Book_Id) AS Books_Written
FROM Author a, Book_Author ba
WHERE a.Auth_Id = ba.Auth_Id
GROUP BY a.Auth_Name
HAVING COUNT(ba.Book_Id) > 1;

d. 
Get the list of books that are issued but not returned 
Concept: This relies heavily on checking for NULL values. Remember from Exp 4, we updated Rahul's second book to 'Returned', leaving only Kavya's book unreturned.

Code:

SQL
SELECT b.Title, bi.Issue_Date, m.Name AS Borrowed_By
FROM Book b, Book_Issue bi, Member m
WHERE b.Book_Id = bi.Book_Id 
  AND bi.Member_Id = m.Member_Id
  AND bi.Status = 'Issued' 
  AND bi.Return_Date IS NULL;


e. 
Get the list of students who reads only 'Malayalam' books 
Concept: When we designed the schema in Experiment 2, we specifically added a Preferred_Language column to the Member table to make queries like this elegant. Remember, in Experiment 4 we updated Arun's preference to 'English', so only Kavya should show up now.

Code:

SQL
SELECT Name, Preferred_Language 
FROM Member 
WHERE Preferred_Language = 'Malayalam';

Bonus: Covering the Missing Concepts
Your syllabus title for this experiment explicitly mentions "Order By" and "various aggregate functions". Questions a through e didn't fully test sorting or other math aggregates (like MAX/MIN), and your examiner might ask you to demonstrate them during the viva.

Here are two quick extra queries to ensure you have 100% of the experiment concepts covered.

Bonus 1: The ORDER BY Clause
Let's list all our members alphabetically by their name.

SQL
SELECT Member_Id, Name, Join_Date 
FROM Member 
ORDER BY Name ASC; 
-- Use DESC instead of ASC to sort Z to A