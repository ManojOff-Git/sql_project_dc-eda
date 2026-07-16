CREATE DATABASE shadow;
USE shadow;

SHOW DATABASES;

CREATE TABLE Employees (
    emp_id INT,
    emp_name VARCHAR(100),
    emp_dept VARCHAR(100),
    emp_age INT,
    emp_salary INT
);

SELECT * FROM Employees;

ALTER DATABASE shadow READ ONLY = 0;

-- DROP TABLE Employee;

ALTER TABLE `Employees`
ADD COLUMN contact_no VARCHAR(100);

RENAME TABLE Employees TO employee_info;

ALTER TABLE employee_info
MODIFY contact_no VARCHAR(15)
AFTER emp_dept;

SELECT * FROM employee_info;

ALTER TABLE employee_info
RENAME COLUMN contact_no TO phone_no;

ALTER TABLE employee_info
MODIFY emp_dept VARCHAR(50)
AFTER phone_no;


RENAME TABLE employee_info TO emp_info;

INSERT INTO emp_info (emp_id,emp_name,phone_no,emp_dept,emp_age,emp_salary)
VALUES  (1,'Kira','9787328679','IT',17,75000),
        (2,'Kirito','123456789','AI',16,65000),
        (3,'Ryuk','5463234545','MECH',60,60000),
        (4,'Eren','987654321','DA',25,80000);

SELECT * FROM emp_info;
RENAME TABLE emp_info TO Anime_emp;

CREATE TABLE emp_info (emp_id INT,first_name VARCHAR(100),last_name VARCHAR(100),salary INT,hire_date DATE);

INSERT INTO emp_info 
VALUES (1,'Muhamed','Saleem',50000,'2025-02-18'),
(2,'Hasan','Ali',45000,'2026-01-25'),
(3,'Kaleel','Ullah',65000,'2024-08-30'),
(4,'Christopher','Nolan',80000,'2023-05-18');

SELECT * FROM emp_info;

DESC emp_info;

SELECT first_name,last_name
FROM emp_info;

SELECT first_name,last_name
FROM emp_info
WHERE salary > 50000;

SELECT first_name
FROm emp_info
WHERE emp_id = 1;

INSERT INTO emp_info (emp_id,first_name,last_name)
VALUES (5,'Kara','Kumar');

SELECT * FROM emp_info;

SELECT emp_id,first_name
FROM emp_info
WHERE salary IS NULL;

SELECT emp_id,first_name
FROM emp_info
WHERE salary IS NOT NULL;

UPDATE emp_info
SET salary = 60000,hire_date = "2024-12-02"
WHERE emp_id = 5;

INSERT INTO emp_info VALUES(6,'Fath','Kong',50000,'2021-01-11');

DELETE FROM emp_info
WHERE emp_id = 6;

SET AUTOCOMMIT = OFF;
COMMIT;

DELETE FROM emp_info;

SELECT * FROM emp_info;

ROLLBACK;

SET AUTOCOMMIT = ON;


CREATE TABLE clock (
    to_date DATE,
    to_time TIME,
    to_datetime DATETIME
);

INSERT INTO clock
VALUES  (CURRENT_DATE(),CURRENT_TIME(),NOW()),
        (CURRENT_DATE() +1 ,CURRENT_TIME() ,NULL);


-- For Safety Use "INTERVAL"
-- (CURRENT_DATE() + INTERVAL 1 DAY, CURRENT_TIME() + INTERVAL 1 HOUR, NULL);

SELECT * FROM clock;

CREATE TABLE unichar (
    Ranking INT,
    Anime_name VARCHAR(100) UNIQUE,
    MC VARCHAR(100)
);

INSERT INTO unichar 
VALUES (1,"AOT","EREN"),
    (2,"Kingdom","Xin"),
    (3,"Demonslayer","Tanjiro");


SELECT * FROM unichar;


RENAME TABLE unichar TO rankMC;

ALTER TABLE rankMC
ADD CONSTRAINT
UNIQUE(Ranking);

DESC `MCuniq`;

SHOW TABLES;

DROP TABLE `Anime_emp`;

RENAME TABLE rankMC TO MCuniq;

SELECT * FROM `MCuniq`;

ALTER TABLE MCuniq
MODIFY MC VARCHAR(100) NOT NULL;

--check

