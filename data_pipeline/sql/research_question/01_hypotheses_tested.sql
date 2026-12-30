-- =============================================================================
-- 01_hypotheses_tested.sql
-- Study: Research Question: What Is Driving NHS Trusts into Deficit?
--
-- The project asks one question: what is driving NHS trusts in England into deficit, and which
-- trusts are most affected? This notebook breaks it into six hypotheses and tests each one
-- against every year of the accounts. Hypotheses 1 to 4 look for the cause. Hypotheses 5 and 6
-- look for the trusts most affected.
--
-- A test score of 1.96 or more, above or below zero, is marked "Clear". A gap that large would
-- appear by chance about one time in twenty if the two groups were really the same.
--
-- Runs against nhs_silver.fct_tac. The years come from the data, so nothing is pinned to one year.
-- =============================================================================

USE nhs_gold;


-- name: hypothesis_1_pay_has_grown_faster_than_income
-- Pay and income for the trusts present in every year, so a missing trust cannot look like a
-- change. Growth is measured from the first year.
-- Technique: COUNT(*) OVER keeps only trusts that appear in every year. FIRST_VALUE() then
-- compares each year with the first.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('SCI0100A', 'SCI0110A') THEN total_000s ELSE 0 END) / 1000 AS income_m,
        SUM(CASE WHEN sub_code = 'EXP0130' THEN total_000s ELSE 0 END) / 1000                 AS pay_m
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('SCI0100A', 'SCI0110A', 'EXP0130')
      AND main_code IN ('A02CY01', 'A08CY01')
    GROUP BY org_code, financial_year
),
same_trusts AS (
    SELECT t.*, COUNT(*) OVER (PARTITION BY org_code) AS years_present
    FROM trust_year t
),
national AS (
    SELECT financial_year, COUNT(*) AS trusts, SUM(income_m) AS income_m, SUM(pay_m) AS pay_m
    FROM same_trusts
    WHERE years_present = (SELECT COUNT(DISTINCT financial_year) FROM nhs_silver.fct_tac)
    GROUP BY financial_year
)
SELECT
    financial_year,
    trusts,
    ROUND(income_m, 1)                                                AS income_m,
    ROUND(pay_m, 1)                                                   AS pay_m,
    ROUND(100 * (income_m / FIRST_VALUE(income_m) OVER w - 1), 1)     AS income_growth_pct,
    ROUND(100 * (pay_m / FIRST_VALUE(pay_m) OVER w - 1), 1)           AS pay_growth_pct,
    ROUND(100 * pay_m / income_m, 1)                                  AS pay_share_of_income_pct
FROM national
WINDOW w AS (ORDER BY financial_year)
ORDER BY financial_year;


-- name: hypothesis_1_how_many_trusts_it_affects
-- The number of trusts where pay grew faster than income between the first and latest year. This
-- shows whether the national result is widespread or comes from a few large trusts.
-- Technique: two years are turned into columns with conditional aggregation, one row for each
-- trust. ROLLUP adds the total for all trusts.
WITH years AS (
    SELECT MIN(financial_year) AS first_year, MAX(financial_year) AS latest_year,
           COUNT(DISTINCT financial_year) AS number_of_years
    FROM nhs_silver.fct_tac
),
growth AS (
    SELECT
        f.org_code,
        SUM(CASE WHEN f.financial_year = y.latest_year AND f.sub_code <> 'EXP0130' THEN f.total_000s END)
            / SUM(CASE WHEN f.financial_year = y.first_year AND f.sub_code <> 'EXP0130' THEN f.total_000s END) AS income_growth,
        SUM(CASE WHEN f.financial_year = y.latest_year AND f.sub_code = 'EXP0130' THEN f.total_000s END)
            / SUM(CASE WHEN f.financial_year = y.first_year AND f.sub_code = 'EXP0130' THEN f.total_000s END)  AS pay_growth
    FROM nhs_silver.fct_tac f
    CROSS JOIN years y
    WHERE f.sub_code IN ('SCI0100A', 'SCI0110A', 'EXP0130')
      AND f.main_code IN ('A02CY01', 'A08CY01')
    GROUP BY f.org_code
    HAVING COUNT(DISTINCT f.financial_year) = MAX(y.number_of_years)
)
SELECT
    IF(GROUPING(t.sector) = 1, 'All trusts', t.sector)         AS trust_group,
    COUNT(*)                                                   AS trusts,
    SUM(g.pay_growth > g.income_growth)                        AS trusts_where_pay_grew_faster,
    ROUND(100 * AVG(g.pay_growth > g.income_growth), 1)        AS share_of_trusts_pct
