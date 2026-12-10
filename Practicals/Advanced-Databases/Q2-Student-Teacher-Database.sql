DROP TABLE IF EXISTS Teacher_Subject CASCADE;
DROP TABLE IF EXISTS Subject CASCADE;
DROP TABLE IF EXISTS Teacher CASCADE;

CREATE TABLE Teacher (
    t_no INT PRIMARY KEY,
    t_name VARCHAR(20) NOT NULL,
    age INT NOT NULL CHECK (age > 20),
    yr_experience INT NOT NULL CHECK (yr_experience >= 0)
);

CREATE TABLE Subject (
    s_no INT PRIMARY KEY,
    s_name VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Teacher_Subject (
    t_no INT REFERENCES Teacher(t_no),
    s_no INT REFERENCES Subject(s_no),
    PRIMARY KEY (t_no, s_no)
);

INSERT INTO Teacher VALUES
(1, 'Prof. Patil', 38, 12),
(2, 'Prof. Kulkarni', 42, 15),
(3, 'Prof. Joshi', 33, 7);

INSERT INTO Subject VALUES
(101, 'Web Tech'),
(102, 'DBMS'),
(103, 'Java');

INSERT INTO Teacher_Subject VALUES
(1, 101),
(2, 101),
(2, 102),
(3, 103);

CREATE OR REPLACE FUNCTION display_teachers_by_subject(p_subject_name VARCHAR)
RETURNS VOID AS $$
DECLARE
    teacher_cur CURSOR (c_subject VARCHAR) FOR
        SELECT t.t_name
        FROM Teacher t
        JOIN Teacher_Subject ts ON t.t_no = ts.t_no
        JOIN Subject s ON ts.s_no = s.s_no
        WHERE LOWER(s.s_name) = LOWER(c_subject)
        ORDER BY t.t_no;
    v_teacher_name Teacher.t_name%TYPE;
    v_found BOOLEAN := FALSE;
BEGIN
    OPEN teacher_cur(p_subject_name);
    LOOP
        FETCH teacher_cur INTO v_teacher_name;
        EXIT WHEN NOT FOUND;
        v_found := TRUE;
        RAISE NOTICE 'Subject: % | Teacher: %', p_subject_name, v_teacher_name;
    END LOOP;
    CLOSE teacher_cur;

    IF NOT v_found THEN
        RAISE NOTICE 'No teachers found for subject: %', p_subject_name;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT display_teachers_by_subject('Web Tech');
SELECT display_teachers_by_subject('DBMS');
