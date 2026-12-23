/*
  Query-tuning lab: compare estimated/actual plans and IO before/after
  adding the supporting index. Run after 001_create_work_items.sql.
*/
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

DECLARE @Status TINYINT = 0;

SELECT WorkItemId, Title, CreatedAtUtc
FROM dbo.WorkItems
WHERE Status = @Status
ORDER BY CreatedAtUtc DESC;

SET STATISTICS TIME OFF;
SET STATISTICS IO OFF;

-- Discussion prompts:
-- 1. Does IX_WorkItems_Status_CreatedAtUtc support the predicate and ordering?
-- 2. Is the query covered by the included columns?
-- 3. What changes when the status predicate is removed?
-- 4. Compare logical reads with representative data volumes.
