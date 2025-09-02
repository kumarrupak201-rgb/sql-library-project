CREATE DATABASE LibraryDB;
USE LibraryDB;
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(50),
    Genre VARCHAR(30),
    YearPublished INT,
    CopiesAvailable INT
);

CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    JoinDate DATE
);

CREATE TABLE Borrowing (
    BorrowID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    BorrowDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);
INSERT INTO Books VALUES
(1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1988, 3),
(2, 'Atomic Habits', 'James Clear', 'Self-help', 2018, 2),
(3, '1984', 'George Orwell', 'Dystopian', 1949, 5);

INSERT INTO Members VALUES
(1, 'Alice', 'alice@example.com', '2022-01-10'),
(2, 'Bob', 'bob@example.com', '2023-03-15'),
(3, 'Charlie', 'charlie@example.com', '2023-06-20');

INSERT INTO Borrowing VALUES
(1, 1, 1, '2023-08-01', '2023-08-15'),
(2, 2, 2, '2023-08-05', NULL),
(3, 3, 3, '2023-08-10', '2023-08-20');
SELECT m.Name, b.Title, br.BorrowDate
FROM Borrowing br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID;
