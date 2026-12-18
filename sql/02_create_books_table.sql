-- Library Management Database System
-- Task 2: Create the books table.
-- Run this script after connecting to MySQL Workbench.
-- IF NOT EXISTS allows the script to be re-run without replacing an existing table.

USE library_management_system;

CREATE TABLE IF NOT EXISTS books (
    book_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    isbn VARCHAR(20) UNIQUE,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(150) NOT NULL,
    publisher VARCHAR(150),
    publication_year YEAR,
    category VARCHAR(100),
    total_copies INT UNSIGNED NOT NULL DEFAULT 0,
    available_copies INT UNSIGNED NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (book_id),

    CONSTRAINT chk_book_available_copies
        CHECK (available_copies <= total_copies)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Verify the table structure.
DESCRIBE books;

-- Verify the complete table definition and constraints.
SHOW CREATE TABLE books;