SELECT * FROM emp_info;

ALTER TABLE emp_info
ADD CONSTRAINT min_sal
CHECK(salary > 40000);

DESC emp_info;

INSERT INTO emp_info VALUES(6,'Olatunji',"Olatunde",40005,'2022-09-22');

/*
ALTER TABLE emp_info
DROP CHECK min_sal;
*/

UPDATE emp_info
SET salary = 42000,hire_date = "2025-07-07"
WHERE emp_id = 6;

CREATE TABLE products (pro_id INT,
pro_name VARCHAR(50),
price DECIMAL(5,2));

INSERT INTO products VALUES(1,"Friedrice",120.00),(2,"Briyani",190.00),(3,"Pizza",300.00);

SELECT * FROM products;

ALTER TABLE products
MODIFY COLUMN price DECIMAL(5,2) DEFAULT 05.00;

INSERT INTO products(pro_id,pro_name) VALUES
(4,"Plasticbag"),
(5,'Woodenspoon');

DESC products;

CREATE TABLE transactions_time (
    transac_id INT,
    transac_amount DECIMAL(5,2),
    transac_time DATETIME DEFAULT NOW()
);

INSERT INTO transactions_time (transac_id,transac_amount)
VALUES (3,470.00);

SELECT * FROM transactions_time;

/*ALTER TABLE transactions_time
ADD CONSTRAINT
PRIMARY KEY(transac_id);*/

DESC transactions_time;

DROP TABLE transactions_time;

CREATE TABLE transactions (
    transac_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(5,2)
);

INSERT INTO transactions(amount)
VALUES (740.00);

SELECT * FROM transactions;
-- HERE WE ARE ALTERING THE STARTING VALUE OF AUTO_INCREMENT
ALTER TABLE transactions
AUTO_INCREMENT = 100;

DROP TABLE transactions;

CREATE TABLE customer(
    custermer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL
);

ALTER TABLE customer
RENAME COLUMN custermer_id TO customer_id;
INSERT INTO customer(first_name,last_name)
VALUES ("Naruto","Uzumaki"),("Light","Yagami"),("Eren","Jaeger");

CREATE TABLE transactions (
    transac_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL (5,2),
    customer_id INT,
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
);

INSERT INTO transactions(amount,customer_id)
VALUES (500.00,2),(340.00,1),(200.00,2),(678.00,3);
SELECT * FROM customer;

SELECT * FROM transactions;
INSERT INTO transactions(amount,customer_id) VALUES (450.00,NULL);

INSERT INTO customer(first_name,last_name) VALUES ('Kakashi',"Hatake");

SELECT *
FROM customer INNER JOIN transactions
ON customer.customer_id = transactions.customer_id;

SELECT transac_id,first_name,last_name,amount
FROM customer INNER JOIN transactions
ON customer.customer_id = transactions.customer_id;

SELECT *
FROM customer LEFT JOIN transactions
ON customer.customer_id = transactions.customer_id;

SELECT *
FROM customer RIGHT JOIN transactions
ON customer.customer_id = transactions.customer_id;

SELECT * 
FROM transactions RIGHT JOIN customer
ON transactions.customer_id = customer.customer_id;

SELECT * 
FROM transactions CROSS JOIN customer;

SELECT * 
FROM transactions C JOIN customer
ON transactions.customer_id = customer.customer_id;

SELECT COUNT(amount) AS "number of transactions"
FROM transactions;

SELECT MAX(amount) AS "highest_trans"
FROM transactions;

SELECT MIN(amount) AS "minimum_trans"
FROM transactions;
SELECT AVG(amount) AS "average_amount"
FROM transactions;
SELECT SUM(amount) AS "total_amount"
FROM transactions;

SELECT CONCAT(first_name," ",last_name) AS "full name"
FROM customer;

SELECT * FROM emp_info;

ALTER TABLE emp_info
ADD COLUMN job VARCHAR(50)
AFTER salary;

UPDATE emp_info
SET job = 'SDE'
WHERE emp_id = 6;

SELECT * FROM emp_info
WHERE salary > 50000 AND job = 'DA';

SELECT *
FROM emp_info
WHERE job = 'DA' OR job = "SDE";
SELECT * 
FROM emp_info
WHERE NOT job = 'SDE' AND NOT job = "DA";

