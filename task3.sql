mysql>
mysql> -- 1. View all data
Query OK, 0 rows affected (0.002 sec)

mysql> SELECT * FROM students;
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 2. Select specific columns
Query OK, 0 rows affected (0.007 sec)

mysql> SELECT name, course FROM students;
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 3. Filter using WHERE
Query OK, 0 rows affected (0.002 sec)

mysql> SELECT * FROM students
    -> WHERE course = 'CSE';
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 4. AND condition
Query OK, 0 rows affected (0.004 sec)

mysql> SELECT * FROM students
    -> WHERE age > 20 AND course = 'ECE';
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 5. OR condition
Query OK, 0 rows affected (0.008 sec)

mysql> SELECT * FROM students
    -> WHERE course = 'CSE' OR course = 'IT';
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 6. LIKE (pattern search)
Query OK, 0 rows affected (0.003 sec)

mysql> SELECT * FROM students
    -> WHERE name LIKE 'A%';
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 7. BETWEEN (range filter)
Query OK, 0 rows affected (0.002 sec)

mysql> SELECT * FROM students
    -> WHERE age BETWEEN 20 AND 23;
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 8. ORDER BY ascending
Query OK, 0 rows affected (0.006 sec)

mysql> SELECT * FROM students
    -> ORDER BY age;
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 9. ORDER BY descending
Query OK, 0 rows affected (0.002 sec)

mysql> SELECT * FROM students
    -> ORDER BY age DESC;
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 10. LIMIT rows
Query OK, 0 rows affected (0.004 sec)

mysql> SELECT * FROM students
    -> LIMIT 2;
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 11. DISTINCT values
Query OK, 0 rows affected (0.004 sec)

mysql> SELECT DISTINCT course FROM students;
ERROR 1046 (3D000): No database selected
mysql>
mysql> -- 12. Aliasing
Query OK, 0 rows affected (0.004 sec)

mysql> SELECT name AS student_name, age AS student_age
    -> FROM students;
ERROR 1046 (3D000): No database selected
mysql> USE college;
Database changed
mysql> SELECT * FROM students;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql> CREATE DATABASE college;
ERROR 1007 (HY000): Can't create database 'college'; database exists
mysql> USE college;
Database changed
mysql> -- TASK 3: Writing Basic SELECT Queries
Query OK, 0 rows affected (0.003 sec)

mysql>
mysql> -- 1. View all data
Query OK, 0 rows affected (0.003 sec)

mysql> SELECT * FROM students;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 2. Select specific columns
Query OK, 0 rows affected (0.002 sec)

mysql> SELECT name, course FROM students;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 3. Filter using WHERE
Query OK, 0 rows affected (0.001 sec)

mysql> SELECT * FROM students
    -> WHERE course = 'CSE';
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 4. AND condition
Query OK, 0 rows affected (0.003 sec)

mysql> SELECT * FROM students
    -> WHERE age > 20 AND course = 'ECE';
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 5. OR condition
Query OK, 0 rows affected (0.006 sec)

mysql> SELECT * FROM students
    -> WHERE course = 'CSE' OR course = 'IT';
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 6. LIKE (pattern search)
Query OK, 0 rows affected (0.006 sec)

mysql> SELECT * FROM students
    -> WHERE name LIKE 'A%';
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 7. BETWEEN (range filter)
Query OK, 0 rows affected (0.002 sec)

mysql> SELECT * FROM students
    -> WHERE age BETWEEN 20 AND 23;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 8. ORDER BY ascending
Query OK, 0 rows affected (0.003 sec)

mysql> SELECT * FROM students
    -> ORDER BY age;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 9. ORDER BY descending
Query OK, 0 rows affected (0.006 sec)

mysql> SELECT * FROM students
    -> ORDER BY age DESC;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 10. LIMIT rows
Query OK, 0 rows affected (0.007 sec)

mysql> SELECT * FROM students
    -> LIMIT 2;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 11. DISTINCT values
Query OK, 0 rows affected (0.005 sec)

mysql> SELECT DISTINCT course FROM students;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql>
mysql> -- 12. Aliasing
Query OK, 0 rows affected (0.005 sec)

