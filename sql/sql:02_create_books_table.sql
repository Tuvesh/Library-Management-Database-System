USE library_management_system;
SELECT DATABASE();
CREATE TABLE books (

    book_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) UNIQUE,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(150) NOT NULL,
    publisher VARCHAR(150),
    publication_year YEAR,
    category VARCHAR(100),
    total_copies INT UNSIGNED NOT NULL DEFAULT 0,
    available_copies INT UNSIGNED NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk__book_available_copies
    CHECK (available_copies <= total_copies)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DESCRIBE books;
SHOW CREATE TABLE books;


