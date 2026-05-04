-- PHẦN 1: TẠO CSDL VÀ CÁC BẢNG 
CREATE DATABASE IF NOT EXISTS studentsList;
USE studentsList;

CREATE TABLE Majors (
    major_id VARCHAR(5) PRIMARY KEY NOT NULL,
    major_name VARCHAR(150) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL,
    duration_years INT NOT NULL,
    tuition_fee DECIMAL(15,2) NOT NULL,
    statuslist VARCHAR(20) NOT NULL
);

CREATE TABLE Candidates (
    candidate_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    hometown VARCHAR(100) NOT NULL
);

CREATE TABLE Applications (
    app_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    candidate_id VARCHAR(5) NOT NULL,
    major_id VARCHAR(5) NOT NULL,
    apply_date DATE NOT NULL,
    priority_score DECIMAL(4,2),
    FOREIGN KEY (candidate_id) REFERENCES Candidates (candidate_id),
    FOREIGN KEY (major_id) REFERENCES Majors (major_id)
);

CREATE TABLE Admissions (
    admission_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    app_id INT NOT NULL,
    total_score DECIMAL(4,2) NOT NULL,
    result VARCHAR(50) NOT NULL,
    FOREIGN KEY (app_id) REFERENCES Applications (app_id)
);

-- Câu 1
ALTER TABLE Majors 
MODIFY tuition_fee DECIMAL(15,2) CHECK (tuition_fee > 0);

-- Câu 2
ALTER TABLE Majors 
ALTER COLUMN statuslist SET DEFAULT 'Active';

-- Câu 3
ALTER TABLE Candidates 
ADD COLUMN birth_year INT;

-- PHẦN 2: CHÈN DỮ LIỆU VÀ THAO TÁC

INSERT INTO Majors (major_id, major_name, department, duration_years, tuition_fee, statuslist) VALUES
('M01', 'Công nghệ thông tin', 'CNTT', 4, 30000000.00, 'Active'), 
('M02', 'Quản trị kinh doanh', 'Kinh tế', 4, 25000000.00, 'Active'), 
('M03', 'Ngôn ngữ Anh', 'Ngoại ngữ', 4, 22000000.00, 'Full'), 
('M04', 'Kỹ thuật ô tô', 'Cơ khí', 5, 28000000.00, 'Active'), 
('M05', 'Trí tuệ nhân tạo', 'CNTT', 4, 45000000.00, 'Active');

INSERT INTO Candidates (candidate_id, full_name, email, phone, hometown, birth_year) VALUES
('C01', 'Nguyễn Phan Anh', 'anh.np@gmail.com', '0912345678', 'Hà Nội', 2006), 
('C02', 'Trần Thị Mai', 'mai.tt@gmail.com', '0987654321', 'Đà Nẵng', 2006), 
('C03', 'Nguyễn Minh Khôi', 'khoi.nm@gmail.com', '0944556677', 'Hải Phòng', 2005), 
('C04', 'Lê Bảo Châu', 'chau.lb@gmail.com', '0966112233', 'TP HCM', 2006), 
('C05', 'Ngô Quang Đăng', 'dang.nq@gmail.com', '0977889900', 'Cần Thơ', 2006);

INSERT INTO Applications (candidate_id, major_id, apply_date, priority_score) VALUES
('C01', 'M01', '2025-11-10', 0.50), 
('C03', 'M05', '2025-11-12', 0.00), 
('C05', 'M01', '2025-11-15', 1.00), 
('C02', 'M02', '2025-12-01', 0.00), 
('C01', 'M05', '2025-12-05', 0.50), 
('C04', 'M03', '2025-12-10', 0.00);

INSERT INTO Admissions (app_id, total_score, result) VALUES
(1, 27.50, 'Admitted'), 
(2, 24.00, 'Pending'), 
(3, 29.00, 'Admitted');

-- Câu 1
UPDATE Candidates 
SET hometown = 'Quảng Nam' 
WHERE candidate_id = 'C02';
SELECT candidate_id,full_name,email,phone,hometown
FROM Candidates;

-- Câu 2
UPDATE Majors 
SET tuition_fee = tuition_fee * 0.9 
WHERE department = 'Ngoại ngữ';

-- Câu 3 
DELETE FROM Admissions 
WHERE result = 'Rejected';

-- Câu 4
UPDATE Majors 
SET statuslist = 'Full' 
WHERE tuition_fee > 40000000;

-- Câu 5
UPDATE Applications 
SET priority_score = 0 
WHERE apply_date LIKE '2025-11%' AND (priority_score IS NULL OR priority_score = 0);

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Cơ bản
-- Câu 1
SELECT major_id,major_name,department,duration_years,tuition_fee,statuslist
FROM Majors 
WHERE tuition_fee BETWEEN 20000000 AND 30000000;

-- Câu 2
SELECT full_name, email 
FROM Candidates 
WHERE full_name LIKE 'Nguyễn%';

-- Câu 3
SELECT major_name, department, tuition_fee 
FROM Majors 
ORDER BY tuition_fee DESC;

-- Câu 6
SELECT major_id, major_name, department, duration_years, tuition_fee, statuslist
FROM Majors 
WHERE major_name LIKE 'Công nghệ%' OR major_name LIKE '%Anh';

-- Câu 7
SELECT candidate_id, major_id, apply_date, priority_score
FROM Applications 
WHERE priority_score BETWEEN 0.25 AND 0.75;

-- Câu 8
SELECT candidate_id, full_name, email, phone, hometown
FROM Candidates
ORDER BY hometown ASC;
-- Nâng cao 
-- Câu 2
SELECT department, COUNT(major_id) AS so_luong_nganh 
FROM Majors 
GROUP BY department;

-- Câu 4
SELECT major_name FROM Majors 
WHERE major_id NOT IN (SELECT DISTINCT major_id FROM Applications);

-- Câu 7
SELECT major_id, major_name, department, duration_years, tuition_fee, statuslist
FROM Majors 
ORDER BY tuition_fee DESC 
LIMIT 1;
