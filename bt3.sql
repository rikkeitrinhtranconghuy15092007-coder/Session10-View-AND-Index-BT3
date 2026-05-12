CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Gender VARCHAR(10),
    Date_Of_Birth DATE
);

INSERT INTO Patients VALUES 
(1, 'Nguyễn Văn A', 'Nam', '1990-05-10'),
(2, 'Trần Thị B', 'Nữ', '1985-12-15'),
(3, 'Lê Văn C', 'Nam', '1992-08-20');

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS Ten_Khoa,
    COUNT(DISTINCT i.Patient_ID) AS Tong_So_Benh_Nhan,    
    SUM(i.Amount) AS Tong_Doanh_Thu                        
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View 
SET Tong_Doanh_Thu = 999999 
WHERE Ten_Khoa = 'Nội';

