-- Example 1: Sargable date range predicate (can use an index on OrderDate).
DECLARE @StartDate date = '2026-01-01';
DECLARE @EndDate date = '2026-04-01';

SELECT SalesOrderId, CustomerId, OrderDate, Status, TotalAmount
FROM dbo.SalesOrder
WHERE OrderDate >= @StartDate
  AND OrderDate < @EndDate;

-- Example 2: Covering index candidate for customer order history.
-- Validate with actual execution plans and representative data before retaining.
CREATE INDEX IX_SalesOrder_CustomerId_OrderDate
ON dbo.SalesOrder (CustomerId, OrderDate DESC)
INCLUDE (Status, TotalAmount);

-- Example 3: Compare estimated/actual plans and logical reads with:
-- SET STATISTICS IO, TIME ON;
