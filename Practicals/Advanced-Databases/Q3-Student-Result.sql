DROP TABLE IF EXISTS Enrollment CASCADE;
DROP TABLE IF EXISTS Course CASCADE;
DROP TABLE IF EXISTS Student CASCADE;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    marks NUMERIC(5, 2) NOT NULL CHECK (marks >= 0 AND marks <= 100)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(60) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);

CREATE TABLE Enrollment (
    student_id INT REFERENCES Student(student_id),
    course_id INT REFERENCES Course(course_id),
    semester INT NOT NULL CHECK (semester > 0),
    grade VARCHAR(5),
    PRIMARY KEY (student_id, course_id, semester)
);

INSERT INTO Student VALUES
(1, 'Tanmay More', 'Computer Applications', 84.50),
(2, 'Karan Mehta', 'Computer Applications', 42.00);

INSERT INTO Course VALUES
(201, 'Web Technology', 4),
(202, 'Advanced DBMS', 4),
(203, 'Research Methodology', 2);

INSERT INTO Enrollment VALUES
(1, 201, 1, 'A'),
(1, 202, 1, 'A'),
(1, 203, 1, 'B'),
(2, 201, 1, 'F');

CREATE OR REPLACE FUNCTION student_result(p_student_id INT)
RETURNS TEXT AS $$
DECLARE
    v_student_name Student.student_name%TYPE;
    v_avg_marks Student.marks%TYPE;
    v_course_count INT;
    v_result VARCHAR(10);
BEGIN
    SELECT s.student_name, s.marks
    INTO STRICT v_student_name, v_avg_marks
    FROM Student s
    WHERE s.student_id = p_student_id;

    SELECT COUNT(*)
    INTO v_course_count
    FROM Enrollment e
    WHERE e.student_id = p_student_id;

    IF v_avg_marks >= 50 THEN
        v_result := 'PASS';
    ELSE
        v_result := 'FAIL';
    END IF;

    RETURN FORMAT(
        'Student Name: %s | Courses Enrolled: %s | Average Marks: %s | Overall Result: %s',
        v_student_name,
        v_course_count,
        v_avg_marks,
        v_result
    );
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN FORMAT('Student with ID %s not found.', p_student_id);
END;
$$ LANGUAGE plpgsql;

SELECT student_result(1) AS result_1;
SELECT student_result(2) AS result_2;
SELECT student_result(99) AS result_missing;
