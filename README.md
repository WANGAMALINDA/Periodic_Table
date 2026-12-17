# Periodic Table

A command-line lookup for chemical element data stored in the `periodic_table`
PostgreSQL database.

Run the database setup with:

```sh
psql --username=freecodecamp --dbname=periodic_table --file=periodic_table.sql
```

The setup recreates the element tables and their data. Look up an element by
atomic number, symbol, or name:

```sh
./element.sh Hydrogen
```

Run the command-line checks with `bash test_element.sh`.