mysql> SELECT name AS student_name, age AS student_age
    -> FROM students;
ERROR 1146 (42S02): Table 'college.students' doesn't exist
mysql> USE college;
Database changed
mysql>
mysql> -- Create table again
Query OK, 0 rows affected (0.007 sec)

mysql> CREATE TABLE students (
    ->     id INT PRIMARY KEY,
    ->     name VARCHAR(50) NOT NULL,
    ->     age INT,
    ->     email VARCHAR(100),
    ->     course VARCHAR(50) DEFAULT 'BTech'
    -> );
Query OK, 0 rows affected (0.572 sec)

mysql>
mysql> -- Insert data again
Query OK, 0 rows affected (0.002 sec)

mysql> INSERT INTO students (id, name, age, email, course) VALUES
    -> (1, 'Anusha', 20, 'anu@gmail.com', 'CSE'),
    -> (2, 'Rohan', 21, NULL, 'ECE'),
    -> (3, 'Priya', NULL, 'priya@gmail.com', DEFAULT),
    -> (4, 'Kiran', 22, 'kiran@gmail.com', 'MECH');
Query OK, 4 rows affected (0.144 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM students;
+----+--------+------+-----------------+--------+
| id | name   | age  | email           | course |
+----+--------+------+-----------------+--------+
|  1 | Anusha |   20 | anu@gmail.com   | CSE    |
|  2 | Rohan  |   21 | NULL            | ECE    |
|  3 | Priya  | NULL | priya@gmail.com | BTech  |
|  4 | Kiran  |   22 | kiran@gmail.com | MECH   |
+----+--------+------+-----------------+--------+
4 rows in set (0.006 sec)

mysql> SELECT * FROM students;
+----+--------+------+-----------------+--------+
| id | name   | age  | email           | course |
+----+--------+------+-----------------+--------+
|  1 | Anusha |   20 | anu@gmail.com   | CSE    |
|  2 | Rohan  |   21 | NULL            | ECE    |
|  3 | Priya  | NULL | priya@gmail.com | BTech  |
|  4 | Kiran  |   22 | kiran@gmail.com | MECH   |
+----+--------+------+-----------------+--------+
4 rows in set (0.007 sec)

mysql> -- 1. View all data
Query OK, 0 rows affected (0.004 sec)

mysql> SELECT * FROM students;
+----+--------+------+-----------------+--------+
| id | name   | age  | email           | course |
+----+--------+------+-----------------+--------+
|  1 | Anusha |   20 | anu@gmail.com   | CSE    |
|  2 | Rohan  |   21 | NULL            | ECE    |
|  3 | Priya  | NULL | priya@gmail.com | BTech  |
|  4 | Kiran  |   22 | kiran@gmail.com | MECH   |
+----+--------+------+-----------------+--------+
4 rows in set (0.010 sec)

mysql>
mysql> -- 2. Select specific columns
Query OK, 0 rows affected (0.003 sec)

mysql> SELECT name, course FROM students;
+--------+--------+
| name   | course |
+--------+--------+
| Anusha | CSE    |
| Rohan  | ECE    |
| Priya  | BTech  |
| Kiran  | MECH   |
+--------+--------+
4 rows in set (0.006 sec)

mysql>
mysql> -- 3. WHERE condition
Query OK, 0 rows affected (0.006 sec)

mysql> SELECT * FROM students
    -> WHERE course = 'CSE';
+----+--------+------+---------------+--------+
| id | name   | age  | email         | course |
+----+--------+------+---------------+--------+
|  1 | Anusha |   20 | anu@gmail.com | CSE    |
+----+--------+------+---------------+--------+
1 row in set (0.009 sec)

mysql>
mysql> -- 4. AND condition
Query OK, 0 rows affected (0.005 sec)

mysql> SELECT * FROM students
    -> WHERE age > 20 AND course = 'ECE';
+----+-------+------+-------+--------+
| id | name  | age  | email | course |
+----+-------+------+-------+--------+
|  2 | Rohan |   21 | NULL  | ECE    |
+----+-------+------+-------+--------+
1 row in set (0.006 sec)

mysql>
mysql> -- 5. OR condition
Query OK, 0 rows affected (0.002 sec)

mysql> SELECT * FROM students
    -> WHERE course = 'CSE' OR course = 'IT';
+----+--------+------+---------------+--------+
| id | name   | age  | email         | course |
+----+--------+------+---------------+--------+
|  1 | Anusha |   20 | anu@gmail.com | CSE    |
+----+--------+------+---------------+--------+
1 row in set (0.016 sec)

mysql>
mysql> -- 6. LIKE
Query OK, 0 rows affected (0.007 sec)

mysql> SELECT * FROM students
    -> WHERE name LIKE 'A%';
+----+--------+------+---------------+--------+
| id | name   | age  | email         | course |
+----+--------+------+---------------+--------+
|  1 | Anusha |   20 | anu@gmail.com | CSE    |
+----+--------+------+---------------+--------+
1 row in set (0.005 sec)

mysql>
mysql> -- 7. BETWEEN
Query OK, 0 rows affected (0.010 sec)

mysql> SELECT * FROM students
    -> WHERE age BETWEEN 20 AND 23;
+----+--------+------+-----------------+--------+
| id | name   | age  | email           | course |
+----+--------+------+-----------------+--------+
|  1 | Anusha |   20 | anu@gmail.com   | CSE    |
|  2 | Rohan  |   21 | NULL            | ECE    |
|  4 | Kiran  |   22 | kiran@gmail.com | MECH   |
+----+--------+------+-----------------+--------+
3 rows in set (0.008 sec)

mysql>
mysql> -- 8. ORDER BY ASC
Query OK, 0 rows affected (0.008 sec)

mysql> SELECT * FROM students
    -> ORDER BY age;
+----+--------+------+-----------------+--------+
| id | name   | age  | email           | course |
+----+--------+------+-----------------+--------+
|  3 | Priya  | NULL | priya@gmail.com | BTech  |
|  1 | Anusha |   20 | anu@gmail.com   | CSE    |
|  2 | Rohan  |   21 | NULL            | ECE    |
|  4 | Kiran  |   22 | kiran@gmail.com | MECH   |
+----+--------+------+-----------------+--------+
4 rows in set (0.011 sec)

mysql>
mysql> -- 9. ORDER BY DESC
Query OK, 0 rows affected (0.008 sec)

mysql> SELECT * FROM students
    -> ORDER BY age DESC;
+----+--------+------+-----------------+--------+
| id | name   | age  | email           | course |
+----+--------+------+-----------------+--------+
|  4 | Kiran  |   22 | kiran@gmail.com | MECH   |
|  2 | Rohan  |   21 | NULL            | ECE    |
|  1 | Anusha |   20 | anu@gmail.com   | CSE    |
|  3 | Priya  | NULL | priya@gmail.com | BTech  |
+----+--------+------+-----------------+--------+
4 rows in set (0.019 sec)

mysql>
mysql> -- 10. LIMIT
Query OK, 0 rows affected (0.007 sec)

mysql> SELECT * FROM students
    -> LIMIT 2;
+----+--------+------+---------------+--------+
| id | name   | age  | email         | course |
+----+--------+------+---------------+--------+
|  1 | Anusha |   20 | anu@gmail.com | CSE    |
|  2 | Rohan  |   21 | NULL          | ECE    |
+----+--------+------+---------------+--------+
2 rows in set (0.012 sec)

mysql>
mysql> -- 11. DISTINCT
Query OK, 0 rows affected (0.008 sec)

mysql> SELECT DISTINCT course FROM students;
+--------+
| course |
+--------+
| CSE    |
| ECE    |
| BTech  |
| MECH   |
+--------+
4 rows in set (0.024 sec)

mysql>
mysql> -- 12. ALIAS
Query OK, 0 rows affected (0.007 sec)

mysql> SELECT name AS student_name, age AS student_age
    -> FROM students;
+--------------+-------------+
| student_name | student_age |
+--------------+-------------+
| Anusha       |          20 |
| Rohan        |          21 |
| Priya        |        NULL |
| Kiran        |          22 |
+--------------+-------------+
4 rows in set (0.006 sec)

mysql>