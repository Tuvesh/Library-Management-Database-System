-- Library Management Database System
-- Task 4: Retrieve, select, and filter book records.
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

-- 8. Practice exercise: Database category AND at least three available copies.
-- Expected matching book in the current sample data: SQL Fundamentals.
SELECT
    title,
    author,
    available_copies
FROM books
WHERE category = 'Database'
  AND available_copies >= 3;
