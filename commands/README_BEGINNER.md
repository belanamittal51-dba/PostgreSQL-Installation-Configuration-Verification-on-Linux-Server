# Beginner command guide

Start in a test environment. Confirm the database with SELECT current_database() before modifying anything.

- `psql --version`: shows installed psql client version.
- `systemctl status postgresql`: checks service state; service name can vary.
- `sudo -iu postgres psql`: opens psql as the PostgreSQL OS account on common Linux setups.
- `\l`: list databases.
- `\du`: list database roles.
- `\dt`: list tables in current schema.
- `\d+ table_name`: inspect table columns, indexes and constraints.
- `SHOW config_file;`: locate active main config file.
- `SHOW hba_file;`: locate client authentication config.
- `SHOW data_directory;`: locate database data directory.

Explain what each command does, why you used it, and how you verified the output. Never publish secrets.
