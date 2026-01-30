
USE subquery28_01_01;
CREATE TABLE Emp (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    Age INT,
    City VARCHAR(50)
) ENGINE = InnoDB;
CREATE TABLE dept (
    EmpID INT,
    doj DATE,
    exp INT,
    CONSTRAINT fk_emp_dept
    FOREIGN KEY (EmpID) REFERENCES Emp(EmpID)
) ENGINE = InnoDB;
SHOW TABLES;
INSERT INTO Emp VALUES
(1,'Amit','HR',35000,29,'Delhi'),
(2,'Sneha','Finance',48000,32,'Mumbai'),
(3,'Ravi','IT',55000,28,'Bangalore');
INSERT INTO dept VALUES
(1,'2022-01-10',3),
(2,'2021-05-15',4),
(3,'2023-03-01',2);

INSERT into Emp VALUES
(4, 'Priya', 'Sales', 40000, 30, 'Chennai'),
(5, 'Karan', 'Finance', 60000, 35, 'Delhi'),
(6, 'Meena', 'HR', 30000, 26, 'Pune'),
(7, 'Suresh', 'IT', 70000, 40, 'Hyderabad'),
(8, 'Divya', 'Sales', 42000, 27, 'Mumbai'),
(9, 'Vikram', 'Finance', 65000, 36, 'Bangalore'),
(10, 'Nisha', 'IT', 72000, 31, 'Delhi'),
(11, 'Rohit', 'HR', 31000, 25, 'Chennai'),
(12, 'Pooja', 'Sales', 38000, 29, 'Pune'),
(13, 'Anil', 'Finance', 58000, 34, 'Hyderabad'),
(14, 'Neha', 'IT', 64000, 33, 'Mumbai'),
(15, 'Rajesh', 'Sales', 45000, 37, 'Delhi'),
(16, 'Komal', 'HR', 33000, 28, 'Bangalore'),
(17, 'Deepak', 'Finance', 52000, 30, 'Chennai'),
(18, 'Swati', 'IT', 76000, 38, 'Pune'),
(19, 'Arjun', 'Sales', 47000, 29, 'Hyderabad'),
(20, 'Lakshmi', 'Finance', 61000, 32, 'Delhi'),
(21, 'Manoj', 'IT', 69000, 36, 'Bangalore'),
(22, 'Sakshi', 'Sales', 39000, 26, 'Mumbai'),
(23, 'Harish', 'HR', 29500, 24, 'Chennai'),
(24, 'Kavita', 'Finance', 57000, 35, 'Hyderabad'),
(25, 'Sunil', 'IT', 73000, 39, 'Delhi'),
(26, 'Ramesh', 'Sales', 46000, 33, 'Pune'),
(27, 'Jyoti', 'Finance', 59000, 31, 'Bangalore'),
(28, 'Ashok', 'IT', 71000, 34, 'Mumbai'),
(29, 'Tanvi', 'Sales', 41000, 27, 'Delhi'),
(30, 'Gaurav', 'HR', 34000, 29, 'Hyderabad');
INSERT INTO dept VALUES
(4,'2020-08-12',5),
(5,'2019-02-20',6),
(6,'2023-06-18',2),
(7,'2018-11-05',8),
(8,'2021-09-14',4),
(9,'2017-01-25',9),
(10,'2022-04-30',3),
(11,'2023-07-10',1),
(12,'2020-12-01',5),
(13,'2019-06-22',6),
(14,'2018-03-15',7),
(15,'2017-10-08',8),
(16,'2022-02-19',3),
(17,'2021-05-11',4),
(18,'2016-09-27',10),
(19,'2023-01-05',2),
(20,'2019-08-18',6),
(21,'2018-04-09',7),
(22,'2022-11-30',2),
(23,'2023-03-25',1),
(24,'2017-07-14',8),
(25,'2016-12-20',9),
(26,'2021-10-06',4),
(27,'2019-05-29',6),
(28,'2018-02-17',7),
(29,'2022-06-21',3),
(30,'2017-09-03',8);


-- full outer join
select * from Emp left join dept  on emp.empid=dept.empid
UNION
select * from Emp right join  dept on emp.empid=dept.empid;

-- CROSS JOIN:
select count(*) from emp cross join dept;

-- inner join:
select * from emp inner join dept on emp.empid=dept.empid;

-- /self join:
-- without condition ==>cross join

select * from emp join dept;

-- with condition ==> inner join

select * from emp join dept on emp.empid=dept.empid;

-- with out condition in same table:
select * from emp join emp as e;

-- with condition in same table:
select * from emp join emp as e on emp.empid=e.empid;
use subquery28_01_01;

create table custo(id int,no_of_products int,purchasr int);
insert into custo values(1,5,10000),(5,20,20000),(6,15,150000);
select * from custo;
select * from emp left join dept on emp.empid=dept.empid;
select * from emp inner join dept on emp.empid=dept.empid inner join custo on dept.empid=custo.id; 
SELECT *
FROM emp
INNER JOIN dept 
    ON emp.deptid = dept.deptid
INNER JOIN custo 
    ON emp.empid = custo.id;

















