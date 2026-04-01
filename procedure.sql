DECLARE
    -- Optional: This is where you create your variables.
BEGIN
    -- Mandatory: This is where your actual code and logic go.
EXCEPTION
    -- Optional: This is where you handle errors (like a try/except block).
END;
/

2. Variables & Data Types
In PL/SQL, you must declare variables before you use them, and the assignment operator is := (not just =).

Common Data Types: NUMBER, VARCHAR2(size) (Oracle's version of string), DATE, and BOOLEAN.

SQL

DECLARE
    v_student_name VARCHAR2(50);
    v_fine_amount  NUMBER := 0;      -- Setting a default value
    v_is_overdue   BOOLEAN := TRUE;
BEGIN
    v_student_name := 'Rahul';       -- Assigning a value
    v_fine_amount  := v_fine_amount + 10;
    
    DBMS_OUTPUT.PUT_LINE('Student: ' || v_student_name); 
    -- Notice the || symbol. That is how you concatenate (join) strings in Oracle!
END;
/

3. The SELECT ... INTO Statement (Crucial!)
This is the most important concept to grasp. In standard SQL, a SELECT statement just dumps a table onto your screen. In PL/SQL, you cannot do that. If you pull data out of a table, you must catch it in a variable.

Let's fetch Arun's preferred language from the Member table we built.

SQL

DECLARE
    v_language VARCHAR2(50);
BEGIN
    -- We select the column, and push it INTO our variable
    SELECT Preferred_Language 
    INTO v_language
    FROM Member
    WHERE Member_Id = 1003;
    
    DBMS_OUTPUT.PUT_LINE('Arun prefers: ' || v_language);
END;
/

4. Control Structures: IF-THEN-ELSE
The logic flows exactly like Python, just with slightly different keywords. Note that it is ELSIF (no 'E' in the middle), and you must end the statement with END IF;.

SQL

DECLARE
    v_days_late NUMBER := 8;
    v_fine      NUMBER := 0;
BEGIN
    IF v_days_late <= 0 THEN
        DBMS_OUTPUT.PUT_LINE('Book returned on time. No fine.');
    ELSIF v_days_late <= 7 THEN
        v_fine := v_days_late * 1; -- 1 Rupee per day for the first week
        DBMS_OUTPUT.PUT_LINE('Fine is: ' || v_fine);
    ELSE
        v_fine := v_days_late * 2; -- 2 Rupees per day after a week
        DBMS_OUTPUT.PUT_LINE('Heavy Fine is: ' || v_fine);
    END IF;
END;

/
5. Loops
If you need to process multiple rows or do something repeatedly, PL/SQL has three types of loops. The FOR loop is the cleanest and most common.

SQL

BEGIN
    -- This will loop exactly 5 times.
    -- The variable 'i' is automatically created by the loop.
    FOR i IN 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('Processing record number: ' || i);
    END LOOP;
END;
/

6. Error Handling (Exceptions)
If your SELECT INTO query doesn't find any data, PL/SQL will panic and crash the entire block with a NO_DATA_FOUND error. We use the EXCEPTION section to catch these crashes gracefully.

SQL

DECLARE
    v_name VARCHAR2(50);
BEGIN
    SELECT Name INTO v_name FROM Member WHERE Member_Id = 9999; -- This ID doesn't exist!
    
    DBMS_OUTPUT.PUT_LINE('Found: ' || v_name);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: No student exists with that ID.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred.');
END;
/


1. 
Create a procedure to calculate and store fine for overdue books 
The Concept: We are creating a reusable block of code that the librarian can run every morning. It finds all unreturned books past their 14-day limit and updates the Fine_Amount column in the Book_Issue table. We use Oracle's SYSDATE to get today's date.

The PL/SQL Code:

SQL

CREATE OR REPLACE PROCEDURE Calc_And_Store_Fine IS
BEGIN
    -- Update the fine amount (Rupees 2 per day) for books missing a return date
    UPDATE Book_Issue
    SET Fine_Amount = (TRUNC(SYSDATE) - (Issue_Date + 14)) * 2
    WHERE Return_Date IS NULL 
      AND TRUNC(SYSDATE) > (Issue_Date + 14);
      
    COMMIT; -- Save the changes permanently
    DBMS_OUTPUT.PUT_LINE('Success: Fines calculated and updated for all overdue books.');
END;
/
How to execute it: EXEC Calc_And_Store_Fine;

2. Book return should insert an entry into the Book_Return table and also update the status in Book_Issue table as 'Returned'. 
Create a database TRANSACTION to do this operation 
The Concept: A "Transaction" means all steps must succeed, or none of them do. If the database crashes after inserting the return record but before updating the issue status, the data is corrupted. We use an EXCEPTION block with a ROLLBACK command to act as a safety net.

The PL/SQL Code:

SQL

CREATE OR REPLACE PROCEDURE Process_Book_Return (p_Issue_Id IN INT, p_Return_Id IN INT) IS
BEGIN
    -- Step 1: Insert into the new Book_Return table
    INSERT INTO Book_Return (Return_Id, Issue_Id, Return_Date)
    VALUES (p_Return_Id, p_Issue_Id, TRUNC(SYSDATE));
    
    -- Step 2: Update the Book_Issue table status
    UPDATE Book_Issue
    SET Status = 'Returned', Return_Date = TRUNC(SYSDATE)
    WHERE Issue_Id = p_Issue_Id;
    
    -- If both steps succeed, permanently save!
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transaction completed: Book successfully returned.');
    
EXCEPTION
    -- If ANY error happens, undo everything in this block
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Critical Error: Transaction rolled back to protect data.');
END;
/
How to execute it: EXEC Process_Book_Return(2, 101); (Assuming Issue_Id is 2, and the new Return_Id will be 101)