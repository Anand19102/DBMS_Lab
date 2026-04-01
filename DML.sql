Part 1: UPDATE Commands (3 Queries)
Theory: The UPDATE statement is used to modify existing records in a table.
Crucial Rule: Always use a WHERE clause! If you write UPDATE Member SET Preferred_Language = 'English'; without a WHERE condition, it will change the language for every single student in the database.

Query 1: Single Condition Update
Let's update Arun's preferred language from Malayalam to English.

SQL

UPDATE Member 
SET Preferred_Language = 'English' 
WHERE Member_Id = 1003;


Simulated Output:
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

Query 2: Updating Multiple Columns at Once

Let's simulate Rahul (Member 1001) returning "Operating System Concepts" (Issue_Id 3) today. We need to update both the return date and the status.
SQL

UPDATE Book_Issue 
SET Return_Date = '2026-03-31', Status = 'Returned' 
WHERE Issue_Id = 3;


Simulated Output:
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

Query 3: Updating Text/String Data
Let's correct a publisher's name to be more formal.

SQL

UPDATE Publisher 
SET Pub_Name = 'McGraw Hill Education' 
WHERE Pub_Id = 1;


Simulated Output:
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0



Part 2: DELETE Commands (3 Queries)
Theory: The DELETE statement removes rows from a table. Just like UPDATE, forgetting the WHERE clause will wipe the entire table.

Pro-Tip for the Lab: Because of our Foreign Key constraints, you cannot delete a Publisher if they have Books in the system. To safely demonstrate DELETE for your examiner without destroying the data we need for Experiment 5, the best practice is to quickly insert "dummy" data, and then delete it.

First, let's run these three quick inserts:

SQL

INSERT INTO Publisher (Pub_Id, Pub_Name) VALUES (99, 'Dummy Publisher');
INSERT INTO Author (Auth_Id, Auth_Name) VALUES (999, 'Test Author');
INSERT INTO Member (Member_Id, Name, Join_Date) VALUES (999, 'Test Student', '2026-03-31');
Now, let's execute the 3 required DELETE queries on them:

Query 1: Delete using a numeric condition

SQL
DELETE FROM Publisher 
WHERE Pub_Id = 99;

Query 2: Delete using a text condition

SQL
DELETE FROM Author 
WHERE Auth_Name = 'Test Author';

Query 3: Delete using a date condition

SQL
DELETE FROM Member 
WHERE Join_Date = '2026-03-31' AND Name = 'Test Student';


Part 3: Viewing/SELECT Queries (3 Queries)
Theory: The SELECT statement retrieves data. You can filter it using WHERE, and use operators like =, >, <, LIKE (for pattern matching), and AND/OR.

Query 1: Exact Match Condition
Let's find every book transaction associated with Rahul (Member 1001).

SQL

SELECT * FROM Book_Issue 
WHERE Member_Id = 1001;



The LIKE operator is used in a WHERE clause to search for a specific pattern within a text (string) column. It is incredibly useful when you only know part of a name or title.

To build these search patterns, you pair LIKE with two main wildcards:

The % Wildcard (Any Number of Characters)
The percent sign represents zero, one, or multiple characters. Think of it as saying, "I don't care what letters go here, or how many there are."

Starts with a letter: Find authors whose names start with 'V'.

SQL

SELECT * FROM Author WHERE Auth_Name LIKE 'V%';
-- Matches: 'Vaikom Muhammad Basheer', 'Victor Hugo', 'V'
Ends with a letter: Find authors whose names end with 'n'.

SQL

SELECT * FROM Author WHERE Auth_Name LIKE '%n';
-- Matches: 'S. Sudarshan', 'Stephen King', 'Dan Brown'
Contains a word/phrase: Find authors whose names have 'art' anywhere inside them.

SQL

SELECT * FROM Author WHERE Auth_Name LIKE '%art%';
-- Matches: 'Abraham Silberschatz', 'Arthur Conan Doyle'
The _ Wildcard (Exactly One Character)
The underscore _ is much stricter. It represents exactly one single character. Think of it like a single blank square in a crossword puzzle.

Specific Position: Find authors whose names start with any single character, followed by a period, a space, and then 'Sudarshan'.

SQL

SELECT * FROM Author WHERE Auth_Name LIKE '_. Sudarshan';
-- Matches: 'S. Sudarshan', 'A. Sudarshan'
-- Will NOT match: 'Sam Sudarshan' (because 'Sam' is 3 characters, not 1)
Combining Both Wildcards: Find a publisher whose name starts with 'P', has exactly one unknown letter next, and then can end with absolutely anything else.

SQL

SELECT * FROM Publisher WHERE Pub_Name LIKE 'P_%';
-- Matches: 'Pearson Education', 'Penguin'