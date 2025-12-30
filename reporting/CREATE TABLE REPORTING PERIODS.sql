CREATE TABLE IF NOT EXISTS `lucky-wall-480513-b1.reporting_db.reporting_periods_table` (
  reporting_period STRING,
  reporting_date DATE
);



INSERT INTO `lucky-wall-480513-b1.reporting_db.reporting_periods_table`
  (reporting_period, reporting_date)
WITH processed_dates AS (
  SELECT
    'Day' AS reporting_period,
    DATE_TRUNC(date_column, DAY) AS reporting_date
  FROM `lucky-wall-480513-b1.reporting_db.all_dates`
  GROUP BY 1, 2
  UNION ALL
  SELECT
    'Week' AS reporting_period,
    DATE_TRUNC(date_column, WEEK) AS reporting_date
  FROM `lucky-wall-480513-b1.reporting_db.all_dates`
  GROUP BY 1, 2
  UNION ALL
  SELECT
    'Month' AS reporting_period,
    DATE_TRUNC(date_column, MONTH) AS reporting_date
  FROM `lucky-wall-480513-b1.reporting_db.all_dates`
  GROUP BY 1, 2
  UNION ALL
  SELECT
    'Quarter' AS reporting_period,
    DATE_TRUNC(date_column, QUARTER) AS reporting_date
  FROM `lucky-wall-480513-b1.reporting_db.all_dates`
  GROUP BY 1, 2
  UNION ALL
  SELECT
    'Year' AS reporting_period,
    DATE_TRUNC(date_column, YEAR) AS reporting_date
  FROM `lucky-wall-480513-b1.reporting_db.all_dates`
  GROUP BY 1, 2
)


select * 
from processed_dates
where reporting_date <=current_date 



select * from lucky-wall-480513-b1.reporting_db.reporting_periods_table
where reporting_date = '2024-01-01'

select * from lucky-wall-480513-b1.reporting_db.reporting_periods_table
where reporting_period = 'MONTH'







