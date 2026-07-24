SQL> CREATE TABLE students (
  2      student_id NUMBER(5) PRIMARY KEY,
  3      first_name VARCHAR2(30) NOT NULL,
  4      last_name  VARCHAR2(30),
  5      email      VARCHAR2(50) UNIQUE,
  6      gpa        NUMBER(3, 2),
  7      enroll_date DATE DEFAULT SYSDATE
  8  );
CREATE TABLE students (
             *
ERROR at line 1:
ORA-00955: name is already used by an existing object 


SQL> drop table students;
drop table students
           *
ERROR at line 1:
ORA-02449: unique/primary keys in table referenced by foreign keys 


SQL> drop table enrollments;

Table dropped.

SQL> drop table course;

Table dropped.

SQL> drop table courses;

Table dropped.

SQL> drop table students;

Table dropped.

SQL> CREATE TABLE students (
  2      student_id NUMBER(5) PRIMARY KEY,
  3      first_name VARCHAR2(30) NOT NULL,
  4      last_name  VARCHAR2(30),
  5      email      VARCHAR2(50) UNIQUE,
  6      gpa        NUMBER(3, 2),
  7      enroll_date DATE DEFAULT SYSDATE
  8  );

Table created.

SQL> DESCRIBE students;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 STUDENT_ID                                NOT NULL NUMBER(5)
 FIRST_NAME                                NOT NULL VARCHAR2(30)
 LAST_NAME                                          VARCHAR2(30)
 EMAIL                                              VARCHAR2(50)
 GPA                                                NUMBER(3,2)
 ENROLL_DATE                                        DATE

SQL> -- Add a new column
SQL> ALTER TABLE students ADD (department VARCHAR2(20));

Table altered.

SQL> 
SQL> -- Modify an existing column datatype or size
SQL> ALTER TABLE students MODIFY (department VARCHAR2(40));

Table altered.

SQL> INSERT INTO students (student_id, first_name, last_name, email, gpa)
  2  VALUES (101, 'Alex', 'Rider', 'alex@univ.edu', 3.85);

1 row created.

SQL> 
SQL> INSERT INTO students (student_id, first_name, last_name, email, gpa)
  2  VALUES (102, 'Priya', 'Sharma', 'priya@univ.edu', 3.60);

1 row created.

SQL> 
SQL> -- Save changes permanently in Oracle
SQL> COMMIT;

Commit complete.

SQL> UPDATE students
  2  SET gpa = 3.90
  3  WHERE student_id = 101;

1 row updated.

SQL> 
SQL> COMMIT;

Commit complete.

SQL> -- Select all columns
SQL> SELECT * FROM students;

STUDENT_ID FIRST_NAME                     LAST_NAME                             
---------- ------------------------------ ------------------------------        
EMAIL                                                     GPA ENROLL_DA         
-------------------------------------------------- ---------- ---------         
DEPARTMENT                                                                      
----------------------------------------                                        
       101 Alex                           Rider                                 
alex@univ.edu                                             3.9 24-JUL-26         
                                                                                
                                                                                
       102 Priya                          Sharma                                
priya@univ.edu                                            3.6 24-JUL-26         
                                                                                

STUDENT_ID FIRST_NAME                     LAST_NAME                             
---------- ------------------------------ ------------------------------        
EMAIL                                                     GPA ENROLL_DA         
-------------------------------------------------- ---------- ---------         
DEPARTMENT                                                                      
----------------------------------------                                        
                                                                                

SQL> 
SQL> -- Select specific columns
SQL> SELECT first_name, gpa FROM students;

FIRST_NAME                            GPA                                       
------------------------------ ----------                                       
Alex                                  3.9                                       
Priya                                 3.6                                       

SQL> SPOOL OFF;
