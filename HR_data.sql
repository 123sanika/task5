CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT
);

INSERT INTO Employees VALUES
(1, 'Alice', 101),
(2, 'Bob', 102),
(3, 'Charlie', 101),
(4, 'David', 103),
(5, 'Eve', 102),
(6, 'Frank', 103),
(7, 'Grace', 101),
(8, 'Heidi', 102),
(9, 'Ivan', 103),
(10, 'Judy', 101);

SELECT * FROM Employees;

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    emp_id INT
);

INSERT INTO Projects VALUES
(1, 'Project A', 1),
(2, 'Project B', 2),
(3, 'Project C', 3),
(4, 'Project D', 4),
(5, 'Project E', 5),
(6, 'Project F', 6),
(7, 'Project G', 7),
(8, 'Project H', 8),
(9, 'Project I', 9),
(10, 'Project J', 10),

INSERT INTO Projects VALUES
(11,'Project K',11),
(12,'Project L',12),
(13,'Project M',13);

SELECT * FROM Projects;

select * from employees as e
inner join projects as p
on e.emp_id = p.emp_id

select * from employees as e
left join projects as p
on e.emp_id = p.emp_id

select * from employees as e
right join projects as p
on e.emp_id = p.emp_id

select * from employees as e
full join projects as p
on e.emp_id = p.emp_id

select * from projects as p
inner join employees as e
on p.emp_id = e.emp_id

select * from projects as p
left join employees as e
on p.emp_id = e.emp_id

select * from projects as p
right join employees as e
on p.emp_id = e.emp_id