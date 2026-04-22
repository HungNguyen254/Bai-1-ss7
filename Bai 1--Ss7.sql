-- do trong code dang su dung price = nen chi chap nhan 1 giang vien co 1 khoa hoc nhung giang vien lai co nhieu khoa hoc nen => code loi
-- sua lai
create table Courses(
	id int primary key,
    title varchar(255),
    price decimal(10,2),
    instructor_id int
);
INSERT INTO Courses (id, title, price, instructor_id) VALUES
(1, 'SQL Cơ bản', 100, 5),
(2, 'SQL Nâng cao', 200, 5),
(3, 'Python cơ bản', 150, 3),
(4, 'Data Analysis', 200, 4),
(5, 'Machine Learning', 300, 6),
(6, 'Excel cho dân văn phòng', 100, 2),
(7, 'Power BI', 250, 3);
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);
