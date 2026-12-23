# SQL scripts and schema recovery

The original SQL DDL and analytical-view scripts were not present in the supplied project archive. The database was created and validated during development, but exact definitions must be exported from the live MySQL instance rather than guessed.

## Included

- `00_database_inventory.sql`: read-only inspection commands to list tables/views, inspect row counts, retrieve exact `SHOW CREATE TABLE` / `SHOW CREATE VIEW` definitions, and validate the fact grain.

## Recover the original definitions

1. Open MySQL Workbench and connect to the local server.
2. Open and run `00_database_inventory.sql`.
3. If a named view is not found, use `SHOW FULL TABLES` to confirm the actual view names and skip missing objects.
4. Copy the complete `Create Table` / `Create View` output for each object into separate SQL files.
5. Save the recovered scripts in this folder, for example `01_create_dimensions.sql`, `02_create_fact_table.sql`, and `03_create_analytical_views.sql`.
6. Run the validation queries and compare results with the documented project counts.

Do not add database passwords, customer-level records, or destructive `DROP`, `TRUNCATE`, or `DELETE` statements to the public repository.
