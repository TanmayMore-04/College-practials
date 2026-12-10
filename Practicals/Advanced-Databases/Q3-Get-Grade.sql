CREATE OR REPLACE FUNCTION get_grade(p_marks NUMERIC)
RETURNS VARCHAR AS $$
BEGIN
    IF p_marks < 0 OR p_marks > 100 THEN
        RAISE EXCEPTION 'Invalid marks: %. Marks must be between 0 and 100.', p_marks;
    END IF;

    IF p_marks >= 90 THEN
        RETURN 'A';
    ELSIF p_marks >= 75 THEN
        RETURN 'B';
    ELSIF p_marks >= 60 THEN
        RETURN 'C';
    ELSIF p_marks >= 50 THEN
        RETURN 'D';
    ELSE
        RETURN 'F';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT get_grade(95) AS grade_95,
       get_grade(82) AS grade_82,
       get_grade(67) AS grade_67,
       get_grade(54) AS grade_54,
       get_grade(38) AS grade_38;
