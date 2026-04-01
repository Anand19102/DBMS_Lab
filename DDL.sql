-- Create a database by name Library 
CREATE DATABASE Library;

-- Drop the database
DROP DATABASE Library;

-- Re-create it and select it for use
CREATE DATABASE Library;
USE Library;



--DDL Statements: Creating Tables and Constraints (The Script)

-- DROP TABLES IF THEY EXIST (Child tables first) 
DROP TABLE IF EXISTS Book_Issue;
DROP TABLE IF EXISTS Book_Author;
DROP TABLE IF EXISTS Book;
DROP TABLE IF EXISTS Author;
DROP TABLE IF EXISTS Publisher;
DROP TABLE IF EXISTS Member;

-- 1. Create Member Table
CREATE TABLE Member (
    Member_Id INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Join_Date DATE,
    Preferred_Language VARCHAR(50) -- Useful for a later query 
);

-- 2. Create Publisher Table
CREATE TABLE Publisher (
    Pub_Id INT PRIMARY KEY,
    Pub_Name VARCHAR(100) NOT NULL
);

-- 3. Create Author Table
CREATE TABLE Author (
    Auth_Id INT PRIMARY KEY,
    Auth_Name VARCHAR(100) NOT NULL
);

-- 4. Create Book Table (Child of Publisher)
CREATE TABLE Book (
    Book_Id INT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    Pub_Id INT,
    FOREIGN KEY (Pub_Id) REFERENCES Publisher(Pub_Id)
);

-- 5. Create Book_Author Mapping Table (Child of Book and Author)
CREATE TABLE Book_Author (
    Book_Id INT,
    Auth_Id INT,
    PRIMARY KEY (Book_Id, Auth_Id),
    FOREIGN KEY (Book_Id) REFERENCES Book(Book_Id),
    FOREIGN KEY (Auth_Id) REFERENCES Author(Auth_Id)
);

-- 6. Create Book_Issue Table (Child of Book and Member)
CREATE TABLE Book_Issue (
    Issue_Id INT PRIMARY KEY,
    Book_Id INT,
    Member_Id INT,
    Issue_Date DATE,
    Return_Date DATE,
    Status VARCHAR(20) DEFAULT 'Issued',
    FOREIGN KEY (Book_Id) REFERENCES Book(Book_Id),
    FOREIGN KEY (Member_Id) REFERENCES Member(Member_Id)
);



--ALTER TABLE Command (With and Without Data)

-- Adding a new column to an existing table 
ALTER TABLE Member ADD Phone_Number VARCHAR(15);

-- Modifying an existing column's data type
ALTER TABLE Member MODIFY Phone_Number VARCHAR(20);

-- Dropping a column
ALTER TABLE Member DROP COLUMN Phone_Number;




--e. Build Indices on Member_Id and Book_Id on table Book_Issue

-- Creating an index on Member_Id 
CREATE INDEX idx_member ON Book_Issue(Member_Id);

-- Creating an index on Book_Id 
CREATE INDEX idx_book ON Book_Issue(Book_Id);



Book_Author Table (The Bridge Table)
What it does: Maps Books to Authors. It literally just holds two columns: Book_Id and Auth_Id.

Why we need it: This is crucial. In database design, this resolves a Many-to-Many relationship. One book can have multiple authors, and one author can write multiple books. You cannot put an Auth_Id directly in the Book table, because what if the book has 3 authors? You'd need 3 columns. This mapping table solves that elegantly.

Status: Strictly a Child. It depends entirely on both the Book table and the Author table. If you delete a book, its mapping here must also be deleted.