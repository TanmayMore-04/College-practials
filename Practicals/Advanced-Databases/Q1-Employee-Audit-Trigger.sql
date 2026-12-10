DROP TABLE IF EXISTS Employee CASCADE;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0)
);

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 75000.00),
(2, 'Priya Deshmukh', 82000.00);

CREATE OR REPLACE FUNCTION notify_employee_insert()
RETURNS TRIGGER AS $$
BEGIN
    RAISE NOTICE 'New employee inserted -> ID: %, Name: %, Salary: %',
        NEW.emp_id, NEW.emp_name, NEW.salary;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_after_employee_insert
AFTER INSERT ON Employee
FOR EACH ROW
EXECUTE FUNCTION notify_employee_insert();

INSERT INTO Employee VALUES (3, 'Rohan Kulkarni', 69000.00);
