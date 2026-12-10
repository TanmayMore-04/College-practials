DROP TABLE IF EXISTS Person CASCADE;
DROP TABLE IF EXISTS Area CASCADE;

CREATE TABLE Area (
    aid INT PRIMARY KEY,
    aname VARCHAR(20) NOT NULL,
    area_type VARCHAR(5) NOT NULL CHECK (area_type IN ('urban', 'rural'))
);

CREATE TABLE Person (
    pno INT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    birthdate DATE NOT NULL,
    income NUMERIC(10, 2) NOT NULL CHECK (income >= 0),
    aid INT REFERENCES Area(aid)
);

INSERT INTO Area VALUES
(1, 'Shivajinagar', 'urban'),
(2, 'Kothrud', 'urban'),
(3, 'Mulshi', 'rural');

INSERT INTO Person VALUES
(101, 'Amit Joshi', '1998-05-14', 55000.00, 1),
(102, 'Meera Kale', '2000-09-22', 42000.00, 3),
(103, 'Sagar Kulkarni', '1995-12-03', 78000.00, 2),
(104, 'Pooja Shinde', '1999-02-18', 31000.00, 3);

CREATE OR REPLACE FUNCTION display_urban_persons()
RETURNS VOID AS $$
DECLARE
    urban_cur CURSOR FOR
        SELECT p.name, a.aname
        FROM Person p
        JOIN Area a ON p.aid = a.aid
        WHERE LOWER(a.area_type) = 'urban'
        ORDER BY p.pno;
    v_rec RECORD;
BEGIN
    OPEN urban_cur;
    LOOP
        FETCH urban_cur INTO v_rec;
        EXIT WHEN NOT FOUND;
        RAISE NOTICE 'Person living in urban area (%): %', v_rec.aname, v_rec.name;
    END LOOP;
    CLOSE urban_cur;
END;
$$ LANGUAGE plpgsql;

SELECT display_urban_persons();
