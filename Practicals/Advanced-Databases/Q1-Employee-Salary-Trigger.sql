DROP TABLE IF EXISTS Employee CASCADE;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL
);

CREATE OR REPLACE FUNCTION validate_employee_salary()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.salary <= 0 THEN
        RAISE EXCEPTION 'Invalid salary (%): Employee salary must be greater than zero.', NEW.salary;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validate_employee_salary
BEFORE INSERT OR UPDATE ON Employee
FOR EACH ROW
EXECUTE FUNCTION validate_employee_salary();

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 75000.00),
(2, 'Priya Deshmukh', 82000.00);
