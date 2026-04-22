
CREATE DATABASE DigitalLibrary;

use DigitalLibrary;

CREATE TABLE Books (
	Book_ID INT PRIMARY KEY,
    Book_Name VARCHAR(50) NOT NULL,
    Book_Author VARCHAR(50) NOT NULL,
    Book_Quantity INT DEFAULT 1,
    Book_Genre VARCHAR(30),
    Book_Price DECIMAL(10,2)
);

CREATE TABLE Students (
	Student_RollNo INT PRIMARY KEY,
    Student_Name VARCHAR(30) NOT NULL,
    Student_Branch VARCHAR(20),
    Student_Email VARCHAR(30) UNIQUE
);

CREATE TABLE IssuedBooks (
	Issue_ID INT AUTO_INCREMENT PRIMARY KEY,
	Book_ID INT,
    Student_RollNo INT,
	IssueDate Date NOT NULL,
	ReturnDate Date,
    
    FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID),
    FOREIGN KEY (Student_RollNo) REFERENCES Students(Student_RollNo)
);

INSERT INTO Books (Book_ID, Book_Name, Book_Author, Book_Quantity, Book_Genre, Book_Price) VALUES
(1102,'Java Basics', 'James Gosling', 10, 'Programming', 450.00),
(1118, 'Python Crash Course', 'Eric Matthes', 8, 'Programming', 550.00),
(1170, 'Clean Code', 'Robert C Martin', 6, 'Programming', 650.00),
(1159,'The Kite Runner', 'Khaled Hosseini', 10, 'Fiction', 350.00),
(1130,'Harry Potter', 'J.K. Rowling', 15, 'Fantasy', 500.00),
(1131,'The Hobbit', 'J.R.R. Tolkien', 10, 'Fantasy', 450.00),
(1145, 'Sherlock Holmes', 'Arthur Conan Doyle', 9, 'Mystery', 400.00),
(1190, 'The Da Vinci Code', 'Dan Brown', 11, 'Thriller', 480.00);

INSERT INTO Students (Student_RollNo, Student_Name, Student_Branch, Student_Email) VALUES
(101, 'Santhosh', 'CSE', 'santhosh@gmail.com'),
(102, 'Ravi', 'ECE', 'ravi@gmail.com'),
(103, 'Anjali', 'CSE', 'anjali@gmail.com'),
(104, 'Kiran kumar', 'EEE', 'kiran@gmail.com'),
(105, 'Sneha', 'IT', 'sneha@gmail.com'),
(106, 'Arjun', 'CSE', 'arjun@gmail.com'),
(107, 'Divya', 'ECE', 'divya@gmail.com'),
(108, 'Rahul', 'MECH', 'rahul@gmail.com');

INSERT INTO IssuedBooks (Book_ID, Student_RollNo, IssueDate, ReturnDate) VALUES
(1102, 101, '2026-04-01', '2026-04-14'),
(1118, 102, '2024-12-03', NULL),
(1170, 103, '2026-03-05', '2026-04-12'),
(1159, 104, '2026-02-07', NULL),
(1130, 105, '2023-01-28', NULL),
(1131, 106, '2025-04-10', '2025-06-18'),
(1145, 107, '2026-04-18', NULL),
(1190, 108, '2022-10-15', NULL);

select * from Books;
select * from Students;
select * from IssuedBooks;

-- 1)Overdue Logic
SELECT * FROM Students
LEFT JOIN IssuedBooks 
on Students.Student_RollNo = IssuedBooks.Student_RollNo
where DATEDIFF(CURDATE(),IssuedBooks.IssueDate) > 14 AND ReturnDate is NULL;

-- 2)Popular Books
SELECT b.Book_Genre, COUNT(*) AS Total_Borrowed
FROM IssuedBooks i
JOIN Books b 
ON i.Book_ID = b.Book_ID
GROUP BY b.Book_Genre
ORDER BY Total_Borrowed DESC;

-- 3)Data Clean
ALTER TABLE Students
ADD Student_Status VARCHAR(20) DEFAULT 'Active';

SET SQL_SAFE_UPDATES = 0;

Update Students s
LEFT JOIN IssuedBooks i
ON s.Student_RollNo = i.Student_RollNo
AND i.IssueDate >= CURDATE() - INTERVAL 3 YEAR
SET s.Student_Status = 'Inactive'
WHERE i.Student_RollNo is NULL;

SET SQL_SAFE_UPDATES = 1;
