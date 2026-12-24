# SQL Server Performance and Data Access

A practical collection of SQL Server and .NET data-access examples focused on query performance, indexing, and maintainable persistence code.

## Implemented starter
- Customer and sales-order sample schema with a small synthetic seed dataset.
- Sargable date-range query example.
- Covering-index candidate for customer order history, with a reminder to validate using actual plans and representative data.

## Run
Execute `sql/01-schema-and-seed.sql`, then `sql/02-query-tuning-examples.sql` in a disposable SQL Server database. Review scripts before execution.

## Next steps
Add larger reproducible data generation, actual execution-plan walkthroughs, pagination comparisons, EF Core tracking/projection examples, transaction/concurrency scenarios, and benchmark methodology.

All sample data is synthetic. Performance claims must include environment and measurement details.
