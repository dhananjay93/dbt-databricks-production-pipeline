SELECT
    COUNT(*) AS failures,
    COUNT(*) != 0 AS should_warn,
    COUNT(*) != 0 AS should_error
FROM
    (
SELECT
    *
FROM
    {{ ref('bronze_sales') }}
WHERE
    gross_amount < 0 AND net_amount < 0;
    ) AS dbt_internal_tests;
