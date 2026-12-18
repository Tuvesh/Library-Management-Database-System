-- Library Management Database System
-- Task 3: Insert three sample books.
--
-- IMPORTANT:
-- Run this INSERT only once on a fresh project database.
-- Each ISBN is UNIQUE. Running it again will cause duplicate-key errors.

USE library_management_system;

INSERT INTO books (
    isbn,
    title,
    author,
    publisher,
    publication_year,
    category,
    total_copies,
    available_copies
)
VALUES
    (
        '1000',
        'First Java',
        'James Bond',
        'Pearson',
        2026,
        'Programming',
        5,
        4
    ),
    (
        '1001',
        'SQL Fundamentals',
        'Robert',
        'Pearson',
        2024,
        'Database',
        4,
        4
    ),
    (
        '1002',
        'Data Structures',
        'Mark',
        'McGraw Hill',
        2023,
        'Computer Science',
        3,
        3
    );

-- Verify all inserted book records.
SELECT *
FROM books
ORDER BY book_id;

-- Display selected columns.
SELECT
    book_id,
    isbn,
    title,
    author,
    available_copies
FROM books
ORDER BY book_id;
