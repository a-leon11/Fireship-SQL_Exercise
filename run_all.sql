-- Builds the tables, loads the sample data and runs the practice queries.
-- From the repository folder, inside the mysql client:
--
--     mysql> CREATE DATABASE fireship_exercise;
--     mysql> USE fireship_exercise;
--     mysql> source run_all.sql
--
-- (`source` also works in Windows PowerShell, unlike `<` redirection.)

source schema.sql
source data.sql
source queries.sql
