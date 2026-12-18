-- Library Management Database System
-- Task 3: Insert the first sample book.
-- Run this INSERT once. The ISBN column has a UNIQUE constraint,
-- so running the same INSERT again will produce a duplicate-key error.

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
VALUES (
    '1000',
    'First Java',
    'James Bond',
    'Pearson',
    2026,
    'Programming',
    5,
    4
);

-- Verify all book records.
SELECT * FROM books;

-- Display a smaller set of useful columns.
SELECT
    book_id,
    isbn,
    title,
    author,
    available_copies
FROM books;