SELECT *
FROM emp_info
WHERE hire_date BETWEEN "2023-01-01" AND "2024-12-31";

SELECT *
FROM emp_info
WHERE emp_id IN (4,3,2);

-- LOGICAL OPERATORS COMPLETED

-- %,_

SELECT *
FROM emp_info
WHERE first_name LIKE "k%";

SELECT *
FROM emp_info
WHERE first_name LIKE "_a%";

SELECT *
FROM emp_info
WHERE job LIKE "__";

SELECT *
FROM emp_info
ORDER BY salary;

SELECT *
FROM emp_info
ORDER BY salary DESC;

SELECT * -- while orderby if two has the same value add a extra one to orderby here like the transac_id
FROM transactions
ORDER BY customer_id,transac_id;

SELECT  *
FROM emp_info
LIMIT 1;
SELECt *
FROM emp_info
ORDER BY salary DESC
LIMIT 1;

SELECT * FROM emp_info
LIMIT 2,1;   -- first one is OFFSET next one is COUNT

SELECT * FROM customer;
INSERT INTO customer 
VALUES(5,"Kara","Kumar");

SELECT first_name,last_name
FROM emp_info
UNION
SELECT first_name,last_name
FROM customer;
SELECT first_name,last_name
FROM emp_info
UNION ALL
SELECT first_name,last_name
FROM customer;

ALTER TABLE customer
ADD COLUMN ref_by VARCHAR(100);
SELECT *
FROM customer;

UPDATE customer
SET ref_by = 4
WHERE customer_id = 5;

SELECT cus.customer_id,cus.first_name,cus.last_name,
        CONCAT(refy.first_name," ",refy.last_name) AS refered_by
FROM customer AS cus
INNER JOIN customer AS refy
ON cus.ref_by  =  refy.customer_id;

INSERT INTO emp_info
VALUES(7,"Thakida","Raj",68000,"Ast.Manager","2023-09-24");

SELECT *
FROM emp_info;

ALTER TABLE emp_info
ADD COLUMN superior_id INT
AFTER job;

UPDATE emp_info
SET superior_id = 4
WHERE emp_id = 7;

SELECT a.emp_id,CONCAT(a.first_name," ",a.last_name),
CONCAT(b.first_name," ",b.last_name)
FROM emp_info AS a
LEFT JOIN emp_info as b
ON a.superior_id = b.emp_id;

CREATE VIEW emp_attendance AS
SELECT first_name,last_name
FROM emp_info;

SELECT * FROM emp_attendance
ORDER BY first_name DESC;

DROP VIEW emp_attendance;

ALTER TABLE customer
ADD COLUMN email VARCHAR(50);

SELECT * FROM customer;

UPDATE customer
SET email = CONCAT(first_name,"@gmail.com");

CREATE VIEW cus_email AS
SELECT email
FROM customer;

INSERT INTO customer
VALUES (6,"Sasuke","Uchiha",2,"Sasuke@gmail.com");

SELECT * FROM cus_email;

SELECT * FROM customer;


SHOW INDEXES FROM customer;

SELECT customer_id
FROM customer
WHERE last_name= "Kumar";

CREATE INDEX first_last_name_index
ON customer(first_name,last_name);

SHOW INDEXES FROM customer;

SELECT first_name
FROM customer
WHERE customer_id > 2;

SELECT * FROM emp_info;

SELECT CONCAT(first_name," ",last_name) AS full_name,(SELECT AVG(salary) FROM emp_info) AS avg_salary
FROM emp_info;

SELECT CONCAT(first_name," ",last_name) AS full_name,salary
FROM emp_info
WHERE salary > (SELECT AVG(salary) FROM emp_info AS avg_salary);

SELECT first_name,last_name
FROM customer
WHERE customer_id IN
(SELECT DISTINCT customer_id
FROM transactions
WHERE customer_id IS NOT NULL);

SELECT * FROM transactions;

ALTER TABLE transactions
ADD COLUMN order_date DATE;

UPDATE transactions
SET order_date = "2023-01-03"
WHERE transac_id = 5;

INSERT INTO transactions 
VALUES (7,267,NULL,"2023-01-04");

SELECT order_date,SUM(amount)
FROM transactions
GROUP BY order_date;

SELECT order_date,MAX(amount)
FROM transactions
GROUP BY order_date;

