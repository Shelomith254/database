mysql> DROP DATABASE IF EXISTS LibraryDB;
Query OK, 4 rows affected (0.14 sec)

mysql> CREATE DATABASE LibraryDB;
Query OK, 1 row affected (0.01 sec)

mysql> USE LibraryDB;
Database changed
mysql> CREATE TABLE Authors (
    ->     AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    ->     FirstName VARCHAR(50) NOT NULL,
    ->     LastName VARCHAR(50) NOT NULL
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> CREATE TABLE Books (
    ->     BookID INT AUTO_INCREMENT PRIMARY KEY,
    ->     Title VARCHAR(100) NOT NULL,
    ->     ISBN VARCHAR(20) UNIQUE NOT NULL,
    ->     PublishedYear SMALLINT
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql> CREATE TABLE BookAuthors (
    ->     BookID INT NOT NULL,
    ->     AuthorID INT NOT NULL,
    ->     PRIMARY KEY (BookID, AuthorID),
    ->     FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    ->     FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE CASCADE 
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> CREATE TABLE Members (
    ->     MemberID INT AUTO_INCREMENT PRIMARY KEY,
    ->     FirstName VARCHAR(50) NOT NULL,
    ->     LastName VARCHAR(50) NOT NULL,
    ->     Email VARCHAR(100) UNIQUE NOT NULL,
    ->     JoinDate DATE NOT NULL
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql> CREATE TABLE BorrowRecords (
    ->     BorrowID INT AUTO_INCREMENT PRIMARY KEY,
    ->     BookID INT NOT NULL,
    ->     MemberID INT NOT NULL,
    ->     BorrowDate DATE NOT NULL,
    ->     ReturnDate DATE,
    ->     FOREIGN KEY (BookID) REFERENCES Books(BookID),
    ->     FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
    -> );
Query OK, 0 rows affected (0.09 sec)

mysql> INSERT INTO Authors (FirstName, LastName) VALUES
    -> ('Jane', 'Austen'),
    -> ('Mark', 'Twain'),
    -> ('George', 'Orwell');
Query OK, 3 rows affected (0.02 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO Books (Title, ISBN, PublishedYear) VALUES
    -> ('Pride and Prejudice', '1111111111', 1813),
    -> ('Adventures of Huckleberry Finn', '2222222222', 1884),
    -> ('1984', '3333333333', 1949);
Query OK, 3 rows affected (0.01 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO BookAuthors (BookID, AuthorID) VALUES
    -> (1, 1),
    -> (2, 2),
    -> (3, 3);
Query OK, 3 rows affected (0.02 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO Members (FirstName, LastName, Email, JoinDate) VALUES
    -> ('Alice', 'Wang', 'alice@example.com', '2025-01-01'),
    -> ('Bob', 'Kim', 'bob@example.com', '2025-02-01');
Query OK, 2 rows affected (0.01 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> INSERT INTO BorrowRecords (BookID, MemberID, BorrowDate, ReturnDate) VALUES
    -> (1, 1, '2025-09-01', '2025-09-10'),
    -> (2, 2, '2025-09-05', NULL);
Query OK, 2 rows affected (0.01 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> 
