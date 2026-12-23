# PostgreSQL DBA Revision Notebook

## Environment
```sql
SELECT version();
SELECT current_database(), current_user;
SHOW data_directory;
SHOW config_file;
SHOW hba_file;
```

## psql meta-commands
- \l list databases
- \du list roles
- \dt list tables
- \d+ table_name inspect table
- \conninfo connection details
- \q exit psql

## SQL learning groups
- DDL: CREATE, ALTER, DROP — define database objects
- DML: INSERT, UPDATE, DELETE — change records
- DQL: SELECT — read records
- DCL: GRANT, REVOKE — control permissions
- TCL: BEGIN, COMMIT, ROLLBACK, SAVEPOINT — control transactions

For every lab, document the purpose, command, expected result, verification and safety risk.
