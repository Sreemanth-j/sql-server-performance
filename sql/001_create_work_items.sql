/*
  Sample schema for repeatable query-tuning exercises.
  Run only in a dedicated development database.
*/
CREATE TABLE dbo.WorkItems
(
    WorkItemId       BIGINT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_WorkItems PRIMARY KEY,
    Title            NVARCHAR(160) NOT NULL,
    Status           TINYINT NOT NULL CONSTRAINT DF_WorkItems_Status DEFAULT (0),
    CreatedAtUtc     DATETIME2(3) NOT NULL CONSTRAINT DF_WorkItems_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    CompletedAtUtc   DATETIME2(3) NULL,
    CONSTRAINT CK_WorkItems_Status CHECK (Status IN (0, 1, 2))
);
GO

CREATE INDEX IX_WorkItems_Status_CreatedAtUtc
    ON dbo.WorkItems (Status, CreatedAtUtc DESC)
    INCLUDE (Title, CompletedAtUtc);
GO

-- Example: status-filtered, newest-first page.
DECLARE @Status TINYINT = 0;
DECLARE @PageSize INT = 25;

SELECT WorkItemId, Title, Status, CreatedAtUtc
FROM dbo.WorkItems
WHERE Status = @Status
ORDER BY CreatedAtUtc DESC
OFFSET 0 ROWS FETCH NEXT @PageSize ROWS ONLY;
GO
