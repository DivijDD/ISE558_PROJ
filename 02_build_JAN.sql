-- Normal SQL worksheet, not a model. Run only during January reproduction.
USE WAREHOUSE ISE558_D3_WH;
EXECUTE DBT PROJECT
FROM WORKSPACE "USER$"."PUBLIC"."DEFAULT$"
PROJECT_ROOT = '/consulting_elt'
ARGS = 'build --target dev --select tag:shared tag:finance --vars ''{"extract_date":"2025-01-31"}''';
