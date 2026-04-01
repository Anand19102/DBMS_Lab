--1. Inserting into Parent Tables (Do this first)
-- Insert Publishers
INSERT INTO Publisher (Pub_Id, Pub_Name) 
VALUES 
(1, 'McGraw Hill'),
(2, 'Pearson Education'),
(3, 'DC Books');

-- Insert Authors
INSERT INTO Author (Auth_Id, Auth_Name) 
VALUES 
(101, 'Abraham Silberschatz'),
(102, 'Henry F. Korth'),
(103, 'S. Sudarshan'),
(104, 'Vaikom Muhammad Basheer');

-- Insert Members (Students)
INSERT INTO Member (Member_Id, Name, Join_Date, Preferred_Language) 
VALUES 
(1001, 'Rahul', '2023-08-01', 'English'),
(1002, 'Kavya', '2024-01-15', 'Malayalam'),
(1003, 'Arun', '2024-02-10', 'Malayalam');


--2. Inserting into Child/Bridge Tables (Do this next)
-- Insert Books (Requires Pub_Id to exist)
INSERT INTO Book (Book_Id, Title, Pub_Id) 
VALUES 
(501, 'Database System Concepts', 1),
(502, 'Operating System Concepts', 1),
(503, 'Balyakalasakhi', 3);

-- Insert Book_Author Mapping (Requires Book_Id and Auth_Id to exist)
-- Notice how Book 501 has THREE authors (Silberschatz, Korth, Sudarshan). 
-- This sets you up perfectly for Experiment 4's "jointly wrote" query!
INSERT INTO Book_Author (Book_Id, Auth_Id) 
VALUES 
(501, 101), 
(501, 102),
(501, 103),
(502, 101),
(503, 104);

-- Insert Book_Issue Transactions (Requires Book_Id and Member_Id to exist)
INSERT INTO Book_Issue (Issue_Id, Book_Id, Member_Id, Issue_Date, Return_Date, Status) 
VALUES 
(1, 501, 1001, '2026-03-01', '2026-03-15', 'Returned'),
(2, 503, 1002, '2026-03-10', NULL, 'Issued'), -- NULL return date means it is not returned yet
(3, 502, 1001, '2026-03-20', NULL, 'Issued');


--Task h: Bulk Import of Data from CSV

Method 1: The SQL Command (LOAD DATA INFILE)
/*This is the standard, programmatic way to blast a CSV into a MySQL table. 
You need a CSV file (e.g., books_data.csv) saved on your machine with columns that exactly 
match the order of your Book table (Book_Id, Title, Pub_Id).*/

LOAD DATA INFILE '/path/to/your/books_data.csv' 
INTO TABLE Book 
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS; -- This ignores the header row in your CSV
--(Book_Id, Title, Pub_Id);




Method 2: Using the UI (MySQL Workbench)
/*If you are using MySQL Workbench in the lab, they might want you to use the built-in wizard. It is essentially a graphical wrapper for the command above.

In the SCHEMAS panel on the left, expand your Library database.

Right-click on the Book table.

Select Table Data Import Wizard.

Browse to your books_data.csv file and click Next.

Choose "Append data to existing table" (so you don't overwrite the 3 books we already added).

The wizard will ask you to map the columns in your CSV to the columns in the table. Ensure they match up.

Click Next to execute the import.*/
