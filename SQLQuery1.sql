


create table Products (
    Id int identity(1,1) PRIMARY KEY,
    Name nvarchar(100) not nulL,
    Description nvarchar(500) not null,
    Price MONEY not null CHECK (Price > 0),
    Quantity INT NOT NULL CHECK (Quantity >= 0),
    Category NVARCHAR(50) NOT NULL,
    ProductCode NVARCHAR(20) UNIQUE,
    CreatedDate DATETIME DEFAULT GETDATE(),
    IsAvailable BIT DEFAULT 1,
    Discount MONEY DEFAULT 0 CHECK (Discount >= 0 AND Discount <= 100)
);

insert into Products (Name, Description, Price, Quantity, Category, ProductCode, CreatedDate, IsAvailable, Discount)
VALUES
(N'Laptop Pro 15', N'High performance laptop', 2500.00, 12, N'Electronics', N'PRD-001', GETDATE(), 1, 10),
(N'Wireless Mouse', N'Ergonomic mouse', 45.00, 50, N'Accessories', N'PRD-002', GETDATE(), 1, 5),
(N'Mechanical Keyboard', N'RGB switches', 120.00, 30, N'Accessories', N'PRD-003', GETDATE(), 1, 0),
(N'USB-C Hub', N'7-in-1 adapter', 60.00, 40, N'Accessories', N'PRD-004', GETDATE(), 1, 15),
(N'Monitor 27', N'4K IPS display', 790.00, 18, N'Electronics', N'PRD-005', GETDATE(), 1, 12),
(N'Desk Lamp', N'LED dimmable lamp', 35.00, 25, N'Home', N'PRD-006', GETDATE(), 1, 0),
(N'Office Chair', N'Mesh ergonomic chair', 420.00, 10, N'Furniture', N'PRD-007', GETDATE(), 1, 20),
(N'Webcam HD', N'1080p streaming camera', 85.00, 22, N'Electronics', N'PRD-008', GETDATE(), 1, 0),
(N'External SSD 1TB', N'Portable NVMe drive', 140.00, 35, N'Storage', N'PRD-009', GETDATE(), 1, 8),
(N'Headphones', N'Noise cancelling headset', 210.00, 15, N'Audio', N'PRD-010', GETDATE(), 1, 10);

select * from Products;

INSERT INTO Products (Name, Description, Price, Quantity, Category, ProductCode, Discount)
VALUES (N'Smart Speaker', N'Voice assistant speaker', 95.00, 20, N'Electronics', N'PRD-011', 5);

SELECT * FROM Products WHERE ProductCode = N'PRD-011';

INSERT INTO Products (Name, Description, Price, Quantity, Category, ProductCode)
VALUES (N'Invalid Price Item', N'Test negative price', -10.00, 5, N'Test', N'PRD-012');

INSERT INTO Products (Name, Description, Price, Quantity, Category, ProductCode)
VALUES (N'Duplicate Code Item', N'Test duplicate code', 50.00, 5, N'Test', N'PRD-001');

INSERT INTO Products (Name, Description, Price, Quantity, Category, ProductCode, Discount)
VALUES (N'High Discount Item', N'Test 120 discount', 50.00, 5, N'Test', N'PRD-013', 120);

update Products
set Price = 2300.00
where ProductCode = N'PRD-001';

delete from Products
where ProductCode = N'PRD-006';

select * from Products;