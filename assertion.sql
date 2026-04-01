--The standard textbook SQL syntax for an assertion is CREATE ASSERTION name CHECK (condition);

Create an assertion to ensure that fine amount is always non-negative. 
First, we need to quickly add a Fine_Amount column to our Book_Issue table since we haven't tracked fines yet:
ALTER TABLE Book_Issue ADD Fine_Amount DECIMAL(10,2) DEFAULT 0.00;

The Textbook Answer (Standard SQL):

SQL
CREATE ASSERTION Check_Positive_Fine 
CHECK ( NOT EXISTS (SELECT * FROM Book_Issue WHERE Fine_Amount < 0) );

5. 
Create an assertion to ensure that a book cannot be issued to more than one student at the same time. 
The Textbook Answer (Standard SQL):

SQL

CREATE ASSERTION Prevent_Double_Issue 
CHECK ( NOT EXISTS (
    SELECT Book_Id FROM Book_Issue 
    WHERE Return_Date IS NULL 
    GROUP BY Book_Id 
    HAVING COUNT(Member_Id) > 1
));