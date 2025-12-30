CREATE OR REPLACE TABLE
`lucky-wall-480513-b1.reporting_db.rep_revenue_per_period` AS

WITH revenue_base AS (
  SELECT
    CAST(COALESCE(p.payment_amount, 0) AS FLOAT64) AS payment_amount_num,
    r.rental_date,
    f.film_title
  FROM `lucky-wall-480513-b1.staging_db.stg_payment` p
  JOIN `lucky-wall-480513-b1.staging_db.stg_rental` r
    ON p.rental_id = r.rental_id
  JOIN `lucky-wall-480513-b1.staging_db.stg_inventory` i
    ON r.inventory_id = i.inventory_id
  JOIN `lucky-wall-480513-b1.staging_db.stg_film` f
    ON i.film_id = f.film_id
  WHERE f.film_title <> 'GOODFELLAS SALUTE'
),

reporting_dates AS (
  SELECT
    reporting_period,
    reporting_date
  FROM `lucky-wall-480513-b1.reporting_db.reporting_periods_table`
  WHERE reporting_period IN ('Day','Month','Year')
),

revenue_per_period AS (
  -- DAY
  SELECT
    'Day' AS reporting_period,
    DATE_TRUNC(rental_date, DAY) AS reporting_date,
    SUM(payment_amount_num) AS total_revenue
  FROM revenue_base
  GROUP BY 1,2

  UNION ALL

  -- MONTH
  SELECT
    'Month',
    DATE_TRUNC(rental_date, MONTH),
    SUM(payment_amount_num)
  FROM revenue_base
  GROUP BY 1,2

  UNION ALL

  -- YEAR
  SELECT
    'Year',
    DATE_TRUNC(rental_date, YEAR),
    SUM(payment_amount_num)
  FROM revenue_base
  GROUP BY 1,2
),

final AS (
  SELECT
    rd.reporting_period,
    rd.reporting_date,
    CAST(COALESCE(rp.total_revenue, 0) AS FLOAT64) AS total_revenue
  FROM reporting_dates rd
  LEFT JOIN revenue_per_period rp
    ON rd.reporting_period = rp.reporting_period
   AND rd.reporting_date   = rp.reporting_date
)

SELECT *
FROM final;
