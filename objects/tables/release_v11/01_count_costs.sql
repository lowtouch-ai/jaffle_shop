USE {{ params.schema_name }};
-- Nested-folder test (tables/release_v11 in objects.yml): runs after tables/ has loaded costs.
SELECT COUNT(*) AS cost_rows FROM costs;
