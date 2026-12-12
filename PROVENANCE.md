# Code and evidence provenance

This snapshot is reconstructed, not a direct Snowflake workspace export.

- Files in the earlier bulk-upload package (`remaining_upload_ISE558_D3`) are
  copied unchanged: new staging, client/date/deliverable dimensions, integration,
  Finance models, model properties, and four singular shared tests.
- `dbt_project.yml`, `dbt_projects_profiles.yml`, `sources.yml`, the consultant,
  business-unit and project staging files, and consultant/business-unit dimensions
  are reconstructed from the configuration and code shown or supplied during
  the implementation. Formatting/comments may differ from the live workspace.
- `dim_project.sql`, the schema-name macro and consultant snapshot are copied
  from the supplied shared source versions corresponding to that design.
- `packages.yml` is normalized to an empty package list: no external package
  is referenced by these packaged models.
- Generated starter models, unused folders, .sqlfluff settings, logs, target files,
  and any independently edited/live-only files are intentionally not included.
- January source import and February-December combined scripts are the generated
  files supplied in this conversation. The optional setup/runbook/validation
  helpers are reconstructed documentation and SQL, not execution logs.
- Monthly source literal exports were independently round-trip checked against
  all 15,626 original SQLite rows across the 12 snapshots. Source expectations
  are separate from warehouse observations in `evidence/`.
- `evidence/*.png` are unmodified user-provided screenshots of actual Snowflake
  results, not rendered mockups. The CSV is a manual transcription explicitly
  marked as such, not a direct export. January signature screenshots match;
  February's displayed completion message is successful; December's nine
  aggregate checks match the README. March-December individual completion
  screenshots and full per-test log exports were not supplied in this bundle.
- No claim is made that this reconstructed archive was itself executed. The
  successful executions happened in the user's Snowflake workspace.

## Consultant-history evidence

The user-provided screenshot shows Gary Fisher (23) with unit 1004 from
2025-01-01 until 2025-06-01, then unit 1001 from 2025-06-01 onward; only the
latter is current. Jessica Pope (24) has one current row from 2025-01-01
with updated email `jessicajones@meridianadvisory.com`. The screenshot is final
state evidence; source comparison identifies the email change as October.

## Scope and contributions

The Finance SQL originated in the teammate Finance upload, with ISO-date-prefix
parsing adaptation in the labor billing model. HR_DataMart.zip was not supplied;
the separate Delivery notebook was not integrated into these shared models.
Do not label this repository a completed three-mart integration.

Review and replace any reconstructed file if your live workspace differs.
`PACKAGE_CHECKS.json` records static packaging checks, not a live dbt test run.
