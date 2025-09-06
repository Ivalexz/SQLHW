CREATE DATABASE hw_views
GO
USE hw_views
--------------- task 1
/*
CREATE TABLE  Products
(
Id INT IDENTITY PRIMARY KEY,
ProductName NVARCHAR(50) NOT NULL,
Price MONEY NOT NULL CHECK(Price>=0)
)

GO

INSERT INTO Products(ProductName, Price)
VALUES
('Ручка', 11),
('Папка', 13),
('Зошит',14),
('Лінійка', 15),
('Альбом для малювання', 50);

SELECT UPPER(ProductName) AS UppeProductName FROM Products
SELECT LEFT(ProductName, 3) AS FirstThreeLetters FROM Products

SELECT Id, CAST(ProductName AS nvarchar) + ' (' + CAST(Price AS nvarchar) + ')' AS 'Назва (ціна)'
FROM Products
*/
--------------- task 2
/*
DECLARE @x FLOAT;
SET @x = -15.75;

SELECT
ABS(@x) AS ABS,  --робить число додатнім
CEILING(@x) AS CEILING, --заокруглює до більшого цілого
FLOOR(@x) AS FLOOR,  --заокруглює до меншого цілого
ROUND(@x, 1) AS ROUND  --заокруглює по математичному до першого знаку після коми
*/

 --------------- task 3
 /*
 DECLARE @today DATETIME;
 SET @today = GETDATE();

 SELECT 
 YEAR(@today) AS Year,
 MONTH(@today) AS Month,
 DAY(@today) AS Day,
 DATEADD(DAY, 10, @today) AS After10Days ,
 DATEDIFF(DAY, @today, '2026-06-01') AS DaysUntilSummer
 */

--------------- task 4
  /*
  CREATE TABLE Grades
  (
  Id INT IDENTITY PRIMARY KEY,
  StudentName NVARCHAR(50) NOT NULL,
  Grade INT NOT NULL CHECK (Grade BETWEEN 1 AND 100)
  )
  GO
  INSERT INTO Grades (StudentName, Grade)
  VALUES
  ('Олег', 71),
  ('Катерина', 94),
  ('Микита', 82),
  ('Олена', 98),
  ('Ірина', 63)
  GO
  SELECT StudentName, Grade,
	CASE
		WHEN Grade >= 90 THEN 'Відмінно'
		WHEN Grade BETWEEN 70 AND 89 THEN 'Добре'
		ELSE 'Потрібно підтягнутися'
	END AS TextGrade
FROM Grades
*/

--------------- task 5
/*
ALTER TABLE Products
ADD Manufacturer NVARCHAR(50);
GO
UPDATE Products SET Manufacturer = 'BIC' WHERE ProductName = 'Ручка';
UPDATE Products SET Manufacturer = 'ZiBi' WHERE ProductName = 'Зошит';
GO
SELECT ProductName, Price,
    ISNULL(Manufacturer, 'Невідомий виробник') AS Manufacturer
FROM Products
*/

--------------- task 6
SELECT 
	Id,
	StudentName, 
	Grade,
	NEWID() AS RandomOrder
FROM Grades
ORDER BY RandomOrder