SELECT order_date,MIN(amount)
FROM transactions
GROUP BY order_date;

SELECT order_date,AVG(amount)
FROM transactions
GROUP BY order_date;

SELECT order_date,COUNT(amount)
FROM transactions
GROUP BY order_date;

SELECT * FROM transactions;

SELECT customer_id,SUM(amount)
FROM transactions
GROUP BY customer_id;

SELECT customer_id,COUNT(amount)
FROM transactions
GROUP BY customer_id
HAVING COUNT(amount) > 1 AND customer_id IS NOT NULL;

SELECT order_date,SUM(amount)
FROM transactions
GROUP BY order_date WITH ROLLUP;

SELECT customer_id,COUNT(transac_id) AS "no of trans"
FROM transactions
GROUP BY customer_id WITH ROLLUP

SELECT * FROM emp_info;

SELECT SUM(salary),emp_id
FROM emp_info
GROUP BY emp_id WITH ROLLUP;

DESC transactions;
DESC customer;

SHOW CREATE TABLE transactions;

ALTER TABLE transactions
DROP FOREIGN KEY transactions_ibfk_1;

ALTER TABLE transactions
ADD CONSTRAINT fk_cus_id
FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
ON DELETE SET NULL;

SELECT * FROM customer;
DELETE FROM customer
WHERE customer_id = 4;


UPDATE customer
SET email = "Goku@gmail.com"
WHERE customer_id = 4;

SELECT * FROM emp_info;

DELIMITER $$
CREATE PROCEDURE get_employee()
BEGIN
    SELECT CONCAT(first_name," ",last_name) AS employee_names
     FROM emp_info;
END$$
DELIMITER ;

CALL get_employee();

DROP PROCEDURE get_employee;

SELECT * FROM customer;

DELIMITER $$
CREATE PROCEDURE pick_cus(IN id INT)
BEGIN
    SELECT * FROM customer
    WHERE customer_id = id;
END$$
DELIMITER ;

CALL pick_cus(2);

DELIMITER $$
CREATE PROCEDURE fir_las(IN f_name VARCHAR(100),
                         IN l_name VARCHAR(100))
BEGIN
    SELECT *
    FROM customer
    WHERE first_name = f_name AND last_name = l_name;
END$$
DELIMITER ;

CALL fir_las("Goku","Son");

SELECT * FROM emp_info;

ALTER TABLE emp_info
ADD COLUMN day_pay INT
AFTER last_name;

ALTER TABLE emp_info
DROP COLUMN day_pay;

UPDATE emp_info
SET day_pay = 2266
WHERE emp_id = 7;

CREATE TRIGGER before_day_pay_update
BEFORE UPDATE ON emp_info
FOR EACH ROW
SET NEW.salary = (NEW.day_pay * 30);

SHOW TRIGGERS;

SELECT * FROM emp_info;

UPDATE emp_info
SET day_pay = day_pay + 1000;

DROP TRIGGER before_day_pay_update;

CREATE TRIGGER before_day_pay_insert
BEFORE INSERT ON emp_info
FOR EACH ROW
SET NEW.salary = (NEW.day_pay * 30);

DELETE FROM emp_info
WHERE emp_id = 6;

INSERT INTO emp_info
VALUES(6,"Olatunji","Olatunde",2400,NULL,"SDE",7,"2024-07-07");

USE shadow;

CREATE TABLE expenses(
    expense_id INT PRIMARY KEY AUTO_INCREMENT,
    expense_name VARCHAR(50),
    expense_total DECIMAL (10,2)
);

INSERT INTO expenses(expense_name,expense_total) VALUES("salaries",0),('supplies',0),('taxes',0);

SELECT * FROM expenses;

UPDATE expenses
SET expense_total = (SELECT SUM(salary) FROM emp_info)
WHERE expense_name =  "salaries";

SELECT * FROM emp_info;

CREATE TRIGGER delete_salary_emp
AFTER DELETE ON emp_info
FOR EACH ROW
UPDATE expenses 
SET expense_total = expense_total - OLD.salary
WHERE expense_name = "salaries";

SELECT * FROM expenses;
DELETE FROM emp_info
WHERE emp_id = 6;

USE army;
SHOW TABLES;

SHOW TABLES IN army;

SELECT * FROM applicants;

USE shadow;

SHOW TABLES IN shadow;

