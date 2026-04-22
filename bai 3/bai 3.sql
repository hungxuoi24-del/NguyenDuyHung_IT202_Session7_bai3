CREATE DATABASE session7_bai3;
USE session7_bai3;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (student_id, name, email) VALUES
(1, 'An', 'an@gmail.com'),
(2, 'Binh', 'binh@gmail.com'),
(3, 'Chi', 'chi@gmail.com'),
(4, 'Dung', 'dung@gmail.com'),
(5, 'Huy', 'huy@gmail.com'),
(6, 'Khanh', 'khanh@gmail.com'),
(7, 'Linh', 'linh@gmail.com'),
(8, 'Minh', 'minh@gmail.com'),
(9, 'Nam', 'nam@gmail.com'),
(10, 'Phuc', 'phuc@gmail.com');

INSERT INTO Payments (payment_id, student_id, amount, payment_date) VALUES
(1, 1, 500000, '2024-03-10'),
(2, 2, 300000, '2024-06-15'),
(3, 3, 700000, '2023-12-20'),
(4, 4, 200000, '2024-01-05'),
(5, 5, 900000, '2022-08-11'),
(6, 6, 400000, '2024-09-09');

SELECT * 
FROM Students s
INNER JOIN Payments p 
ON s.student_id = p.student_id;

SELECT s.student_id, s.name
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND p.payment_date >= '2024-01-01'
      AND p.payment_date < '2025-01-01'
);
-- NOT EXISTS = “không tìm thấy” → giữ lại