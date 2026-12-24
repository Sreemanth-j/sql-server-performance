-- Reproducible sample schema for query-tuning exercises.
CREATE TABLE dbo.Customer
(
    CustomerId int IDENTITY(1,1) NOT NULL CONSTRAINT PK_Customer PRIMARY KEY,
    Email nvarchar(320) NOT NULL,
    CreatedAt datetime2(0) NOT NULL CONSTRAINT DF_Customer_CreatedAt DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.SalesOrder
(
    SalesOrderId bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_SalesOrder PRIMARY KEY,
    CustomerId int NOT NULL,
    OrderDate datetime2(0) NOT NULL,
    Status varchar(20) NOT NULL,
    TotalAmount decimal(12,2) NOT NULL,
    CONSTRAINT FK_SalesOrder_Customer FOREIGN KEY (CustomerId) REFERENCES dbo.Customer(CustomerId)
);

INSERT dbo.Customer (Email)
VALUES (N'alex@example.test'), (N'jordan@example.test'), (N'taylor@example.test');

INSERT dbo.SalesOrder (CustomerId, OrderDate, Status, TotalAmount)
VALUES
(1, '2026-01-05T10:00:00', 'Completed', 125.50),
(1, '2026-02-12T12:30:00', 'Pending', 89.00),
(2, '2026-03-02T09:15:00', 'Completed', 240.00),
(3, '2026-03-20T15:45:00', 'Cancelled', 42.75);
