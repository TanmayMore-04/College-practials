DROP TABLE IF EXISTS Doctor CASCADE;
DROP TABLE IF EXISTS Hospital CASCADE;

CREATE TABLE Hospital (
    h_no INT PRIMARY KEY,
    h_name VARCHAR(20) NOT NULL,
    city VARCHAR(20) NOT NULL
);

CREATE TABLE Doctor (
    d_no INT PRIMARY KEY,
    d_name VARCHAR(30) NOT NULL,
    specialization VARCHAR(35) NOT NULL,
    charges INT NOT NULL,
    h_no INT REFERENCES Hospital(h_no)
);

INSERT INTO Hospital VALUES
(1, 'Sahyadri', 'Pune'),
(2, 'Ruby Hall', 'Pune');

CREATE OR REPLACE FUNCTION validate_doctor_charges()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.charges < 0 THEN
        RAISE EXCEPTION 'Invalid charges (%): Doctor charges cannot be less than zero.', NEW.charges;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validate_doctor_charges
BEFORE INSERT OR UPDATE ON Doctor
FOR EACH ROW
EXECUTE FUNCTION validate_doctor_charges();

INSERT INTO Doctor VALUES
(101, 'Dr. Deshpande', 'Cardiology', 1200, 1),
(102, 'Dr. Kulkarni', 'Orthopedics', 900, 2);
