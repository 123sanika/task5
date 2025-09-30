CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR
);
 
INSERT INTO departments (dept_name) VALUES
('Computer Science'),
('Mechanical Engineering'),
('Electrical Engineering'),
('Civil Engineering'),
('Mathematics'),
('Physics'),
('Chemistry'),
('Biotechnology'),
('Economics'),
('Psychology');

select * from departments


CREATE TABLE professors (
    prof_id SERIAL PRIMARY KEY,
    prof_name VARCHAR,
    dept_id INT
);

INSERT INTO professors (prof_name, dept_id) VALUES
('Dr. Alice Johnson', 1),
('Dr. Brian Smith', 1),
('Dr. Clara White', 2),
('Dr. David Brown', 3),
('Dr. Emily Davis', 4),
('Dr. Frank Martin', 5),
('Dr. Grace Lee', 6),
('Dr. Henry Wilson', 7),
('Dr. Irene Scott', 8),
('Dr. Jack Turner', 9);

select * from professors

select * from departments as d
inner join professors as p
on d.dept_id = p.dept_id 

select * from professors as p
inner join departments as d
on p.dept_id = d.dept_id 

select * from departments as d
left join professors as p
on d.dept_id = p.dept_id

select * from professors as p
left join departments as d
on p.dept_id = d.dept_id

select * from departments  as d
right join professors as p
on d.dept_id = p.dept_id

select * from professors  as p
right join departments as d
on p.dept_id = d.dept_id

select * from departments as d
full join professors as p
on d.dept_id = p.dept_id

select * from professors as p
full join departments as d
on p.dept_id = d.dept_id