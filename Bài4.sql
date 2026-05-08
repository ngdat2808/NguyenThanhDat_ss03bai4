use session03;

CREATE TABLE ORDERS(
	OrderID int primary key auto_increment,
    CustomerName varchar(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18,2),
    `Status` varchar(20), -- Completed, Canceled, Pending
    
    IsDeleted BIT DEFAULT 0
);


INSERT INTO ORDERS(CustomerName, OrderDate ,TotalAmount, `Status` , IsDeleted)
VALUES 
('Nguyen Van A', '2023-01-10', 500000, 'Completed', 0),
('khách hàng vãng lai', '2023-02-15', 120000, 'Canceled', 1),
('Trần Thị B', '2023-05-20', 300000, 'Canceled', 1),
('Lê Văn C', '2024-01-05', 850000, 'Completed', 0);


-- Bang voi du lieu goc
SELECT * FROM ORDERS;

-- Bang sau khi xoa mem
SELECT CustomerName, OrderDate, TotalAmount, `Status`
FROM ORDERS
WHERE IsDeleted = 0;

-- Bang hien thi lai lich su
SELECT CustomerName, OrderDate, TotalAmount, `Status`
FROM ORDERS 
WHERE `Status` = 'Canceled';