FROM growth g
JOIN nhs_silver.dim_trust t USING (org_code)
GROUP BY t.sector WITH ROLLUP
ORDER BY GROUPING(t.sector) DESC, share_of_trusts_pct DESC;


-- name: hypothesis_2_the_pay_bill_grew_mainly_because_staff_cost_more
-- The pay bill split into its two parts: how many staff there are and what each one costs. The
-- last column is the share of all growth since the first year that comes from cost.
-- Technique: the pay bill is staff multiplied by cost, so growth in one compounds the other.
-- LN() turns the multiplication into an addition, and the two shares then add up to 100%.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'STA0366' THEN total_000s ELSE 0 END) AS staff_cost_000s,
        SUM(CASE WHEN sub_code = 'STA0490' THEN total_000s ELSE 0 END) AS staff,
        COUNT(*) OVER (PARTITION BY org_code)                          AS years_present
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('STA0366', 'STA0490')
      AND main_code = 'A09CY01'
    GROUP BY org_code, financial_year
),
national AS (
    SELECT financial_year, SUM(staff_cost_000s) AS pay, SUM(staff) AS staff,
           SUM(staff_cost_000s) / SUM(staff) AS cost_each
    FROM trust_year
    WHERE years_present = (SELECT COUNT(DISTINCT financial_year) FROM nhs_silver.fct_tac)
    GROUP BY financial_year
)
SELECT
    financial_year,
    ROUND(pay / 1000, 1)                                              AS pay_bill_m,
    ROUND(staff)                                                      AS staff_wte,
    ROUND(cost_each, 1)                                               AS cost_per_person_000s,
    ROUND(100 * (pay / FIRST_VALUE(pay) OVER w - 1), 1)               AS pay_bill_growth_pct,
    ROUND(100 * (staff / FIRST_VALUE(staff) OVER w - 1), 1)           AS staff_growth_pct,
    ROUND(100 * (cost_each / FIRST_VALUE(cost_each) OVER w - 1), 1)   AS cost_per_person_growth_pct,
    ROUND(100 * LN(cost_each / FIRST_VALUE(cost_each) OVER w)
        / NULLIF(LN(pay / FIRST_VALUE(pay) OVER w), 0), 1)            AS growth_from_cost_pct
FROM national
WINDOW w AS (ORDER BY financial_year)
ORDER BY financial_year;


-- name: hypothesis_3_falls_in_asset_values_push_trusts_into_deficit
-- Trusts that reported a deficit for the year, and how many would not have done without
-- impairments. An impairment is a fall in the value of an asset and uses no cash.
-- Technique: one row for each trust and year holds the result and the impairment side by side,
-- so each trust can be tested with and without the charge.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'SCI0240' THEN total_000s ELSE 0 END) AS result,
        SUM(CASE WHEN sub_code = 'IMP0045' THEN total_000s ELSE 0 END) AS impairment
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('SCI0240', 'IMP0045')
      AND main_code IN ('A02CY01', 'A12CY01')
    GROUP BY org_code, financial_year
)
SELECT
    financial_year,
    COUNT(*)                                                          AS trusts,
    SUM(result < 0)                                                   AS trusts_in_deficit,
    SUM(result < 0 AND result + impairment >= 0)                      AS only_because_of_impairments,
    ROUND(100 * SUM(result < 0 AND result + impairment >= 0)
        / SUM(result < 0), 1)                                         AS share_of_deficits_pct,
    ROUND(SUM(impairment) / 1000, 1)                                  AS impairments_m
FROM trust_year
GROUP BY financial_year
ORDER BY financial_year;


