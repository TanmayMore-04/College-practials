DROP TABLE IF EXISTS Employee CASCADE;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0)
);

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 120000.00),
(2, 'Priya Deshmukh', 75000.00),
(3, 'Vikram Joshi', 42000.00),
(4, 'Sneha Patil', 99999.00);

CREATE OR REPLACE FUNCTION display_salary_categories()
RETURNS VOID AS $$
DECLARE
    emp_cur CURSOR FOR
        SELECT emp_name, salary
        FROM Employee
        ORDER BY emp_id;
    v_emp RECORD;
    v_category VARCHAR(10);
BEGIN
    OPEN emp_cur;
    LOOP
        FETCH emp_cur INTO v_emp;
        EXIT WHEN NOT FOUND;

        IF v_emp.salary >= 100000 THEN
            v_category := 'High';
        ELSIF v_emp.salary >= 50000 THEN
            v_category := 'Medium';
        ELSE
            v_category := 'Low';
        END IF;

        RAISE NOTICE 'Name: %, Salary: %, Category: %', v_emp.emp_name, v_emp.salary, v_category;
    END LOOP;
    CLOSE emp_cur;
END;
$$ LANGUAGE plpgsql;

SELECT display_salary_categories();
