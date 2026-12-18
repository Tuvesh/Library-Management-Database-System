-- Library Management Database System
-- Task 4: Retrieve and filter book records.
-- Run these queries after connecting to MySQL Workbench.

USE library_management_system;

-- Show all books, ordered by their generated IDs.
SELECT *
FROM books
ORDER BY book_id;

-- Show only books in the Programming category.
SELECT *
FROM books
WHERE category = 'Programming';
