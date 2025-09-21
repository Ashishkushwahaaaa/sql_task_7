-- Migration Script

INSERT INTO new_db.publishers (publisher_name)
SELECT DISTINCT publisher_name
FROM legacy_db.legacy_library;

INSERT INTO new_db.authors (author_name)
SELECT DISTINCT author_name
FROM legacy_db.legacy_library;

INSERT INTO new_db.students (student_name, gender)
SELECT DISTINCT student_name,
       CASE 
         WHEN gender = 'M' THEN 'Male'
         WHEN gender = 'F' THEN 'Female'
         ELSE 'Other'
       END
FROM legacy_db.legacy_library;

INSERT INTO new_db.books (title, publisher_id)
SELECT DISTINCT l.book_title, p.publisher_id
FROM legacy_db.legacy_library l
JOIN new_db.publishers p ON l.publisher_name = p.publisher_name;

INSERT INTO new_db.book_authors (book_id, author_id)
SELECT DISTINCT b.book_id, a.author_id
FROM legacy_db.legacy_library l
JOIN new_db.books b ON l.book_title = b.title
JOIN new_db.authors a ON l.author_name = a.author_name;

INSERT INTO new_db.loans (student_id, book_id, loan_date, return_date)
SELECT s.student_id, b.book_id,
       CAST(l.loan_date AS DATE),
       CAST(l.return_date AS DATE)
FROM legacy_db.legacy_library l
JOIN new_db.students s ON l.student_name = s.student_name
JOIN new_db.books b ON l.book_title = b.title;


-- VERIFICATION QUERIES

-- Legacy distinct publishers vs new publishers
SELECT COUNT(DISTINCT publisher_name) FROM legacy_db.legacy_library;
SELECT COUNT(*) FROM new_db.publishers;

-- Legacy distinct authors vs new authors
SELECT COUNT(DISTINCT author_name) FROM legacy_db.legacy_library;
SELECT COUNT(*) FROM new_db.authors;

-- Legacy distinct students vs new students
SELECT COUNT(DISTINCT student_name) FROM legacy_db.legacy_library;
SELECT COUNT(*) FROM new_db.students;

-- Legacy total rows vs loans migrated
SELECT COUNT(*) FROM legacy_db.legacy_library;
SELECT COUNT(*) FROM new_db.loans;


-- Any missing publisher?
SELECT * FROM new_db.books WHERE publisher_id IS NULL;

-- Any loan without valid student/book?
SELECT * FROM new_db.loans l
LEFT JOIN new_db.students s ON l.student_id = s.student_id
LEFT JOIN new_db.books b ON l.book_id = b.book_id
WHERE s.student_id IS NULL OR b.book_id IS NULL;

