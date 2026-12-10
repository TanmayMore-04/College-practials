DROP TABLE IF EXISTS Movie_Actor CASCADE;
DROP TABLE IF EXISTS Actor CASCADE;
DROP TABLE IF EXISTS Movie CASCADE;

CREATE TABLE Movie (
    m_name VARCHAR(25) PRIMARY KEY,
    release_year INT NOT NULL,
    budget NUMERIC(12, 2) NOT NULL
);

CREATE TABLE Actor (
    a_name VARCHAR(30) PRIMARY KEY,
    role VARCHAR(30) NOT NULL,
    charges NUMERIC(12, 2) NOT NULL CHECK (charges >= 0)
);

CREATE TABLE Movie_Actor (
    m_name VARCHAR(25) REFERENCES Movie(m_name),
    a_name VARCHAR(30) REFERENCES Actor(a_name),
    PRIMARY KEY (m_name, a_name)
);

CREATE OR REPLACE FUNCTION validate_movie_budget()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.budget < 100000 THEN
        RAISE EXCEPTION 'Movie "%" rejected: Budget (%) must be at least 100000.', NEW.m_name, NEW.budget;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validate_movie_budget
BEFORE INSERT ON Movie
FOR EACH ROW
EXECUTE FUNCTION validate_movie_budget();

INSERT INTO Movie VALUES ('Horizon Dawn', 2025, 2500000.00);
INSERT INTO Actor VALUES ('Vikram Sen', 'Lead', 500000.00);
INSERT INTO Movie_Actor VALUES ('Horizon Dawn', 'Vikram Sen');