SELECT *
FROM emp_info;

CREATE TABLE high_paid_emp
AS
SELECT  *
FROM emp_info
WHERE salary > 95000;

SELECT * FROM high_paid_emp;

DROP TABLE high_paid_emp;

INSERT INTO high_paid_emp
SELECT *
FROM emp_info
WHERE job = "DA";

SELECT *
FROM high_paid_emp
ORDER BY emp_id;
INSERT INTO emp_info(first_name,last_name,day_pay,job,superior_id,hire_date)
VALUES("Thokku","Titan",2500,'FSD',7,"2026-02-21");

UPDATE emp_info
SET emp_id = 6
WHERE first_name = "Thokku";

USE shadow;


SELECT 

CASE 
    WHEN 1 < 5 THEN  "TRUE" 
    WHEN 5 < 1 THEN "YES"
    ELSE  "FALSE"
END

USE shadow;

SHOW TABLES IN shadow;

CREATE TABLE de_customers(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR (100) NOT NULL,
    email VARCHAR (100) DEFAULT (CONCAT(name,"@gmail.com")),
    address VARCHAR(100),
    amount DECIMAL (7,2)
);

SELECT * FROM de_customers;

INSERT INTO de_customers(name,address,amount)
VALUES
("Ravi","Chennai",3000.00),
("Priya","Madurai",4000.00),
("Arjun","Tuty",2000.00),
("Meena","Trichy",6000.00);


SELECT name,email,

CASE
        WHEN amount > 4000 THEN "High_spender"
        WHEN amount BETWEEN 3000 AND 4000 THEN "Mid_spender"
        WHEN amount < 3000 THEN "Low_spender"

        ELSE "Ignored"
END AS spending_categorization
FROM de_customers;

INSERT INTO de_customers(name,address,amount)
VALUES("Raj","Bangalore",NULL);

SELECT *,
COALESCE(amount,0.00) AS null_handled  -- HERE INSTEAD OF COALESCE WE CAN USE ("IFNULL") AS WELL
FROM de_customers;

SELECT LENGTH(name) AS name_length,
UPPER(address) AS Address,
LOWER(email) AS Email,
CONCAT(name,'-',email,'-',address,'-',"TN") AS Full_details,
SUBSTRING(name,1,1) AS initial_letter,
TRIM("    MAN      ") AS trim_eg,  -- RTRIM AND LTRIM ALSO AVAILABLE
LPAD(name,10,"+") AS pad_eg,
REPLACE(email,"@","$") AS replace_eg,
INSTR (email,"@") AS position_of_at,
LEFT(name,2),
RIGHT(name,2),
REVERSE(name) AS name_reversed,
FORMAT(123456789,2) AS Format_eg
FROM de_customers;

SELECT *
FROM de_customers
ORDER BY amount DESC
LIMIT 2;


SELECT name
FROM de_customers
WHERE id IN
(SELECT id FROM de_customers WHERE amount > 2000.00) ;

SHOW TABLES IN shadow;

SELECT * FROM emp_info;
SELECT * FROM expenses;

CREATE TABLE de_emp(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR (100),
    manager_id INT DEFAULT 3
);

INSERT INTO de_emp(name,manager_id)
VALUES("Alice",DEFAULT),("Bob",DEFAULT),("Charlie",NULL),("Diana",DEFAULT);

SELECT * FROM de_emp;

 SHOW TABLES IN shadow;
 SELECT * FROM transactions;

 SELECT *, SUM(amount) OVER(PARTITION BY customer_id ) AS total_sales
 FROM transactions;

 UPDATE transactions
 SET customer_id = 3
 WHERE transac_id  = 6;

 CREATE TABLE store_trans(
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    store CHAR(1),
    amount DECIMAL (5,2)
 );

 INSERT INTO store_trans (store,amount)
 VALUES
 ('A',200),('A',350),('A',150),('B',300),('B',275);

 SELECT * FROM store_trans;

 SELECT *,
 ROW_NUMBER() OVER(PARTITION BY store ORDER BY amount DESC) AS rank_based_amount
 FROM store_trans;

SELECT * FROM emp_info;
INSERT INTO emp_info 
VALUES(6,"Thokku","Titan",2500,75000,"FSD",7,"2026-02-23");


