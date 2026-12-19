-- Library Management Database System
-- Task 4: Retrieve, select, filter, sort, and limit book records.
-- Run these queries after connecting to MySQL Workbench.

USE library_management_system;

-- 1. Show all books, ordered by their generated IDs.
SELECT *
FROM books
ORDER BY book_id;

-- 2. Show only books in the Programming category.
SELECT *
FROM books
WHERE category = 'Programming';

-- 3. Select only the required columns.
SELECT
    title,
    author,
    available_copies
FROM books;

-- 4. Show books that have at least one available copy.
SELECT
    title,
    author,
    available_copies
FROM books
WHERE available_copies > 0;

-- 5. Show books with four or more total copies.
SELECT
    title,
    author,
    total_copies
FROM books
WHERE total_copies >= 4;

-- 6. AND: both conditions must be true.
SELECT
    title,
    category,
    total_copies
FROM books
WHERE category = 'Programming'
  AND total_copies >= 4;

-- 7. OR: at least one condition must be true.
SELECT
    title,
    category,
    available_copies
FROM books
WHERE category = 'Programming'
   OR available_copies = 3;

-- 8. Database category AND at least three available copies.
SELECT
    title,
    author,
    available_copies
FROM books
WHERE category = 'Database'
  AND available_copies >= 3;

-- 9. Publication year: oldest to newest.
SELECT
    title,
    publication_year
FROM books
ORDER BY publication_year ASC;

-- 10. Publication year: newest to oldest.
SELECT
    title,
    publication_year
FROM books
ORDER BY publication_year DESC;

-- 11. Sort books from the highest total copies to the lowest.
SELECT
    title,
    author,
    total_copies
FROM books
ORDER BY total_copies DESC;

-- 12. Return the two most recently published books.
SELECT
    title,
    publication_year
FROM books
ORDER BY publication_year DESC, book_id DESC
LIMIT 2;

-- 13. Return the two most recently added book records.
-- created_at records when the row was inserted; book_id breaks timestamp ties.
SELECT
    book_id,
    title,
    created_at
FROM books
ORDER BY created_at DESC, book_id DESC
LIMIT 2;