-- name: hypothesis_4_private_finance_schemes_weaken_results
-- The typical margin of trusts with and without a private finance scheme. The margin uses the
-- surplus or deficit for the year before impairments and transfers between bodies, because
-- financing costs come after the operating result. Acute trusts are also shown alone, because
-- most schemes are hospitals. A negative score means trusts with a scheme did worse.
-- Technique: ROW_NUMBER() finds the middle trust of each group for the median. The score is a
-- Mann-Whitney test, which ranks every trust and asks whether one group sits lower, so a few
-- extreme results cannot decide it.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        100 * (SUM(CASE WHEN sub_code IN ('SCI0240', 'IMP0045') THEN total_000s
                        WHEN sub_code = 'SCI0210' THEN -total_000s ELSE 0 END))
            / SUM(CASE WHEN sub_code IN ('SCI0100A', 'SCI0110A') THEN total_000s ELSE 0 END) AS margin,
        SUM(CASE WHEN sub_code IN ('SCI1280', 'SCI1290', 'SCI1295', 'SCI1300', 'SCI1310')
                 THEN total_000s ELSE 0 END) <> 0                                            AS has_scheme
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('SCI0240', 'SCI0210', 'IMP0045', 'SCI0100A', 'SCI0110A',
                       'SCI1280', 'SCI1290', 'SCI1295', 'SCI1300', 'SCI1310')
      AND main_code IN ('A02CY01', 'A11CY01', 'A12CY01')
    GROUP BY org_code, financial_year
),
grouped AS (
    SELECT 'All trusts' AS trust_group, y.* FROM trust_year y
    UNION ALL
    SELECT 'Acute trusts', y.* FROM trust_year y
    JOIN nhs_silver.dim_trust t USING (org_code) WHERE t.sector = 'Acute'
),
ranked AS (
    SELECT
        g.*,
        RANK()       OVER (PARTITION BY trust_group, financial_year ORDER BY margin)             AS overall_rank,
        ROW_NUMBER() OVER (PARTITION BY trust_group, financial_year, has_scheme ORDER BY margin) AS place,
        COUNT(*)     OVER (PARTITION BY trust_group, financial_year, has_scheme)                 AS group_size
    FROM grouped g
),
summary AS (
    SELECT
        trust_group,
        financial_year,
        SUM(has_scheme)                                        AS n1,
        SUM(NOT has_scheme)                                    AS n2,
        SUM(CASE WHEN has_scheme THEN overall_rank ELSE 0 END) AS rank_sum,
        AVG(CASE WHEN has_scheme AND place IN (FLOOR((group_size + 1) / 2), CEIL((group_size + 1) / 2))
                 THEN margin END)                              AS median_with,
        AVG(CASE WHEN NOT has_scheme AND place IN (FLOOR((group_size + 1) / 2), CEIL((group_size + 1) / 2))
                 THEN margin END)                              AS median_without
    FROM ranked
    GROUP BY trust_group, financial_year
),
scored AS (
    SELECT s.*, (rank_sum - n1 * (n1 + n2 + 1) / 2) / SQRT(n1 * n2 * (n1 + n2 + 1) / 12) AS score
    FROM summary s
)
SELECT
    trust_group,
    financial_year,
    n1                                                         AS with_a_scheme,
    n2                                                         AS without_a_scheme,
    ROUND(median_with, 2)                                      AS median_margin_with,
    ROUND(median_without, 2)                                   AS median_margin_without,
    ROUND(score, 2)                                            AS test_score,
    IF(ABS(score) >= 1.96, 'Clear', 'Could be chance')         AS reading
FROM scored
ORDER BY trust_group DESC, financial_year;


-- name: hypothesis_5_acute_hospitals_are_more_likely_to_be_in_deficit
-- The share of acute trusts with an operating deficit, against the share of all other trusts.
-- Technique: the average of a true or false test gives a share. The score compares the two
-- shares with the difference expected by chance for groups of that size.
WITH trust_year AS (
    SELECT f.financial_year, t.sector = 'Acute' AS is_acute, f.total_000s < 0 AS in_deficit
    FROM nhs_silver.fct_tac f
    JOIN nhs_silver.dim_trust t USING (org_code)
    WHERE f.sub_code = 'SCI0140A' AND f.main_code = 'A02CY01'
),
summary AS (
    SELECT
        financial_year,
        SUM(is_acute)                            AS n1,
        SUM(NOT is_acute)                        AS n2,
        SUM(is_acute AND in_deficit)             AS d1,
        SUM(NOT is_acute AND in_deficit)         AS d2
    FROM trust_year
    GROUP BY financial_year
),
scored AS (
    SELECT s.*, (d1 / n1 - d2 / n2)
        / SQRT((d1 + d2) / (n1 + n2) * (1 - (d1 + d2) / (n1 + n2)) * (1 / n1 + 1 / n2)) AS score
    FROM summary s
)
SELECT
    financial_year,
    n1                                                         AS acute_trusts,
    d1                                                         AS acute_in_deficit,
    n2                                                         AS other_trusts,
    d2                                                         AS others_in_deficit,
    ROUND(100 * d1 / n1, 1)                                    AS acute_in_deficit_pct,
    ROUND(100 * d2 / n2, 1)                                    AS others_in_deficit_pct,
    ROUND(score, 2)                                            AS test_score,
    IF(ABS(score) >= 1.96, 'Clear', 'Could be chance')         AS reading
