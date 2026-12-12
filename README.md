# ISE558 Consulting Data Warehouse

Snowflake-native dbt project: shared dimensions, consultant history, integration
models, and the Finance data mart for the 2025 consulting-firm dataset.

## Repository status

This is a **reconstructed project snapshot**, assembled from the code supplied
during implementation and the configuration/model definitions shown in the
working Snowflake session. It is not a direct export or automatic synchronization
of that workspace. Independent workspace edits are not captured. See
[PROVENANCE.md](PROVENANCE.md).

The user reported successful sequential January-December execution. The supplied
Snowflake screenshots show the final aggregate results below, consultant history,
February completion, and matching January replay signatures. The exact packaged
reconstruction has not itself been rerun in a fresh Snowflake account.

Scope: **shared infrastructure + Finance**. HR and Project Delivery mart
integration are not included or claimed complete.

## Observed final results

| Check | Actual value |
| --- | ---: |
| Completed monthly batches | 12 |
| Distinct consultants | 50 |
| Consultant historical versions | 51 |
| Labor records | 768 |
| Labor hours | 61,127.8 |
| Expense records | 151 |
| Expense amount | 407,552 |
| T&M billing records | 399 |
| Calculated T&M labor billing | 6,037,924.765 |

Source: [actual Snowflake results screenshot](evidence/04_december_final_totals.png).
Calculated billing is labor hours multiplied by billing rates, not invoiced revenue.

## Contents

- `consulting_elt/`: native dbt project, source declarations, models, snapshot,
  schema macro, and tests.
- `sql/setup/`: optional environment resources and all 13 RAW table definitions.
- `sql/january/`: initial import, build, checks, and manual completion checkpoint.
- `sql/monthly/`: one combined load/build/test/replay/check script per month,
  February-December. Each script contains the original source rows it needs.
- `sql/validation/`: read-only final totals, history, progress, and evidence queries.
- `evidence/`: original user-supplied screenshots and a clearly labeled transcription.
- `source_manifest.json`: original SQLite checksums and expected monthly values;
  these expectations are not presented as live execution logs.

## Model design

Consultant business unit uses Type 2 history with half-open date intervals
`[effective_from, effective_to)`. Only a business-unit change creates a version.
Consultant email and other current descriptors use Type 1 behavior through the
current staging join. Labor joins the consultant version for the first day of
its work month. Consultant 23 changes from unit 1004 to 1001 on June 1, 2025;
consultant 24 retains one version with the updated email.

Labor grain is consultant x deliverable x work month. Expenses use the source
expense ID. Cumulative monthly inputs are merged by business grain rather than
appended blindly. Client descriptors missing from the original sources remain
NULL and are explicitly marked inferred in the client dimension.

## Run or review

See [RUNBOOK.md](RUNBOOK.md) for reproduction steps. A reviewer can inspect all
code and screenshots without a Snowflake login. Execution requires their own
authorized Snowflake resources; this repository grants no database access.

The observed native runtime was dbt 1.9.4. The supplied native profile contains
resource identifiers and the original execution role, but no authentication
secrets. Do not share credentials or grant ACCOUNTADMIN just to review this work.

Keep the repository private unless course and data-sharing policies permit
publication. The monthly scripts embed the original course dataset.

Finance models originate from the teammate-provided Finance package; shared
infrastructure and integration were assembled during the project workflow.
No open-source license is asserted for course materials or teammates' work.
