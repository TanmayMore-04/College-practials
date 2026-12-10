DROP TABLE IF EXISTS Student_Subject CASCADE;
DROP TABLE IF EXISTS Subject CASCADE;
DROP TABLE IF EXISTS Student CASCADE;

CREATE TABLE Student (
    rollno INT PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    city VARCHAR(50) NOT NULL,
    class VARCHAR(10) NOT NULL
);

CREATE TABLE Subject (
    scode VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(20) NOT NULL
);

CREATE TABLE Student_Subject (
    rollno INT REFERENCES Student(rollno),
    scode VARCHAR(10) REFERENCES Subject(scode),
    marks_scored INT NOT NULL,
    PRIMARY KEY (rollno, scode)
);

INSERT INTO Student VALUES
(1, 'Tanmay More', 'Pune', 'MSc-I'),
(2, 'Aditi Rao', 'Pune', 'MSc-I');

INSERT INTO Subject VALUES
('CS101', 'Web Technology'),
('CS102', 'Advanced DBMS');

CREATE OR REPLACE FUNCTION validate_marks_scored()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.marks_scored < 0 THEN
        RAISE EXCEPTION 'Invalid marks_scored (%): Marks cannot be less than zero.', NEW.marks_scored;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validate_marks_scored
BEFORE INSERT OR UPDATE ON Student_Subject
FOR EACH ROW
EXECUTE FUNCTION validate_marks_scored();

INSERT INTO Student_Subject VALUES
(1, 'CS101', 88),
(1, 'CS102', 92);