FROM scored
ORDER BY financial_year;


-- name: hypothesis_6_smaller_trusts_perform_worse
-- Whether larger trusts earn a better operating margin, for all trusts and for acute trusts
-- alone. The link runs from -1 to 1. Zero means size tells you nothing, and above zero means
-- larger trusts do better.
-- Technique: a rank correlation. Trusts are ranked by income and by margin, and the formula
-- measures how closely the two orders agree.
WITH trust_year AS (
    SELECT
        f.org_code,
        f.financial_year,
        t.sector,
        SUM(CASE WHEN f.sub_code <> 'SCI0140A' THEN f.total_000s ELSE 0 END)          AS income,
        SUM(CASE WHEN f.sub_code = 'SCI0140A' THEN f.total_000s ELSE 0 END)
            / SUM(CASE WHEN f.sub_code <> 'SCI0140A' THEN f.total_000s ELSE 0 END)    AS margin
    FROM nhs_silver.fct_tac f
    JOIN nhs_silver.dim_trust t USING (org_code)
    WHERE f.sub_code IN ('SCI0100A', 'SCI0110A', 'SCI0140A') AND f.main_code = 'A02CY01'
    GROUP BY f.org_code, f.financial_year, t.sector
),
grouped AS (
    SELECT 'All trusts' AS trust_group, y.* FROM trust_year y
    UNION ALL
    SELECT 'Acute trusts', y.* FROM trust_year y WHERE sector = 'Acute'
),
ranked AS (
    SELECT
        trust_group,
        financial_year,
        CAST(RANK() OVER (PARTITION BY trust_group, financial_year ORDER BY income) AS SIGNED)
            - CAST(RANK() OVER (PARTITION BY trust_group, financial_year ORDER BY margin) AS SIGNED) AS gap
    FROM grouped
),
scored AS (
    SELECT trust_group, financial_year, COUNT(*) AS trusts,
           1 - 6 * SUM(gap * gap) / (COUNT(*) * (COUNT(*) * COUNT(*) - 1)) AS link
    FROM ranked
    GROUP BY trust_group, financial_year
)
SELECT
    trust_group,
    financial_year,
    trusts,
    ROUND(link, 2)                                                        AS link_between_size_and_margin,
    ROUND(link * SQRT(trusts - 1), 2)                                     AS test_score,
    IF(ABS(link * SQRT(trusts - 1)) >= 1.96, 'Clear', 'Could be chance')  AS reading
FROM scored
ORDER BY trust_group DESC, financial_year;


-- name: hypothesis_6_acute_trusts_by_size
-- Acute trusts in the latest year in four equal groups by income. This shows how large the
-- difference is.
-- Technique: NTILE(4) makes the groups, and each group is labelled with its own income range.
WITH acute AS (
    SELECT
        SUM(CASE WHEN f.sub_code <> 'SCI0140A' THEN f.total_000s ELSE 0 END) AS income,
        SUM(CASE WHEN f.sub_code = 'SCI0140A' THEN f.total_000s ELSE 0 END)  AS result
    FROM nhs_silver.fct_tac f
    JOIN nhs_silver.dim_trust t USING (org_code)
    WHERE f.sub_code IN ('SCI0100A', 'SCI0110A', 'SCI0140A') AND f.main_code = 'A02CY01'
      AND t.sector = 'Acute'
      AND f.financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
    GROUP BY f.org_code
),
grouped AS (
    SELECT a.*, NTILE(4) OVER (ORDER BY income) AS size_group FROM acute a
)
SELECT
    ELT(size_group, 'Smallest', 'Second', 'Third', 'Largest')             AS size_group,
    CONCAT('£', FORMAT(MIN(income) / 1000, 0), 'm to £', FORMAT(MAX(income) / 1000, 0), 'm') AS income_range,
    COUNT(*)                                                              AS trusts,
    SUM(result < 0)                                                       AS trusts_in_deficit,
    ROUND(100 * AVG(result < 0), 1)                                       AS in_deficit_pct,
    ROUND(100 * SUM(result) / SUM(income), 1)                             AS operating_margin_pct
FROM grouped
GROUP BY grouped.size_group
ORDER BY grouped.size_group;