WITH emp_dedup_cte AS (
SELECT *,
ROW_NUMBER() OVER(PARTITION BY emp_id ORDER BY hire_date) AS row_num
FROM emp_info) 
SELECT *
FROM emp_dedup_cte
WHERE row_num = 1;


SELECT *,
RANK() OVER(ORDER BY salary DESC) AS rank_sal
FROM emp_info;

SELECT *,
DENSE_RANK() OVER(ORDER BY salary DESC) AS rank_sal_den
FROM emp_info;

SELECT *,
PERCENT_RANK() OVER(ORDER BY salary DESC) AS rank_sal_per
FROM emp_info;

SELECT emp_id,CONCAT(first_name," ",last_name) AS full_name,salary,
NTILE(4) OVER(ORDER BY salary DESC) AS sal_group
FROM emp_info;

SHOW TABLES IN army;
USE army;
USE army;

CREATE TABLE Daily_Registrations (
    RecordDate DATE PRIMARY KEY,
    TotalApplications INT
);

INSERT INTO Daily_Registrations (RecordDate, TotalApplications) VALUES
('2026-05-01', 120),
('2026-05-02', 135),
('2026-05-03', 130),
('2026-05-04', 150),
('2026-05-05', 180),
('2026-05-06', 175);

SELECT *,
LAG(TotalApplications) OVER(ORDER BY RecordDate) AS yesterday_application,
TotalApplications - LAG(TotalApplications) OVER(ORDER BY RecordDate) AS Diff
FROM Daily_Registrations;

SELECT *,
LEAD(TotalApplications) OVER(ORDER BY RecordDate) AS future_up,
LEAD(TotalApplications) OVER(ORDER BY RecordDate) - TotalApplications as future_up_predic
FROM Daily_Registrations;

USE army;

-- Create an Archive table for old tickets
CREATE TABLE Archived_Tickets (
    TicketID INT PRIMARY KEY,
    ApplicantID INT,
    QueryType VARCHAR(50),
    Status VARCHAR(50)
);

-- Insert some historical data
INSERT INTO Archived_Tickets (TicketID, ApplicantID, QueryType, Status) VALUES
(101, 1, 'Admission', 'Closed'),
(102, 3, 'Exam', 'Closed'),
(103, 2, 'General', 'Closed'),
(104, 4, 'Admission', 'Closed');

-- Create a Staff table
CREATE TABLE Staff (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100),
    Department VARCHAR(50)
);

-- Insert some staff members
INSERT INTO Staff (FullName, Department) VALUES
('Dr. Alan Turing', 'Computer Science'),
('Ada Lovelace', 'Data Science'),
('Henry Ford', 'Mechanical Engineering');


SELECT `TicketID`,`QueryType`,`Status` FROM `Archived_Tickets`
UNION ALL
SELECT `StaffID`,`FullName`,`Department` FROM `Staff`;




SELECT * FROM de_customers;

ALTER TABLE de_customers
DROP COLUMN amount;

SELECT *
FROM de_customers
WHERE email = "Meena@gmail.com";

CREATE INDEX de_email
ON de_customers(email);

DESC de_customers;

EXPLAIN 
SELECT *
FROM de_customers
WHERE email = "Meena@gmail.com";


EXPLAIN ANALYZE
SELECT *
FROM de_customers
WHERE email = "Meena@gmail.com";

CREATE TABLE orders(
    order_id INT AUTO_INCREMENT,
    order_date DATE  NOT NULL,
    customer_name VARCHAR(100),
    amount INT,
    PRIMARY KEY(order_id,order_date)
    )

PARTITION BY RANGE (YEAR(order_date))(
    PARTITION p_bef_2020 VALUES LESS THAN (2020),
    PARTITION p_2020 VALUES LESS THAN (2021),
    PARTITION p_2021 VALUES LESS THAN (2022),
    PARTITION p_2022 VALUES LESS THAN (2023),
    PARTITION p_fut VALuES LESS THAN MAXVALUE);

INSERT INTO orders (order_date, customer_name, amount)
VALUES
('2019-05-10', 'Alice', 100.00),
('2020-01-15', 'Bob', 200.50),
('2020-12-01', 'Charlie', 300.00),
('2021-07-20', 'Diana', 150.75),
('2022-03-02', 'Edward', 500.00),
('2025-06-18', 'FutureMan', 9999.99);

