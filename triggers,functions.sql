3. 
Create a trigger to update book status automatically after issue 
The Concept: A trigger is an invisible alarm system. The librarian shouldn't have to manually update the main Book inventory every time a student borrows something. This AFTER INSERT trigger watches the Book_Issue table and automatically updates the master inventory using the :NEW keyword (which grabs the data from the row that was just inserted).

The PL/SQL Code:

SQL

CREATE OR REPLACE TRIGGER trg_Update_Book_Status
AFTER INSERT ON Book_Issue
FOR EACH ROW
BEGIN
    -- Automatically set the physical book to 'Issued'
    UPDATE Book
    SET Status = 'Issued'
    WHERE Book_Id = :NEW.Book_Id;
END;
/

How to test it: Run a normal insert: INSERT INTO Book_Issue (Issue_Id, Book_Id, Member_Id, Issue_Date) VALUES (4, 502, 1003, TRUNC(SYSDATE));. The trigger fires silently in the background!

4. 
Create a trigger to store old student details in a history table before update 
The Concept: This is called an "Audit Trail". If someone changes a student's name, we want a permanent record of what it used to be. We use a BEFORE UPDATE trigger and the :OLD keyword to grab the previous data right before it gets overwritten.

The PL/SQL Code:

SQL

CREATE OR REPLACE TRIGGER trg_Audit_Member_Changes
BEFORE UPDATE ON Member
FOR EACH ROW
BEGIN
    -- Save the exact state of the row BEFORE the update command applies
    INSERT INTO Member_History (Member_Id, Old_Name, Change_Date)
    VALUES (:OLD.Member_Id, :OLD.Name, TRUNC(SYSDATE));
END;
/
How to test it: Run a normal update: UPDATE Member SET Name = 'Rahul Kumar' WHERE Member_Id = 1001;. The trigger automatically archives the old name 'Rahul' into the history table.

5. 
Create a function to calculate fine based on number of overdue days 
The Concept: Unlike a procedure, a function takes an input parameter, does some math, and strictly RETURNS a single value. It does not update tables. You can use this function right inside your normal SELECT statements.

The PL/SQL Code:

SQL

CREATE OR REPLACE FUNCTION Calculate_Fine (p_overdue_days IN NUMBER) 
RETURN NUMBER IS
    v_fine_amount NUMBER := 0; -- Create a variable and initialize to 0
BEGIN
    -- Only apply a fine if they are actually late
    IF p_overdue_days > 0 THEN
        v_fine_amount := p_overdue_days * 2; -- 2 Rupees per day
    END IF;
    
    RETURN v_fine_amount;
END;
/
How to use it: You can call it directly in a query using Oracle's dummy table DUAL: SELECT Calculate_Fine(8) AS Fine_To_Pay FROM DUAL;