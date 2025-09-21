CREATE DATABASE legacy_db;
USE legacy_db;

CREATE TABLE legacy_library (
    book_title VARCHAR(255),
    author_name VARCHAR(255),
    publisher_name VARCHAR(255),
    student_name VARCHAR(255),
    gender CHAR(1),                  -- 'M' / 'F'
    loan_date VARCHAR(20),           -- stored as text
    return_date VARCHAR(20)          -- stored as text
);

-- Sample legacy data
INSERT INTO legacy_library VALUES
('Database Systems', 'Elmasri', 'Pearson', 'Ashish', 'M', '2025-08-01', '2025-08-15'),
('Database Systems', 'Elmasri', 'Pearson', 'Priya', 'F', '2025-08-02', '2025-08-16'),
('Operating Systems', 'Galvin', 'Wiley', 'Rahul', 'M', '2025-08-05', '2025-08-20'),
('AI Basics', 'Russell', 'Pearson', 'Sneha', 'F', '2025-08-06', '2025-08-18'),
('AI Basics', 'Russell', 'Pearson', 'Ashish', 'M', '2025-08-07', '2025-08-21');


SELECT * FROM legacy_library;