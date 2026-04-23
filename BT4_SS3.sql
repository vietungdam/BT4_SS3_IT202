CREATE DATABASE bt04_ss3;
USE bt04_ss3;

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), 
    IsDeleted TINYINT(1) DEFAULT 0 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES 
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),     
('Lê Văn C', '2024-01-05', 850000, 'Completed');
 -- GIẢI PHÓNG DUNG LƯỢNG BỘ NHỚ THÌ HARD DELETE LÀM TỐT CÒN SOFT THÌ KÉM DO DỮ LIỆU CÒN NẰM TRONG Ổ CỨNG
 -- TỐC ĐỘ TRUY VẤN CỦA HARD DELETE NÓ NHANH HƠN CÒN SOFT THÌ CHẬM DO DỮ LIỆU CÒN NÓ PHẢI QUÉT HẾT DỮ LIỆU RÁC
 -- TÍNH TOÀN VẸN THÌ SOFT NÓ CÓ THỂ LƯU LẠI 100% DỮ LIỆU LẠI CÒN HARD THÌ NÓ XÓA SẠCH MỌI THỨ ĐI
-- EM CHỌN DÙNG SOFT DELETE
UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';

SELECT * FROM ORDERS WHERE IsDeleted = 0;

SELECT * FROM ORDERS WHERE Status = 'Canceled'