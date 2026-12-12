# Reproduction and GitHub upload

## Upload without Git or a terminal

1. Extract the delivered ZIP on your computer.
2. Create a private GitHub repository named `ISE558-Consulting-Data-Warehouse`.
   If it already contains a starter README, its README can be replaced by this one.
3. Select **Add file > Upload files**. Drag the CONTENTS of this extracted folder
   into the upload area: the `consulting_elt`, `sql`, and `evidence` folders plus
   the root files. Do not upload only the ZIP.
4. Commit with the message `Add shared and Finance dbt project and evidence`.
5. In Settings > Collaborators, invite the professor; they must accept for a
   private repository. Put the repository URL in the report.

The package has fewer than 100 files so it fits one browser upload. No GitHub
repository, external account change, or publication is performed by this ZIP.

## Fresh Snowflake reproduction

Do NOT run January or older snapshots against an already completed December
environment. Do not reset the current warehouse merely to test this package.

1. Use a clean, authorized project environment. Review `sql/setup/00_resources.sql`
   before execution. It creates resources if absent; no role changes or grants.
   If changing the database, adjust all SQL, sources, and profile consistently.
2. Run `sql/setup/01_create_raw_tables.sql` as a complete statement. The RAW
   schema is the source contract; there are 13 tables.
3. In Snowflake Workspaces, upload `consulting_elt/` with its folder structure.
   Keep that name at the workspace root. Do not put `sql/` or `evidence/` under
   `models/`. No local Git installation, password, or key-pair profile is needed.
4. Review the native profile and choose an appropriately authorized role and
   warehouse. The original run used ACCOUNTADMIN; that is not a required grant
   to a reviewer. Select a compatible native dbt 1.x runtime if required.
5. In a NORMAL SQL worksheet, run `sql/january/01_load_JAN.sql` in full.
6. Run the January build in `sql/january/02_build_JAN.sql`; if needed execute
   its `USE WAREHOUSE` and `EXECUTE DBT PROJECT` statements individually.
   Stop on any failure. Inspect stdout to confirm resources were actually selected.
7. Run `sql/january/03_check_JAN_counts.sql`. Expected January: consultants 50,
   business units 5, projects 4, clients 4, deliverables 20, dates 4018;
   both integration and both Finance facts are empty, consistent with sources.
8. Capture `sql/validation/replay_signatures.sql`, run the SAME January build
   again, then capture signatures again. All 11 counts/checksums must match.
   Only then run `sql/january/04_mark_JAN_complete.sql`.
9. Run the combined SQL files in `sql/monthly/`, February through December,
   in numeric order. Each is a single outer EXECUTE IMMEDIATE statement. Each
   imports its month, executes two native dbt builds including tests, saves
   results/query IDs, verifies 11 replay checksums, compares source-derived counts
   and totals, and marks its batch COMPLETE only on success.
10. Stop at ANY error. Do not advance, use full-refresh, delete snapshots, or run
    months concurrently. RAW is committed before dbt; a failed dbt run may leave
    partially updated models and a LOADED batch. Fix and retry the same month.
    The scripts are not an atomic all-year transaction and reject rewinds.
11. Run the validation queries and compare final results with README/evidence.

Workspace SQL references `"USER$"."PUBLIC"."DEFAULT$"`, the original personal
workspace. If yours differs, change that reference in all execution scripts.
The default model variable is January only for initial discovery; every provided
execution command passes its own month-end extract_date explicitly.

`CONTROL.NATIVE_DBT_RUNS` retains successful returned dbt logs/query IDs for the
combined scripts. Query History contains failed query details. The corresponding
`CONTROL.NATIVE_REPLAY_EVIDENCE` holds before/after counts and signatures.
HASH_AGG is a practical 64-bit checksum, not a cryptographic equality proof.
January evidence is manual; February-December evidence is retained by the scripts.

This ZIP does not contain a Snowflake database backup or a complete export of
Query History. Original SQLite binary files are not needed by the SQL runner:
monthly SQL imports embed their source rows; SHA-256 checksums identify originals.
