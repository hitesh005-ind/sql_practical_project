-- ============================================================
-- PROJECT: SMART LIBRARY MANAGEMENT SYSTEM
-- ============================================================

CREATE DATABASE IF NOT EXISTS SmartLibraryDB;
USE SmartLibraryDB;

-- For repeatable practical execution, uncomment the next four lines
-- ONLY when you want to delete existing project tables and start fresh.
-- DROP TABLE IF EXISTS Transactions;
-- DROP TABLE IF EXISTS Books;
-- DROP TABLE IF EXISTS Members;
-- DROP TABLE IF EXISTS Authors;



CREATE TABLE IF NOT EXISTS Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE IF NOT EXISTS Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15),
    membership_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT NOT NULL,
    category VARCHAR(60) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    published_date DATE,
    price DECIMAL(10,2) NOT NULL,
    available_copies INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_book_price CHECK (price >= 0),
    CONSTRAINT chk_available_copies CHECK (available_copies >= 0),
    CONSTRAINT fk_books_authors
        FOREIGN KEY (author_id) REFERENCES Authors(author_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE NULL,
    fine_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT chk_fine_amount CHECK (fine_amount >= 0),
    CONSTRAINT fk_transactions_members
        FOREIGN KEY (member_id) REFERENCES Members(member_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_transactions_books
        FOREIGN KEY (book_id) REFERENCES Books(book_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);



INSERT INTO Authors (author_id, name, email) VALUES
(1, 'R. K. Narayan', 'rknarayan@example.com'),
(2, 'A. P. J. Abdul Kalam', 'apj@example.com'),
(3, 'J. K. Rowling', 'jkrowling@example.com'),
(4, 'Chetan Bhagat', 'chetan@example.com'),
(5, 'George Orwell', 'george@example.com');

INSERT INTO Members (member_id, name, email, phone_number, membership_date) VALUES
(1, 'Aarav Shah', 'aarav@example.com', '9876500001', DATE_SUB(CURDATE(), INTERVAL 18 MONTH)),
(2, 'Diya Patel', 'diya@example.com', '9876500002', DATE_SUB(CURDATE(), INTERVAL 30 MONTH)),
(3, 'Rohan Mehta', 'rohan@example.com', '9876500003', DATE_SUB(CURDATE(), INTERVAL 10 MONTH)),
(4, 'Mira Joshi', 'mira@example.com', '9876500004', DATE_SUB(CURDATE(), INTERVAL 6 MONTH)),
(5, 'Kabir Desai', 'kabir@example.com', '9876500005', DATE_SUB(CURDATE(), INTERVAL 3 MONTH)),
(6, 'Anaya Shah', 'anaya@example.com', '9876500006', DATE_SUB(CURDATE(), INTERVAL 2 MONTH));

INSERT INTO Books
(book_id, title, author_id, category, isbn, published_date, price, available_copies)
VALUES
(1, 'The Guide', 1, 'Fiction', 'ISBN000001', '1958-01-01', 350.00, 4),
(2, 'Wings of Fire', 2, 'Biography', 'ISBN000002', '1999-01-01', 450.00, 3),
(3, 'Harry Potter', 3, 'Fantasy', 'ISBN000003', '1997-06-26', 650.00, 2),
(4, 'Five Point Someone', 4, 'Fiction', 'ISBN000004', '2004-05-01', 299.00, 5),
(5, 'Animal Farm', 5, 'Science', 'ISBN000005', '1945-08-17', 250.00, 6),
(6, 'The Silent Patient', 5, 'Thriller', 'ISBN000006', '2019-02-05', 520.00, 2),
(7, 'A Brief History of Time', 2, 'Science', 'ISBN000007', '1988-04-01', 480.00, 3),
(8, 'New Horizons', 1, 'Education', 'ISBN000008', '2022-03-15', 399.00, 4),
(9, 'Modern India', 4, 'History', 'ISBN000009', '2018-07-10', 550.00, 1),
(10, 'Learning SQL', 5, 'Education', 'ISBN000010', '2021-09-20', 700.00, 5);

-- Use recent relative dates so six-month and three-month queries
-- return meaningful results whenever the script is executed.
INSERT INTO Transactions
(transaction_id, member_id, book_id, borrow_date, return_date, fine_amount)
VALUES
(1, 1, 1, DATE_SUB(CURDATE(), INTERVAL 20 DAY), DATE_SUB(CURDATE(), INTERVAL 10 DAY), 0.00),
(2, 1, 2, DATE_SUB(CURDATE(), INTERVAL 12 DAY), NULL, 0.00),
(3, 2, 3, DATE_SUB(CURDATE(), INTERVAL 40 DAY), DATE_SUB(CURDATE(), INTERVAL 20 DAY), 20.00),
(4, 2, 4, DATE_SUB(CURDATE(), INTERVAL 2 MONTH), NULL, 0.00),
(5, 3, 1, DATE_SUB(CURDATE(), INTERVAL 3 MONTH), DATE_SUB(CURDATE(), INTERVAL 2 MONTH), 0.00),
(6, 3, 5, DATE_SUB(CURDATE(), INTERVAL 1 MONTH), DATE_SUB(CURDATE(), INTERVAL 20 DAY), 15.00),
(7, 4, 2, DATE_SUB(CURDATE(), INTERVAL 4 MONTH), NULL, 0.00),
(8, 4, 3, DATE_SUB(CURDATE(), INTERVAL 2 MONTH), DATE_SUB(CURDATE(), INTERVAL 1 MONTH), 0.00),
(9, 5, 6, DATE_SUB(CURDATE(), INTERVAL 10 DAY), NULL, 0.00),
(10, 1, 1, DATE_SUB(CURDATE(), INTERVAL 5 MONTH), DATE_SUB(CURDATE(), INTERVAL 4 MONTH), 10.00),
(11, 2, 2, DATE_SUB(CURDATE(), INTERVAL 6 MONTH), DATE_SUB(CURDATE(), INTERVAL 5 MONTH), 0.00),
(12, 3, 1, DATE_SUB(CURDATE(), INTERVAL 7 MONTH), DATE_SUB(CURDATE(), INTERVAL 6 MONTH), 0.00);




INSERT INTO Authors (name, email)
VALUES ('Test Author', 'testauthor@example.com');

INSERT INTO Members (name, email, phone_number, membership_date)
VALUES ('Test Member', 'testmember@example.com', '9876500099', CURDATE());

-- Use an existing author_id (1) for the example book.
INSERT INTO Books (title, author_id, category, isbn, published_date, price, available_copies)
VALUES ('SQL Practical Guide', 1, 'Education', 'ISBNTEST001', '2024-01-01', 399.00, 3);

SELECT * FROM Books;
SELECT * FROM Members;


UPDATE Books
SET price = 425.00, available_copies = 4
WHERE book_id = 10;

-- DELETE: Example deletion of a member only when no transaction
-- refers to that member. Foreign-key rules protect referenced members.
-- DELETE FROM Members
-- WHERE member_id = 6
--   AND NOT EXISTS (
--       SELECT 1 FROM Transactions
--       WHERE Transactions.member_id = Members.member_id
--   );

-- Update availability when a book is borrowed.
-- (Example shown as a separate practical query.)
UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 10 AND available_copies > 0;

-- Return a book: increase available copies.
UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 10;



-- Books published after 2015.
SELECT * FROM Books
WHERE published_date > '2015-12-31';

-- Top 5 most expensive books.
SELECT * FROM Books
ORDER BY price DESC
LIMIT 5;

-- Members who joined before 2022.
SELECT * FROM Members
WHERE membership_date < '2022-01-01';

-- HAVING example: categories containing more than one book.
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
HAVING COUNT(*) > 1;



-- Books in Science category and price below 500.
SELECT * FROM Books
WHERE category = 'Science' AND price < 500;

-- Books that are NOT available for borrowing.
-- In this schema, available_copies = 0 means unavailable.
SELECT * FROM Books
WHERE NOT (available_copies > 0);

-- Members who joined after 2020 OR have borrowed more than 3 books.
SELECT m.member_id, m.name, m.membership_date,
       COUNT(t.transaction_id) AS books_borrowed
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name, m.membership_date
HAVING m.membership_date >= '2021-01-01'
    OR COUNT(t.transaction_id) > 3;



-- Books sorted alphabetically by title.
SELECT * FROM Books
ORDER BY title ASC;

-- Number of books borrowed by each member.
SELECT m.member_id, m.name,
       COUNT(t.transaction_id) AS total_borrowed
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name
ORDER BY total_borrowed DESC;

-- Group books by category and show total count.
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
ORDER BY total_books DESC;



-- Total number of books in each category.
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;

-- Average price of books in the library.
SELECT AVG(price) AS average_book_price
FROM Books;

-- Most borrowed book.
SELECT b.book_id, b.title, COUNT(t.transaction_id) AS borrow_count
FROM Books b
LEFT JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;

-- Total fines collected.
SELECT SUM(fine_amount) AS total_fines
FROM Transactions;

-- Other aggregate examples.
SELECT MAX(price) AS highest_price,
       MIN(price) AS lowest_price,
       COUNT(*) AS total_book_titles
FROM Books;


-- Primary keys are defined in CREATE TABLE statements.
-- Foreign keys connect Books to Authors, and Transactions to
-- Members and Books. Use this query to inspect relationships.
SHOW CREATE TABLE Books;
SHOW CREATE TABLE Transactions;



-- INNER JOIN: Books with their author names.
SELECT b.title, a.name AS author_name
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id;

-- LEFT JOIN: All members, including members with no borrowing record.
SELECT m.member_id, m.name, t.transaction_id, t.book_id, t.borrow_date
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id;

-- RIGHT JOIN: All books, including books that have never been borrowed.
SELECT b.book_id, b.title, t.transaction_id, t.borrow_date
FROM Transactions t
RIGHT JOIN Books b ON t.book_id = b.book_id;

-- FULL OUTER JOIN: MySQL does not directly support FULL OUTER JOIN.
-- Use LEFT JOIN UNION RIGHT JOIN to get the equivalent result.
SELECT m.member_id, m.name, t.transaction_id, t.book_id
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
UNION
SELECT m.member_id, m.name, t.transaction_id, t.book_id
FROM Members m
RIGHT JOIN Transactions t ON m.member_id = t.member_id;



-- Books borrowed by members who registered after 2022.
SELECT *
FROM Books
WHERE book_id IN (
    SELECT book_id
    FROM Transactions
    WHERE member_id IN (
        SELECT member_id
        FROM Members
        WHERE membership_date >= '2023-01-01'
    )
);

-- Most borrowed book using a subquery.
SELECT b.book_id, b.title
FROM Books b
WHERE b.book_id = (
    SELECT t.book_id
    FROM Transactions t
    GROUP BY t.book_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- Members who have never borrowed a book.
SELECT *
FROM Members m
WHERE NOT EXISTS (
    SELECT 1
    FROM Transactions t
    WHERE t.member_id = m.member_id
);



-- Extract publication year and count books by publication year.
SELECT YEAR(published_date) AS publication_year,
       COUNT(*) AS total_books
FROM Books
WHERE published_date IS NOT NULL
GROUP BY YEAR(published_date)
ORDER BY publication_year;

-- Calculate days between borrow_date and return_date.
SELECT transaction_id, borrow_date, return_date,
       DATEDIFF(return_date, borrow_date) AS days_borrowed
FROM Transactions
WHERE return_date IS NOT NULL;

-- Calculate late-return fines.
-- ASSUMPTION: Since the supplied schema has no due_date column,
-- the standard loan period is treated as 14 days.
-- Fine rate used for this practical example: Rs. 5 per late day.
SELECT transaction_id, borrow_date, return_date,
       GREATEST(DATEDIFF(return_date, DATE_ADD(borrow_date, INTERVAL 14 DAY)), 0)
           AS late_days,
       GREATEST(DATEDIFF(return_date, DATE_ADD(borrow_date, INTERVAL 14 DAY)), 0) * 5
           AS calculated_fine
FROM Transactions
WHERE return_date IS NOT NULL;

-- Format borrow_date as DD-MM-YYYY.
SELECT transaction_id,
       DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_borrow_date
FROM Transactions;



-- Convert all book titles to uppercase.
SELECT UPPER(title) AS uppercase_title
FROM Books;

-- Trim whitespace from author names.
SELECT TRIM(name) AS cleaned_author_name
FROM Authors;

-- Replace missing email values with 'Not Provided'.
SELECT author_id, name,
       COALESCE(NULLIF(TRIM(email), ''), 'Not Provided') AS email
FROM Authors;



-- Rank books based on number of times they have been borrowed.
SELECT b.book_id, b.title,
       COUNT(t.transaction_id) AS borrow_count,
       RANK() OVER (ORDER BY COUNT(t.transaction_id) DESC) AS book_rank
FROM Books b
LEFT JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title;

-- Cumulative number of books borrowed per member.
SELECT member_id, transaction_id, borrow_date,
       COUNT(*) OVER (
           PARTITION BY member_id
           ORDER BY borrow_date, transaction_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS cumulative_borrow_count
FROM Transactions;

-- Monthly borrowing count and moving average for the last 3 months.
WITH monthly_borrows AS (
    SELECT DATE_FORMAT(borrow_date, '%Y-%m-01') AS borrow_month,
           COUNT(*) AS books_borrowed
    FROM Transactions
    GROUP BY DATE_FORMAT(borrow_date, '%Y-%m-01')
)
SELECT borrow_month, books_borrowed,
       AVG(books_borrowed) OVER (
           ORDER BY borrow_month
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS moving_average_3_months
FROM monthly_borrows
ORDER BY borrow_month;



-- Assign Active/Inactive membership status.
-- Active means the member borrowed a book in the last 6 months.
SELECT m.member_id, m.name,
       CASE
           WHEN EXISTS (
               SELECT 1
               FROM Transactions t
               WHERE t.member_id = m.member_id
                 AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
           ) THEN 'Active'
           ELSE 'Inactive'
       END AS Membership_Status
FROM Members m;

-- Categorize books by publication year.
SELECT book_id, title, published_date,
       CASE
           WHEN published_date > '2020-12-31' THEN 'New Arrival'
           WHEN published_date < '2000-01-01' THEN 'Classic'
           ELSE 'Regular'
       END AS book_category
FROM Books;



-- Preview the members who match the deletion condition first.
SELECT m.*
FROM Members m
WHERE NOT EXISTS (
    SELECT 1
    FROM Transactions t
    WHERE t.member_id = m.member_id
      AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

-- Execute only when you intentionally want to delete those members.
-- The FK constraint prevents deleting a member who still has
-- transaction records. Resolve/archive those transactions first.
-- DELETE FROM Members
-- WHERE NOT EXISTS (
--     SELECT 1
--     FROM Transactions t
--     WHERE t.member_id = Members.member_id
--       AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
-- );



SELECT * FROM Authors;
SELECT * FROM Members;
SELECT * FROM Books;
SELECT * FROM Transactions;

