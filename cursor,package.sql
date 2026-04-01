Use cursors and create a procedure to print
Books Issue Register (page wise – 20 rows in
a page)


CREATE OR REPLACE PROCEDURE Print_Issue_Register IS
    CURSOR c_issue_reg IS
        SELECT Issue_Id, Book_Id, Member_Id, Issue_Date 
        FROM Book_Issue
        ORDER BY Issue_Date DESC;
        
    v_record c_issue_reg%ROWTYPE; 
    
    v_row_count NUMBER := 0;
    v_page_num  NUMBER := 1;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=========================================');
    DBMS_OUTPUT.PUT_LINE('          BOOKS ISSUE REGISTER           ');
    DBMS_OUTPUT.PUT_LINE('=========================================');
    
    OPEN c_issue_reg;
    
    DBMS_OUTPUT.PUT_LINE('--- PAGE ' || v_page_num || ' ---');
    
    LOOP
        FETCH c_issue_reg INTO v_record;
        
        EXIT WHEN c_issue_reg%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Issue: ' || v_record.Issue_Id || 
                             ' | Book ID: ' || v_record.Book_Id || 
                             ' | Student ID: ' || v_record.Member_Id ||
                             ' | Date: ' || v_record.Issue_Date);
                             
        v_row_count := v_row_count + 1;
        
        IF MOD(v_row_count, 20) = 0 THEN
            v_page_num := v_page_num + 1;
            DBMS_OUTPUT.PUT_LINE('-----------------------------------------');
            DBMS_OUTPUT.PUT_LINE('--- PAGE ' || v_page_num || ' ---');
        END IF;
        
    END LOOP;
    
    CLOSE c_issue_reg;
    DBMS_OUTPUT.PUT_LINE('=========================================');
    DBMS_OUTPUT.PUT_LINE('Total Records Printed: ' || v_row_count);
END;
/


Use a cursor to print all overdue books
with fine amount.

CREATE OR REPLACE PROCEDURE Print_Overdue_Report IS
    CURSOR c_overdue IS
        SELECT m.Name AS Student_Name, 
               b.Title AS Book_Title, 
               (TRUNC(SYSDATE) - (bi.Issue_Date + 14)) * 2 AS Calculated_Fine
        FROM Book_Issue bi
        INNER JOIN Member m ON bi.Member_Id = m.Member_Id
        INNER JOIN Book b ON bi.Book_Id = b.Book_Id
        WHERE bi.Return_Date IS NULL 
          AND TRUNC(SYSDATE) > (bi.Issue_Date + 14);
          
    v_stu_name VARCHAR2(100);
    v_bk_title VARCHAR2(200);
    v_fine     NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- OVERDUE BOOKS & FINES REPORT ---');
    
    OPEN c_overdue;
    
    LOOP
        FETCH c_overdue INTO v_stu_name, v_bk_title, v_fine;
        
        EXIT WHEN c_overdue%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Student: ' || RPAD(v_stu_name, 15) || 
                             ' | Book: ' || RPAD(v_bk_title, 30) || 
                             ' | Fine: Rs.' || v_fine);
    END LOOP;
    
    CLOSE c_overdue;
END;
/



The Package Implementation
Here is the complete code block for bundling those procedures into a single Package.

SQL

-- 1. The Specification
CREATE OR REPLACE PACKAGE Library_Reports AS
    PROCEDURE Print_Issue_Register;
    PROCEDURE Print_Overdue_Report;
END Library_Reports;
/

-- 2. The Body
CREATE OR REPLACE PACKAGE BODY Library_Reports AS

    PROCEDURE Print_Issue_Register IS
        -- (The exact code from Question 1 goes here)
    END Print_Issue_Register;

    PROCEDURE Print_Overdue_Report IS
        -- (The exact code from Question 2 goes here)
    END Print_Overdue_Report;

END Library_Reports;
/