SELECT * FROM orders;

SELECT *
FROM information_schema.PARTITIONS
WHERE TABLE_SCHEMA = 'shadow'
AND TABLE_NAME = 'orders';

SHOW TABLES IN army;

USE shadow;

SELECT *
FROM orders
WHERE order_date = "2022-03-02";

EXPLAIN
SELECT *
FROM orders
WHERE order_date = "2022-03-02";

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE order_date = "2022-03-02";

EXPLAIN FORMAT = JSON
SELECT *
FROM orders
WHERE order_date = "2022-03-02";

DROP TABLE IF EXISTS employess;

CREATE TABLE employees(
    employee_id INT AUTO_INCREMENT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    PRIMARY KEY(employee_id,department)
)

PARTITION BY LIST COLUMNS(department)(
    PARTITION p_sales VALUES IN ("Sales"),
    PARTITION p_hr VALUES IN ('HR'),
    PARTITION p_eng VALUES IN ("Engineering","Devops"),
    PARTITION p_other VALUES IN ("Finance","Marketing","Operations")
)


INSERT INTO employees (first_name, last_name, department)
VALUES
('Alice', 'Smith', 'Sales'),
('Bob', 'Johnson', 'HR'),
('Charlie', 'Lee', 'Engineering'),
('Diana', 'Lopez', 'DevOps'),
('Eve', 'Turner', 'Marketing');

SELECT * FROM employees;

SHOW CREATE TABLE employees;

EXPLAIN
SELECT * FROM employees
WHERE department = "HR";
EXPLAIN FORMAT = JSON
SELECT * FROM employees
WHERE department = "HR";

EXPLAIN FORMAT = JSON
SELECT * FROM employees
WHERE department IN ("Sales","HR");

CREATE TABLE sensor_data(
    sensor_id INT NOT NULL,
    reading_time DATETIME NOT NULL,
    reading_value DECIMAL(10,2),
    PRIMARY KEY(sensor_id,reading_time)
)

PARTITION BY HASH(sensor_id)
    PARTITIONS 2;



INSERT INTO sensor_data (sensor_id, reading_time, reading_value)
VALUES
(101, '2025-01-01 10:00:00', 23.50),
(102, '2025-01-01 10:05:00', 24.10),
(103, '2025-01-01 10:10:00', 22.75),
(104, '2025-01-01 10:15:00', 25.00),
(105, '2025-01-01 10:20:00', 20.00),
(106, '2025-01-01 10:25:00', 21.60);

SELECT * FROM sensor_data;


EXPLAIN FORMAT = JSON
SELECT * FROM sensor_data
WHERE sensor_id = 102;

DROP TABLE IF EXISTS de_events;
CREATE TABLE de_events(
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    event_name VARCHAR(100) NOT NULL,
    event_date DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO de_events(event_name,event_date)
VALUES
    ('Team Meeting', '2025-01-15 10:30:00'),
    ('Conference', '2025-02-10 09:00:00'),
    ('Online Webinar', '2025-03-05 15:45:00'),
    ('Workshop', '2025-03-20 13:30:00');

SELECT * FROM de_events;

SELECT event_id,event_name,event_date,YEAR(event_date) as event_year
FROM de_events;

SELECT event_id,event_name,event_date,event_date - INTERVAL 30 DAY  as event_plus_30
FROM de_events;

SELECT event_id,event_name,DATE_FORMAT(event_date,'%W %M %e %Y') as human_read
FROM de_events;

SELECT event_id,event_name,DATE_FORMAT(event_date,'%h:%i %p') as timee
FROM de_events;

SELECT @@global.time_zone AS 'Server_Default', @@session.time_zone AS 'Your_Current_Session';

SELECT USER,HOST FROM mysql.user;


SHOW DATABASES;

DROP DATABASE spotify;

SHOW DATABASES;

SHOW TABLES;
SELECT * FROM emp_info;

SELECT first_name,last_name,
CASE 
    WHEN day_pay <= 2500 THEN "low pay"
    WHEN day_pay BETWEEN 2500 AND 3000 THEN "moderate pay"
    ELSE "high pay"
END as Pay_category
FROM emp_info;

RENAME TABLE emp_info TO employee_info;
SELECT * FROM employee_info;

ALTER TABLE employee_info
DROP COLUMN test;
