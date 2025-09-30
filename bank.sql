CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR,
    city VARCHAR
);

INSERT INTO branches (branch_name, city) VALUES
('Main Branch', 'Mumbai'),
('Central Branch', 'Delhi'),
('North Branch', 'Kolkata'),
('South Branch', 'Chennai'),
('East Branch', 'Bangalore'),
('West Branch', 'Pune'),
('Tech Park Branch', 'Hyderabad'),
('Airport Branch', 'Mumbai'),
('City Center Branch', 'Delhi'),
('University Branch', 'Bangalore');

select * from branches

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR,
    branch_id int REFERENCES branches
);

INSERT INTO customers (customer_name, branch_id) VALUES
('Alice Johnson', 1),
('Bob Smith', 1),
('Clara White', 2),
('David Brown', 2),
('Emily Davis', 3),
('Frank Martin', 3),
('Grace Lee', 4),
('Henry Wilson', 5),
('Irene Scott', 6),
('Jack Turner', 7);

select * from customers

select * from branches as b
inner join customers as c
on b.branch_id = c.branch_id

select * from branches as b
left join customers as c
on b.branch_id = c.branch_id

select * from branches as b
right join customers as c
on b.branch_id = c.branch_id

select * from branches as b
full join customers as c
on b.branch_id = c.branch_id

select * from customers as c
inner join branches as b
on c.branch_id = b.branch_id