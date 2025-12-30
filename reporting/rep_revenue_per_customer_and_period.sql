CREATE TABLE IF NOT EXISTS `lucky-wall-480513-b1.reporting_db.rep_revenue_per_customer_and_period` AS

WITH revenue_base AS (
  SELECT
    p.payment_amount,
    r.rental_date,
    r.customer_id,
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

revenue_per_customer_period AS (
  SELECT
    customer_id,
    'Day' AS reporting_period,
    DATE_TRUNC(rental_date, DAY) AS reporting_date,
    SUM(payment_amount) AS total_revenue
  FROM revenue_base
  GROUP BY 1,2,3

  UNION ALL

  SELECT
    customer_id,
    'Month',
    DATE_TRUNC(rental_date, MONTH),
    SUM(payment_amount)
  FROM revenue_base
  GROUP BY 1,2,3

  UNION ALL

  SELECT
    customer_id,
    'Year',
    DATE_TRUNC(rental_date, YEAR),
    SUM(payment_amount)
  FROM revenue_base
  GROUP BY 1,2,3
)

SELECT
  customer_id,
  reporting_period,
  reporting_date,
  total_revenue
FROM revenue_per_customer_period;