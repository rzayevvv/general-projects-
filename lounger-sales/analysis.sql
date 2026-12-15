-- SQLite 3. Standalone copy of the CSV inputs. Amounts in cents.
WITH sales(year, units) AS (VALUES (2025,96), (2026,138)),
periods AS (
  SELECT year, units, CAST(ROUND(units * 0.21) AS INTEGER) AS june,
         CAST(ROUND(units * 0.43) AS INTEGER) AS july,
         LAG(units) OVER (ORDER BY year) AS prior_units
  FROM sales
)
SELECT year, units, june, july, units - june - july AS aug_to_sep10,
       ROUND(100.0 * (units - prior_units) / prior_units, 2) AS growth_pct,
       units * 240 AS base_list_azn,
       CASE WHEN year = 2026 THEN units * (240 + (80 + 135) / 2.0) END AS set_list_azn
FROM periods ORDER BY year;

WITH ads(campaign, starts, cents) AS (
  VALUES ('Engagement 13.07',314,41995),
         ('New messages',63,14722),
         ('Engagement 25.08',26,3162)
), results AS (
  SELECT * FROM ads
  UNION ALL
  SELECT 'Total', SUM(starts), SUM(cents) FROM ads
)
SELECT campaign, starts, cents / 100.0 AS spend_usd,
       ROUND(cents / 100.0 / starts, 2) AS usd_per_start
FROM results;
