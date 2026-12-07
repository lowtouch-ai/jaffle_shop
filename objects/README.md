## Snowflake objects: `objects` schema

Sample Snowflake objects for testing the gitrunner Snowflake objects DAG (`jaffle_shop_objects`).

gitrunner copies its template DAG into this folder because `objects` is listed under `SCHEMAS`
in `snowflake_ci.yml`. The DAG runs every `.sql` file here against
`<snowflake_connection database>.objects`. The database and schema must already exist; the DAG
does not create them.

### Run order
One task group per folder. Inside a folder the files run one at a time in file-name order, which
is why the `tables/` files have number prefixes.

`objects.yml` in this folder sets the order and which files run:
- `OBJECTS`: folders in run order: `tables → tables/release_v11 → functions → procedures → streams`.
  Without it the default order is `file_formats → stages → tables → views → sequences → streams →
  functions → procedures → tasks → dml` (missing folders are skipped).
- `TASKS`: only the listed SQL files become tasks. Here `tables/` runs 00–06 (07 is left out) and
  `procedures/` has an empty list, so it is not shown. Folders not listed keep all their files.

| Folder | What it does |
|---|---|
| `tables/` | drop and recreate `costs`, `forestfires`, `forestfire_costs`, load them, then select the result |
| `tables/release_v11/` | nested-folder test: count the rows in `costs` |
| `streams/` | `my_stream` on `costs` |
| `functions/` | Python UDF `addone` |
| `procedures/` | JavaScript procedure `myproc` |

The `params.schema_name` placeholder in the SQL files is filled in by the DAG.
